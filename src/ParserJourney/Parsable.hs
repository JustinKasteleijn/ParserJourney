{-# LANGUAGE InstanceSigs #-}
{-# LANGUAGE TypeFamilies #-}

module ParserJourney.Parsable where

import qualified Data.Text as T

class Parsable s where
  type Elem s
  uncons :: s -> Maybe (Elem s, s)

instance Parsable [a] where
  type Elem [a] = a

  uncons :: [a] -> Maybe (a, [a])
  uncons []     = Nothing
  uncons (x:xs) = Just (x, xs)

instance Parsable T.Text where
  type Elem T.Text = Char

  uncons :: T.Text -> Maybe (Char, T.Text)
  uncons = T.uncons
