#include "lib/Dialect/TAWA/TAWADialect.h"

#include "lib/Dialect/TAWA/TAWAOps.h"
#include "lib/Dialect/TAWA/TAWATypes.h"
#include "mlir/include/mlir/IR/Builders.h"
#include "llvm/include/llvm/ADT/TypeSwitch.h"

#include "lib/Dialect/TAWA/TAWADialect.cpp.inc"
#define GET_TYPEDEF_CLASSES
#include "lib/Dialect/TAWA/TAWATypes.cpp.inc"
#define GET_OP_CLASSES
#include "lib/Dialect/TAWA/TAWAOps.cpp.inc"

namespace mlir {
namespace tutorial {
namespace TAWA {

void TAWADialect::initialize() {
  addTypes<
#define GET_TYPEDEF_LIST
#include "lib/Dialect/TAWA/TAWATypes.cpp.inc"
      >();
  addOperations<
#define GET_OP_LIST
#include "lib/Dialect/TAWA/TAWAOps.cpp.inc"
      >();
}

} // namespace TAWA
} // namespace tutorial
} // namespace mlir
