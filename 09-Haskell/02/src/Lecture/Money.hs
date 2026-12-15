module Lecture.Money (Money, mkMoney, amount) where

newtype Money = Money Int

mkMoney :: Int -> Maybe Money
mkMoney n
  | n < 0 = Nothing
  | otherwise = Just (Money n)

amount :: Money -> Int
amount (Money n) = n
