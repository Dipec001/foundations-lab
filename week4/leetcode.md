# Week 4 LeetCode

| Problem | Pattern (one line) | Time / space |
|---|---|---|
| [20. Valid Parentheses](https://leetcode.com/problems/valid-parentheses/) | A stack gives the most recently added unfinished item first (last in, first out). | O(n) / O(n) |

---

## 20. Valid Parentheses

**My solution:**

```python
class Solution:
    def isValid(self, s: str) -> bool:
        o_c = { "(":")", "[":"]", "{":"}" }
        pile = []
        for char in s:
            if char in o_c:
                pile.append(char)
            else:
                if len(pile) == 0:
                    return False
                if o_c[pile[-1]] == char:
                    pile.pop()
                else:
                    return False
        if len(pile) != 0:
            return False
        return True
```

- **Time O(n):** the work grows in proportion to the string's length, one pass with constant work per character.
- **Space O(n):** worst case is all openers, so the pile holds as many items as the string has characters.
- **Pattern:** reach for a stack when the most recent unresolved thing has to be resolved before the older ones: nested brackets, undo, matching pairs.
