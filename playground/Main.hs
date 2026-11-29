module Main where

import ParserJourney.Combinators
import ParserJourney.ParserError
import ParserJourney.Parser

main :: IO ()
main = do
  r <- parseFile
          (string "var " *> string "y " *> string " = 15")
          "var x = 15"
          "file.txt"
  print r
