cmake_minimum_required(VERSION 3.16)
project(KhetSDL C)

# Build SDL3 from the pinned submodule, linked statically
if (NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/vendor/SDL/CMakeLists.txt")
    message(FATAL_ERROR "SDL submodule is missing. Run: git submodule update --init")
endif()
set(SDL_SHARED OFF)
set(SDL_STATIC ON)
add_subdirectory(vendor/SDL EXCLUDE_FROM_ALL)

# Define the source files
set(SOURCES
    khet-sdl.c
    drawing.c
    ai.c
    ../../khetai_lib.c
)

# Add the executable
add_executable(khet-sdl ${SOURCES})

# Include current directory for headers
target_include_directories(khet-sdl PRIVATE ${CMAKE_SOURCE_DIR} ../../)

# Emscripten options for wasm target
if (CMAKE_SYSTEM_NAME STREQUAL "Emscripten")
    set(CMAKE_EXECUTABLE_SUFFIX ".html")
    add_link_options(
        -sALLOW_MEMORY_GROWTH=1
        -sNO_EXIT_RUNTIME=1
    )
endif()

# Link against SDL3 and math library
target_link_libraries(khet-sdl SDL3::SDL3 m)