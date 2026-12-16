-- Track whether the best source moved up
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.positions (id TEXT PRIMARY KEY, old_rank BIGINT, new_rank BIGINT);

INSERT INTO unishop.positions VALUES ('Setup', 5, 2), ('Updates', 1, 3), ('Export', 4, 1);

SELECT id, old_rank - new_rank AS gain
FROM unishop.positions
ORDER BY gain DESC;

SELECT id
FROM unishop.positions
WHERE old_rank <= 2
AND new_rank > 2;
