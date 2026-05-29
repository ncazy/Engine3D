

if(WIN32)
    list(APPEND OpenCV_COMPONENTS
        world
    )
elseif(UNIX)
    list(APPEND OpenCV_COMPONENTS
        core
        calib3d
        dnn
        features2d
        flann
        highgui
        imgcodecs
        imgproc
        video
        videoio
    )
endif()


find_package(OpenCV COMPONENTS ${OpenCV_COMPONENTS} REQUIRED)

add_compile_definitions(HAVE_OPENCV)

# --- Normalisation propre du include root ---
set(OPENCV_INCLUDE_ROOT "")

foreach(dir ${OpenCV_INCLUDE_DIRS})
    if(EXISTS "${dir}/opencv2")
        set(OPENCV_INCLUDE_ROOT "${dir}")
        break()
    endif()
endforeach()


if(NOT OPENCV_INCLUDE_ROOT)
    message(FATAL_ERROR "Impossible de trouver le dossier include OpenCV (opencv2)")
endif()



# export vers parent scope
set(OpenCV_INCLUDE_ROOT ${OPENCV_INCLUDE_ROOT} PARENT_SCOPE)
set(OpenCV_LIBS ${OpenCV_LIBS} PARENT_SCOPE)


