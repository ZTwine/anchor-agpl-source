add_executable(test_formulas test_formulas.cpp)
target_link_libraries(test_formulas PRIVATE anchor_dsp)
add_test(NAME formulas COMMAND test_formulas)
