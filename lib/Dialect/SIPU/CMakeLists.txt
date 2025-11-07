# Inlining `add_mlir_dialect(SIPU SIPU)` commands so that
# we can custom name `*.inc` generated files.
set(LLVM_TARGET_DEFINITIONS SIPUOps.td)
mlir_tablegen(SIPUOps.h.inc -gen-op-decls)
mlir_tablegen(SIPUOps.cpp.inc -gen-op-defs)
mlir_tablegen(SIPUTypes.h.inc -gen-typedef-decls -typedefs-dialect=SIPU)
mlir_tablegen(SIPUTypes.cpp.inc -gen-typedef-defs -typedefs-dialect=SIPU)
mlir_tablegen(SIPUDialect.h.inc -gen-dialect-decls -dialect=SIPU)
mlir_tablegen(SIPUDialect.cpp.inc -gen-dialect-defs -dialect=SIPU)
add_public_tablegen_target(MLIRSIPUOpsIncGen)
add_dependencies(mlir-headers MLIRSIPUOpsIncGen)

add_mlir_doc(SIPUDialect SIPUDialect SIPU/ -gen-dialect-doc)

set(LLVM_TARGET_DEFINITIONS SIPUPatterns.td)
mlir_tablegen(SIPUCanonicalize.cpp.inc -gen-rewriters)
add_public_tablegen_target(MLIRSIPUCanonicalizationIncGen)

add_mlir_dialect_library(MLIRSIPU
    SIPUDialect.cpp
    SIPUOps.cpp

    ADDITIONAL_HEADER_DIRS
    ${PROJECT_SOURCE_DIR}/lib/Dialect/SIPU

    LINK_LIBS PUBLIC
    )
