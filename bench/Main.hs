module Main where

import           Control.Applicative       hiding (some)
import           Control.DeepSeq           (NFData (rnf), force)
import           Control.Exception         (evaluate)
import           Criterion.Main
import           Data.Functor.Identity     (runIdentity)
import           Data.List                 (intercalate)
import qualified Data.Text                 as T
import           ParserJourney.Combinators
import           ParserJourney.Parser
import           ParserJourney.ParserInput
import           Prelude                   hiding (lines)

main :: IO ()
main = do
  inputString' <- evaluate (force inputString)
  inputText'   <- evaluate (force inputText)

  defaultMain
    [ bench "String" $ nf parseString inputString'
    , bench "Text"   $ nf parseText inputText'
    ]

inputString :: String
inputString =
  "[" ++ intercalate "," (replicate 10000 "1,2,3,4,5,6,7,8,9") ++ "]"

inputText :: T.Text
inputText = T.pack inputString

instance NFData s => NFData (ParserState s) where
  rnf (ParserState inp position) =
    rnf inp `seq` rnf position

instance NFData Position where
  rnf (Position column line) =
    rnf column `seq` rnf line

parseString :: String -> ([Integer], ParserState String)
parseString inp =
  case runIdentity (parse (bracket (integer `sepBy1` char ',')) inp) of
    Left err          -> error err
    Right (r', state) -> (r', state)

parseText :: T.Text -> ([Integer], ParserState T.Text)
parseText inp =
  case runIdentity (parse (bracket (integer `sepBy1` char ',')) inp) of
    Left err          -> error err
    Right (r', state) -> (r', state)
