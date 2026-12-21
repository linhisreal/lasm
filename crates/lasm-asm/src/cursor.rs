use lasm_ir::Diagnostic;

use crate::lex::{Tok, Token};
use crate::{Arg, Item, ItemKind};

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

    pub fn rest(&self) -> &'a [Token] {
        &self.tokens[self.pos..]
    }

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

    pub fn expect(&mut self, tok: Tok, what: &str) -> Result<(), Diagnostic> {
        if self.eat(&tok) {
            Ok(())
        } else {
            Err(self.error(format!("expected {what}")))
        }
    }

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

    // The rest of the line as words: names and numbers, without the marks around registers.
    pub fn words(&mut self) -> String {
        let mut text = String::new();
        loop {
            match &self.peek().tok {
                Tok::End => return text,
                Tok::Ident(name) => text.push_str(name),
                Tok::Int(n) => text.push_str(&n.to_string()),
                Tok::Minus => text.push_str(" -"),
                _ => {}
            }
            if self.take().tok != Tok::Minus {
                text.push(' ');
            }
        }
    }

    pub fn names(&mut self) -> Vec<Arg> {
        let mut names = Vec::new();
        while self.peek().tok != Tok::End {
            if let Tok::Ident(name) = &self.take().tok {
                names.push(Arg::Word(name.clone()));
            }
        }
        names
    }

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
