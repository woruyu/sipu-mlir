// RUN: tutorial-opt %s > %t
// RUN FileCheck %s < %t

module {
  func.func @test_op_syntax(%arg0: !SIPU.SIPU<10>, %arg1: !SIPU.SIPU<10>) -> !SIPU.SIPU<10> {
    // CHECK: SIPU.add
    %0 = SIPU.add %arg0, %arg1 : !SIPU.SIPU<10>
    %1 = SIPU.mul %arg0, %arg1 : !SIPU.SIPU<10>
    %2 = SIPU.add %arg0, %arg1 : !SIPU.SIPU<10>

    return %2 : !SIPU.SIPU<10>
  }
}
