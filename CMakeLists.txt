cmake_minimum_required(VERSION 3.21)
project(InnerWay VERSION 0.2.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
find_package(Qt6 6.5 REQUIRED COMPONENTS Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(innerway src/main.cpp src/AppController.cpp src/AppController.h
    src/UserDataStore.cpp src/CatalogLoader.cpp)
qt_add_qml_module(innerway
    URI InnerWay VERSION 1.0
    QML_FILES
        qml/Main.qml qml/HomePage.qml qml/ChangesPage.qml
        qml/PracticesPage.qml qml/JournalPage.qml qml/AboutPage.qml
        qml/components/SectionCard.qml qml/components/HexagramMark.qml
)
qt_add_resources(innerway "innerway_data" PREFIX "/" FILES
    data/catalog.json
    data/catalog_en.json
    data/ui.json
)
target_link_libraries(innerway PRIVATE Qt6::Quick Qt6::QuickControls2)
set_target_properties(innerway PROPERTIES WIN32_EXECUTABLE TRUE MACOSX_BUNDLE TRUE)

include(GNUInstallDirs)
install(TARGETS innerway BUNDLE DESTINATION . RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
qt_generate_deploy_qml_app_script(TARGET innerway OUTPUT_SCRIPT deploy_script NO_UNSUPPORTED_PLATFORM_ERROR)
install(SCRIPT ${deploy_script})
