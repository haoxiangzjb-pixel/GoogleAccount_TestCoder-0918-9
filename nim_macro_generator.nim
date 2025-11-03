import macros, random, times

# 定义一个宏，用于生成重复的代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    result.add(code)

# 使用宏生成重复的代码
proc main() =
  # 生成10次打印语句
  generateRepeatedCode(5):
    echo "这是重复的代码行"

# 生成随机文件名并保存宏定义
proc saveMacroToRandomFile() =
  let randomName = "generated_macro_" & $(int(epochTime() * 1000) mod 10000) & ".nim"
  let macroContent = """import macros

# 定义一个宏，用于生成重复的代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    result.add(code)

# 示例：使用宏生成重复代码
generateRepeatedCode(3):
  echo "Hello from repeated code!"
"""

  writeFile(randomName, macroContent)
  echo "宏已保存到文件: ", randomName

when isMainModule:
  main()
  saveMacroToRandomFile()