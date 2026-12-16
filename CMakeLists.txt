cmake_minimum_required(VERSION 3.20)
project(StockGuard LANGUAGES CXX)

if(NOT WIN32)
  message(FATAL_ERROR "StockGuard is a native Windows desktop application.")
endif()

if(MSVC)
  set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
endif()

add_executable(StockGuard WIN32 src/StockGuard.cpp)
target_compile_features(StockGuard PRIVATE cxx_std_17)
target_compile_definitions(StockGuard PRIVATE UNICODE _UNICODE WIN32_LEAN_AND_MEAN NOMINMAX)
target_link_libraries(StockGuard PRIVATE comctl32 winhttp shell32 user32 gdi32)
if(MSVC)
  target_compile_options(StockGuard PRIVATE /W4 /utf-8)
endif()
