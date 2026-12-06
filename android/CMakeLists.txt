cmake_minimum_required(VERSION 3.4.1)  # for example
set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} -Wl,-z,max-page-size=16384")

add_library( mecab_dart

    # Sets the library as a shared library.
    SHARED

    # Provides a relative path to your source file(s).
    ../ios/mecab_dart/Sources/mecab_dart/char_property.cpp 
    ../ios/mecab_dart/Sources/mecab_dart/eval.cpp
    ../ios/mecab_dart/Sources/mecab_dart/nbest_generator.cpp
    ../ios/mecab_dart/Sources/mecab_dart/tokenizer.cpp
    ../ios/mecab_dart/Sources/mecab_dart/connector.cpp
    ../ios/mecab_dart/Sources/mecab_dart/iconv_utils.cpp
    ../ios/mecab_dart/Sources/mecab_dart/param.cpp
    ../ios/mecab_dart/Sources/mecab_dart/utils.cpp
    ../ios/mecab_dart/Sources/mecab_dart/context_id.cpp
    ../ios/mecab_dart/Sources/mecab_dart/libmecab.cpp
    ../ios/mecab_dart/Sources/mecab_dart/string_buffer.cpp
    ../ios/mecab_dart/Sources/mecab_dart/viterbi.cpp
    ../ios/mecab_dart/Sources/mecab_dart/dictionary.cpp
    ../ios/mecab_dart/Sources/mecab_dart/dart_ffi.cpp
    ../ios/mecab_dart/Sources/mecab_dart/tagger.cpp
    ../ios/mecab_dart/Sources/mecab_dart/writer.cpp
)
