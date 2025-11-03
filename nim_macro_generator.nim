import std/random
import std/strutils
import std/os
import macros

# 定义一个宏，用于生成重复代码
macro generateRepeatedCode(count: static[int], codeBlock: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    result.add(codeBlock)

# 使用宏生成重复代码的示例
proc exampleFunction() =
  generateRepeatedCode(5):
    echo "This line is repeated"

# 调用示例函数
exampleFunction()

# 生成随机文件名并保存生成的代码到文件
proc saveGeneratedCodeToFile() =
  let randomFileName = "generated_code_" & $rand(1000000) & ".nim"
  let filePath = currentSourcePath.parentDir() / randomFileName
  
  var fileContent = """
# Generated code with repeated statements
import std/strutils

"""
  
  # 生成重复代码内容
  for i in 0..<10:
    fileContent.add("echo \"Generated repeated line " & $i & "\"\n")
  
  writeFile(filePath, fileContent)
  echo "Generated code saved to: ", filePath

# 保存生成的代码到随机命名的文件
saveGeneratedCodeToFile()