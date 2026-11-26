include("C:/Users/HomeLaptop/Documents/CPP/MyProjects/GitHub/I_Ching/build/.qt/QtDeploySupport.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/innerway-plugins.cmake" OPTIONAL)
set(__QT_DEPLOY_I18N_CATALOGS "qtbase;qtdeclarative")

qt6_deploy_qml_imports(TARGET innerway PLUGINS_FOUND plugins_found)
qt6_deploy_runtime_dependencies(
    EXECUTABLE "C:/Users/HomeLaptop/Documents/CPP/MyProjects/GitHub/I_Ching/build/innerway.exe"
    ADDITIONAL_MODULES ${plugins_found}
    GENERATE_QT_CONF
)