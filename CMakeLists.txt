cmake_minimum_required(VERSION 3.16)

project(hello_world_qml VERSION 0.0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTORCC ON)

find_package(Qt6 6.8 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(
    hello_world_qml-app src/main.cpp ressources.qrc
)

qt_add_qml_module(hello_world_qml-app
    URI hello_world_qml
    VERSION 0.0.1
    QML_FILES
        src/Main.qml
        src/modules/StartScreen.qml
        src/modules/AboutPopup.qml
)

set_target_properties(hello_world_qml-app PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(hello_world_qml-app
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS hello_world_qml-app
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
