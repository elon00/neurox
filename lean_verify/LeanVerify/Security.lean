import LeanVerify.Invariants
namespace LeanVerify
theorem neurox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : neuroxMint st amt val = none := by
  simp [neuroxMint, hLock]

theorem neurox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * neuroxUnitCostWei) : neuroxMint st amt val = none := by
  unfold neuroxMint
  simp [Nat.not_le_of_lt hUnder]

theorem neurox_zero_owner_rejected (st : ContractState) :
    neuroxAcceptOwner st 0 = none := by
  simp [neuroxAcceptOwner]
end LeanVerify
