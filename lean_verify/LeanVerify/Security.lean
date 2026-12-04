import LeanVerify.Invariants
namespace LeanVerify
theorem hymn_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hymnMint st amt val = none := by
  simp [hymnMint, hLock]

theorem hymn_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hymnUnitCostWei) : hymnMint st amt val = none := by
  unfold hymnMint
  simp [Nat.not_le_of_lt hUnder]

theorem hymn_zero_owner_rejected (st : ContractState) :
    hymnAcceptOwner st 0 = none := by
  simp [hymnAcceptOwner]
end LeanVerify
