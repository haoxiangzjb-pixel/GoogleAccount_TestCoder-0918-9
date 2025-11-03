import System.IO
import Data.Char
import Data.List
import System.CPUTime
import Text.Printf

-- Generate a pseudo-random string based on CPU time
generateRandomString :: Int -> IO String
generateRandomString len = do
    cpuTime <- getCPUTime
    let seed = fromInteger $ cpuTime `mod` 1000000000000
    let randomIndices = map (`mod` 26) $ take len $ randomSequence seed
    let randomChars = map (chars !!) randomIndices
    return randomChars
  where
    chars = ['a'..'z']
    randomSequence seed = iterate (\x -> (x * 1103515245 + 12345) `mod` 2^31) seed

-- Generate a random filename with timestamp
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Get current time for additional randomness
    cpuTime <- getCPUTime
    let timePart = printf "%012d" (cpuTime `mod` 1000000000000)
    
    -- Generate pseudo-random string
    randomStr <- generateRandomString 8
    
    return $ "user_input_" ++ timePart ++ "_" ++ randomStr ++ ".txt"

-- Main function to read user input and save to random file
main :: IO ()
main = do
    putStrLn "Enter your text (press Ctrl+D or Ctrl+Z on Windows to finish):"
    
    -- Read multiple lines of input until EOF
    userInput <- getContents
    
    -- Generate random filename
    fileName <- generateRandomFileName
    
    -- Write to file
    writeFile fileName userInput
    
    putStrLn $ "Input saved to file: " ++ fileName