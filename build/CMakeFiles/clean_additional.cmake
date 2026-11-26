# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "CMakeFiles\\innerway_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\innerway_autogen.dir\\ParseCache.txt"
  "innerway_autogen"
  )
endif()
