import LeanVerify.Transitions
namespace LeanVerify
def giorgio_parisi_aiCurvePrice (supply : Nat) : Nat :=
  giorgio_parisi_aiInitialPrice + giorgio_parisi_aiSlope * supply
end LeanVerify
