import LeanVerify.Correctness
namespace LeanVerify
def neuroxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (neuroxMint neuroxInit 2 (2 * neuroxUnitCostWei)).isSome = true := by decide
example : neuroxMint { neuroxInit with locked := 2 } 1 neuroxUnitCostWei = none := by decide
example : neuroxAcceptOwner neuroxInit 0 = none := by decide
end LeanVerify
