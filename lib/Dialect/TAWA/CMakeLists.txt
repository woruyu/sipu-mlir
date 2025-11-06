# Inlining `add_mlir_dialect(TAWA TAWA)` commands so that
# we can custom name `*.inc` generated files.
set(LLVM_TARGET_DEFINITIONS TAWAOps.td)
mlir_tablegen(TAWAOps.h.inc -gen-op-decls)
mlir_tablegen(TAWAOps.cpp.inc -gen-op-defs)
mlir_tablegen(TAWATypes.h.inc -gen-typedef-decls -typedefs-dialect=TAWA)
mlir_tablegen(TAWATypes.cpp.inc -gen-typedef-defs -typedefs-dialect=TAWA)
mlir_tablegen(TAWADialect.h.inc -gen-dialect-decls -dialect=TAWA)
mlir_tablegen(TAWADialect.cpp.inc -gen-dialect-defs -dialect=TAWA)
add_public_tablegen_target(MLIRTAWAOpsIncGen)
add_dependencies(mlir-headers MLIRTAWAOpsIncGen)

add_mlir_doc(TAWADialect TAWADialect TAWA/ -gen-dialect-doc)

add_mlir_dialect_library(MLIRTAWA
    TAWADialect.cpp
    TAWAOps.cpp

    ADDITIONAL_HEADER_DIRS
    ${PROJECT_SOURCE_DIR}/lib/Dialect/TAWA
    )
