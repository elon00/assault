import LeanVerify.Invariants
namespace LeanVerify
theorem assault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assaultMint st amt val = none := by
  simp [assaultMint, hLock]

theorem assault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assaultUnitCostWei) : assaultMint st amt val = none := by
  unfold assaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem assault_zero_owner_rejected (st : ContractState) :
    assaultAcceptOwner st 0 = none := by
  simp [assaultAcceptOwner]
end LeanVerify
