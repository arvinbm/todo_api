{-# LANGUAGE OverloadedStrings #-}
module Main where

import Web.Scotty
import Tasks

main :: IO ()
main = scotty 3000 $ do
    get "/hello" $ do
        text "Hello from Haskell!"
    
    get "/tasks" $ do
        json
            [ Task { description = "pay rent",      done = False, priority = High }
            , Task { description = "buy milk",      done = True,  priority = Normal }
            , Task { description = "organize desk", done = False, priority = Low }
             ]