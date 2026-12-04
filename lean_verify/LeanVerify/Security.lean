import LeanVerify.Invariants
namespace LeanVerify
theorem meshz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshzMint st amt val = none := by
  simp [meshzMint, hLock]

theorem meshz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshzUnitCostWei) : meshzMint st amt val = none := by
  unfold meshzMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshz_zero_owner_rejected (st : ContractState) :
    meshzAcceptOwner st 0 = none := by
  simp [meshzAcceptOwner]
end LeanVerify
