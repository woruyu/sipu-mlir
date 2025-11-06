#ifndef LIB_TRANSFORM_Aref_PASSES_TD_
#define LIB_TRANSFORM_Aref_PASSES_TD_

include "mlir/Pass/PassBase.td"

def ReduceNoiseOptimizer : Pass<"asynce-reference-insert-optimizer"> {
  let summary = "Insert twait ops optimally";
  let description = [{
    Solves producer and consumer ops.
  }];
  let dependentDialects = ["mlir::tutorial::poly::PolyDialect","mlir::tutorial::TAWA::TAWADialect"];
}

#endif  // LIB_TRANSFORM_Aref_PASSES_TD_
