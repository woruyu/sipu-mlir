add_mlir_library(ArefPasses
    ReduceNoiseOptimizer.cpp

    ${PROJECT_SOURCE_DIR}/lib/Transform/Aref/
    ADDITIONAL_HEADER_DIRS

    DEPENDS
    MLIRSIPU
    MLIRTAWA
    MLIRArefPasses

    LINK_LIBS PUBLIC
)

set(LLVM_TARGET_DEFINITIONS Passes.td)
mlir_tablegen(Passes.h.inc -gen-pass-decls -name Aref)
add_public_tablegen_target(MLIRArefPasses)
add_mlir_doc(Passes ArefPasses ./ -gen-pass-doc)
