import System.Random
import Data.Time
import System.IO

-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Generate a random filename using current time and a random number
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Get current time for unique timestamp
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Generate a random number to add more randomness
    gen <- newStdGen
    let (randomNum, _) = randomR (1000, 9999) gen
    
    -- Combine to create a unique filename
    return $ "list_func_" ++ timestamp ++ "_" ++ show randomNum ++ ".hs"

-- Function to write the recursive function to a randomly named file
writeToRandomFile :: IO ()
writeToRandomFile = do
    randomFileName <- generateRandomFileName
    writeFile randomFileName $ unlines
        [ "-- Recursive function to calculate the length of a list"
        , "listLength :: [a] -> Int"
        , "listLength [] = 0"
        , "listLength (x:xs) = 1 + listLength xs"
        , ""
        , "-- Example usage"
        , "main :: IO ()"
        , "main = do"
        , "    let exampleList = [1, 2, 3, 4, 5]"
        , "    putStrLn $ \"Length of \" ++ show exampleList ++ \" is: \" ++ show (listLength exampleList)"
        , "    "
        , "    let emptyList = []"
        , "    putStrLn $ \"Length of \" ++ show emptyList ++ \" is: \" ++ show (listLength emptyList)"
        , "    "
        , "    let stringList = [\"hello\", \"world\", \"haskell\"]"
        , "    putStrLn $ \"Length of \" ++ show stringList ++ \" is: \" ++ show (listLength stringList)"
        ]
    putStrLn $ "Successfully wrote the recursive function to: " ++ randomFileName

main :: IO ()
main = do
    writeToRandomFile