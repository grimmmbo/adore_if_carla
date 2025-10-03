find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(adore_ros2_msgs REQUIRED)
find_package(std_msgs REQUIRED)
find_package(ament_lint_auto REQUIRED)
find_package(tf2_ros REQUIRED)
find_package(tf2 REQUIRED)
find_package(tf2_geometry_msgs REQUIRED)
find_package(adore_dynamics_conversions REQUIRED)
find_package(adore_math_conversions REQUIRED)
find_package(adore_map_conversions REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(carla_msgs REQUIRED)
list(APPEND CMAKE_MODULE_PATH "/usr/share/cmake/geographiclib/")
find_package(GeographicLib REQUIRED)

# Create a dummy target so the macro can see it
add_library(GeographicLibTarget INTERFACE)
target_include_directories(GeographicLibTarget INTERFACE ${GeographicLib_INCLUDE_DIRS})
target_link_libraries(GeographicLibTarget INTERFACE ${GeographicLib_LIBRARIES})

# Export the name so the macro picks it up
set(GeographicLib_TARGETS GeographicLibTarget)
