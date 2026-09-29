use lasm_ir::Diagnostic;

use crate::lex::{Tok, Token};
use crate::{Item, ItemKind};

/// A place in a program's tokens, which end with [`Tok::End`].
#[derive(Debug, Clone, Copy)]
pub struct Cursor<'a> {
    tokens: &'a [Token],
    pub pos: usize,
}

impl<'a> Cursor<'a> {
    pub fn new(tokens: &'a [Token]) -> Self {
        Cursor { tokens, pos: 0 }
    }

    pub fn at_end(&self) -> bool {
        self.pos >= self.tokens.len()
    }

    pub fn peek(&self) -> &'a Token {
        &self.tokens[self.pos]
    }

    pub fn peek_at(&self, offset: usize) -> Option<&'a Tok> {
        self.tokens.get(self.pos + offset).map(|t| &t.tok)
    }

    /// The tokens from here on.
    pub fn rest(&self) -> &'a [Token] {
        &self.tokens[self.pos..]
    }

    /// The tokens already taken.
    pub fn taken(&self) -> &'a [Token] {
        &self.tokens[..self.pos]
    }

    pub fn take(&mut self) -> &'a Token {
        let token = self.peek();
        self.pos += 1;
        token
    }

    pub fn eat(&mut self, tok: &Tok) -> bool {
        let found = self.peek().tok == *tok;
        self.pos += usize::from(found);
        found
    }

    pub fn error(&self, message: impl Into<String>) -> Diagnostic {
        self.peek().error(message)
    }

    /// Takes `tok`, or says that `what` was expected.
    pub fn expect(&mut self, tok: Tok, what: &str) -> Result<(), Diagnostic> {
        if self.eat(&tok) {
            Ok(())
        } else {
            Err(self.error(format!("expected {what}")))
        }
    }

    /// Takes the labels a statement starts with.
    pub fn labels<I>(&mut self, items: &mut Vec<Item<I>>) {
        loop {
            let token = self.peek();
            let name = match (&token.tok, self.peek_at(1)) {
                (Tok::Ident(name), Some(Tok::Colon)) => name.clone(),
                (Tok::Int(n), Some(Tok::Colon)) if *n >= 0 => n.to_string(),
                _ => return,
            };
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Label(name),
                operand_cols: Vec::new(),
            });
            self.pos += 2;
        }
    }

    /// Takes the word that says what a statement is, a directive's in lower case, and none if the
    /// statement is empty.
    pub fn word(&mut self) -> Result<Option<(&'a Token, String)>, Diagnostic> {
        let token = self.take();
        match &token.tok {
            Tok::End => Ok(None),
            Tok::Ident(name) if name.starts_with('.') => {
                Ok(Some((token, name.to_ascii_lowercase())))
            }
            Tok::Ident(name) => Ok(Some((token, name.clone()))),
            _ => Err(token.error("expected a label, directive or instruction")),
        }
    }
}
