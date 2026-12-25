for i = 1, 2 do
  continue
  -- <- @keyword
end
const x = a -> a
-- <- @keyword
--          ^ @operator
x = |a| -> a
--  ^ @punctuation.bracket
x = || -> nil
--  ^ @punctuation.bracket
x = a -> do end
--       ^ @keyword.function
