import System.Random
import Data.Time
import System.IO
import Data.List

-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Generate a random string to use as filename
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- getStdGen
    let (randomValues, newGen) = splitRandoms gen
    let randomChars = take len $ map (randomChar . fst) randomValues
    setStdGen newGen
    return randomChars
  where
    randomChar :: Int -> Char
    randomChar n = ['a'..'z'] !! (n `mod` 26)
    
    splitRandoms g = 
        let (val, g') = randomR (0, 25) g
        in (val, splitRandoms g')

-- Alternative approach: use current time for random-like filename
generateTimestampedRandomName :: IO String
generateTimestampedRandomName = do
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    randomSuffix <- generateRandomString 5
    return $ "list_func_" ++ timestamp ++ "_" ++ randomSuffix ++ ".hs"

-- Function to write the recursive function to a randomly named file
writeToRandomFile :: IO ()
writeToRandomFile = do
    randomFileName <- generateTimestampedRandomName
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