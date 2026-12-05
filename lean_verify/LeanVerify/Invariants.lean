import LeanVerify.Transitions
namespace LeanVerify
def alessandro_volta_aiCurvePrice (supply : Nat) : Nat :=
  alessandro_volta_aiInitialPrice + alessandro_volta_aiSlope * supply
end LeanVerify
