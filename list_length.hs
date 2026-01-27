-- 递归函数计算列表长度
myLength :: [a] -> Int
myLength [] = 0
myLength (_:xs) = 1 + myLength xs

-- 测试并写入文件
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    let length = myLength testList
    
    -- 使用固定文件名，因为没有随机数生成库
    writeFile "list_length_result.txt" $ "列表: " ++ show testList ++ "\n长度: " ++ show length
    
    putStrLn $ "列表长度计算完成！"
    putStrLn $ "结果已保存到 list_length_result.txt"