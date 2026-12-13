add_executable(test_formulas test_formulas.cpp)
target_link_libraries(test_formulas PRIVATE anchor_dsp)
add_test(NAME formulas COMMAND test_formulas)
set_tests_properties(formulas PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")

add_executable(test_phonon test_phonon.cpp)
target_link_libraries(test_phonon PRIVATE anchor_phonon anchor_dsp)
add_test(NAME phonon COMMAND test_phonon)
set_tests_properties(phonon PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")

add_executable(test_snapshot test_snapshot.cpp)
target_link_libraries(test_snapshot PRIVATE anchor_snapshot)
add_test(NAME snapshot COMMAND test_snapshot)
