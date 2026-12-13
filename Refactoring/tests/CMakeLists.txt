add_executable(test_formulas test_formulas.cpp)
target_link_libraries(test_formulas PRIVATE anchor_dsp)
add_test(NAME formulas COMMAND test_formulas)
set_tests_properties(formulas PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")

add_executable(test_phonon test_phonon.cpp)
target_link_libraries(test_phonon PRIVATE anchor_phonon anchor_dsp)
add_test(NAME phonon COMMAND test_phonon)
set_tests_properties(phonon PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")

add_executable(test_binaural test_binaural.cpp)
target_link_libraries(test_binaural PRIVATE anchor_binaural)
add_test(NAME binaural COMMAND test_binaural)
set_tests_properties(binaural PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")

add_executable(test_snapshot test_snapshot.cpp)
target_link_libraries(test_snapshot PRIVATE anchor_snapshot)
add_test(NAME snapshot COMMAND test_snapshot)

add_executable(test_motion test_motion.cpp)
target_link_libraries(test_motion PRIVATE anchor_motion)
add_test(NAME motion COMMAND test_motion)

add_executable(test_trajectory test_trajectory.cpp)
target_link_libraries(test_trajectory PRIVATE anchor_motion)
add_test(NAME trajectory COMMAND test_trajectory)

add_executable(test_recording test_recording.cpp)
target_link_libraries(test_recording PRIVATE anchor_motion)
add_test(NAME recording COMMAND test_recording)

add_executable(test_spatial test_spatial.cpp)
target_link_libraries(test_spatial PRIVATE anchor_spatial)
add_test(NAME spatial COMMAND test_spatial)

add_executable(test_engine test_engine.cpp)
target_link_libraries(test_engine PRIVATE anchor_engine)
add_test(NAME engine COMMAND test_engine)

add_executable(test_paramids test_paramids.cpp)
target_link_libraries(test_paramids PRIVATE anchor_paramids)
add_test(NAME paramids COMMAND test_paramids)

add_executable(test_state test_state.cpp)
target_link_libraries(test_state PRIVATE anchor_state)
add_test(NAME state COMMAND test_state)
