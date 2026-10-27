struct Visit {
    node: usize,
    next: usize,
}

// Groups of two or more that can all reach each other (Tarjan).
pub(super) fn cycles(out: &[Vec<usize>]) -> Vec<Vec<usize>> {
    const NEW: usize = usize::MAX;
    let mut order = vec![NEW; out.len()];
    let mut low = vec![0; out.len()];
    let mut open = vec![false; out.len()];
    let mut stack = Vec::new();
    let mut found = Vec::new();
    let mut count = 0;
    for first in 0..out.len() {
        if order[first] != NEW {
            continue;
        }
        let mut path = vec![Visit {
            node: first,
            next: 0,
        }];
        while let Some(visit) = path.last_mut() {
            let node = visit.node;
            if visit.next == 0 {
                order[node] = count;
                low[node] = count;
                count += 1;
                stack.push(node);
                open[node] = true;
            }
            if let Some(&to) = out[node].get(visit.next) {
                visit.next += 1;
                if order[to] == NEW {
                    path.push(Visit { node: to, next: 0 });
                } else if open[to] {
                    low[node] = low[node].min(order[to]);
                }
                continue;
            }
            path.pop();
            if let Some(above) = path.last() {
                low[above.node] = low[above.node].min(low[node]);
            }
            if low[node] == order[node] {
                let start = stack.iter().rposition(|&n| n == node).unwrap_or(0);
                let group = stack.split_off(start);
                group.iter().for_each(|&n| open[n] = false);
                if group.len() > 1 {
                    found.push(group);
                }
            }
        }
    }
    found
}
