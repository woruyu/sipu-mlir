#include "lib/Transform/Aref/ReduceNoiseOptimizer.h"
#include "lib/Dialect/SIPU/PolyOps.h"
#include "lib/Dialect/SIPU/PolyTypes.h"
#include "lib/Dialect/TAWA/TAWAOps.h"
#include "lib/Dialect/TAWA/TAWATypes.h"
#include "mlir/include/mlir/Analysis/DataFlow/DeadCodeAnalysis.h"
#include "mlir/include/mlir/Analysis/DataFlow/IntegerRangeAnalysis.h"
#include "mlir/include/mlir/Analysis/DataFlowFramework.h"
#include "mlir/include/mlir/IR/Visitors.h"
#include "mlir/include/mlir/Pass/Pass.h"

namespace mlir {
namespace tutorial {
namespace Aref {

#define GEN_PASS_DEF_REDUCENOISEOPTIMIZER
#include "lib/Transform/Aref/Passes.h.inc"

struct ReduceNoiseOptimizer
    : impl::ReduceNoiseOptimizerBase<ReduceNoiseOptimizer> {
  using ReduceNoiseOptimizerBase::ReduceNoiseOptimizerBase;

  void runOnOperation() { 
    Operation* module = getOperation();
    OpBuilder builder(&getContext());

    module->walk([&](Operation *op) {
      if (llvm::isa<poly::AddOp>(*op)) {
        builder.setInsertionPointAfter(op);
        auto twaitOp  = builder.create<TAWA::TwaitOp>(op->getLoc());
        return WalkResult::advance();
      }
      return WalkResult::advance();
    });
  }
};

} // namespace Aref
} // namespace tutorial
} // namespace mlir
