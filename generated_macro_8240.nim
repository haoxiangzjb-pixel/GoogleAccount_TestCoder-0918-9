import macros

# 定义一个宏，用于生成重复的代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    result.add(code)

# 示例：使用宏生成重复代码
generateRepeatedCode(3):
  echo "Hello from repeated code!"
