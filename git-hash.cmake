# in case Git is not available, we default to "unknown"
#
set(GIT_HASH "unknown")

# find Git and if available set GIT_HASH variable
# 强制搜索 Git，确保能找到
find_package(Git REQUIRED)

if(GIT_FOUND)
  message(STATUS "找到git： ${GIT_EXECUTABLE}")
   # 最稳定的 Git 短哈希命令
  execute_process(
    COMMAND ${GIT_EXECUTABLE} rev-parse --short HEAD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
    TIMEOUT 5
    RESULT_VARIABLE GIT_RESULT
    OUTPUT_VARIABLE GIT_HASH
    OUTPUT_STRIP_TRAILING_WHITESPACE
    ERROR_QUIET
    )
endif()

# 打印结果（调试用）
message(STATUS "Git 执行结果: ${GIT_RESULT}")
message(STATUS "Git hash 最终: ${GIT_HASH}")


# generate file version.hpp based on version.hpp.in
configure_file(
  ${CMAKE_CURRENT_LIST_DIR}/version.hpp.in
  ${TARGET_DIR}/generated/version.hpp
  @ONLY
  )
