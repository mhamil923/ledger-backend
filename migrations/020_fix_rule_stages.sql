-- Rules apply in order and the LAST match wins, so a specific override must
-- sit in the 'post' stage to beat general rules (e.g. Zelle -> Zelle & Venmo).
UPDATE category_rules SET stage = 'post' WHERE value = 'zelle payment from madeline hezlett';

-- Paychecks arrive as remote check deposits; count $500+ as income.
INSERT INTO category_rules (user_id, stage, field, op, value, amount_min, category_id, source)
SELECT c.user_id, 'post', 'description', 'contains', 'remote online deposit', 500, c.id, 'manual'
FROM categories c
WHERE c.name = 'Income'
  AND NOT EXISTS (SELECT 1 FROM category_rules r WHERE r.user_id = c.user_id AND r.value = 'remote online deposit');
