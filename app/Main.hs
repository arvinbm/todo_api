{-# LANGUAGE OverloadedStrings #-}
module Main where

import System.Directory (doesFileExist)
import System.IO (readFile')
import Text.Read (readMaybe)

import Web.Scotty
import Tasks
import Data.IORef

-- Read tasks back from tasks.txt; empty list on the very first run.
loadTasks :: IO [Task]
loadTasks = do
    exists <- doesFileExist "tasks.txt"
    if exists
        then do
            contents <- readFile' "tasks.txt"
            case readMaybe contents of
                Just tasks -> return tasks
                Nothing -> return []
        else
            return []

-- Store the whole list in tasks.txt as text.
saveTasks :: [Task] -> IO ()
saveTasks taskList = writeFile "tasks.txt" (show taskList)

main :: IO ()
main = do
    startingTasks <- loadTasks
    ref <- newIORef startingTasks
    scotty 3000 $ do
        get "/tasks" $ do
            currentTasks <- liftIO (readIORef ref)
            json currentTasks
        
        post "/tasks" $ do
            -- Read the task from JSON body
            newTask <- jsonData

            -- Add the new task to the box
            liftIO (modifyIORef' ref (addTask (priority newTask) (description newTask)))
            
            -- Save the tasks in the file
            currentTasks <- liftIO (readIORef ref)
            liftIO (saveTasks currentTasks)

            -- Output message
            text "Task Added!"