-- Grounded in neurox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def neuroxUnitCostWei : Nat := 1
def neuroxMaxCap : Nat := 10000
def neuroxDecimals : Nat := 9
inductive NeuroxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
