pragma circom 2.0.0;

include "circomlib/circuits/comparators.circom";

template AgeCheck() {
    signal input age;
    signal output isAbove18;

    component geq = GreaterEqThan(8);

    geq.in[0] <== age;
    geq.in[1] <== 18;

    isAbove18 <== geq.out;
}

component main = AgeCheck();