#include "lib/Dialect/SIPU/SIPUDialect.h"

#include "lib/Dialect/SIPU/SIPUOps.h"
#include "lib/Dialect/SIPU/SIPUTypes.h"
#include "mlir/include/mlir/IR/Builders.h"
#include "llvm/include/llvm/ADT/TypeSwitch.h"

#include "lib/Dialect/SIPU/SIPUDialect.cpp.inc"
#define GET_TYPEDEF_CLASSES
#include "lib/Dialect/SIPU/SIPUTypes.cpp.inc"
#define GET_OP_CLASSES
#include "lib/Dialect/SIPU/SIPUOps.cpp.inc"

namespace mlir {
namespace tutorial {
namespace SIPU {

void SIPUDialect::initialize() {
  addTypes<
#define GET_TYPEDEF_LIST
#include "lib/Dialect/SIPU/SIPUTypes.cpp.inc"
      >();
  addOperations<
#define GET_OP_LIST
#include "lib/Dialect/SIPU/SIPUOps.cpp.inc"
      >();
}

Operation *SIPUDialect::materializeConstant(OpBuilder &builder, Attribute value,
                                            Type type, Location loc) {
  auto coeffs = dyn_cast<DenseIntElementsAttr>(value);
  if (!coeffs)
    return nullptr;
  return builder.create<ConstantOp>(loc, type, coeffs);
}

} // namespace SIPU
} // namespace tutorial
} // namespace mlir
