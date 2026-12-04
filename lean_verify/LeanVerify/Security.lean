import LeanVerify.Invariants
namespace LeanVerify
theorem grate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grateMint st amt val = none := by
  simp [grateMint, hLock]

theorem grate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grateUnitCostWei) : grateMint st amt val = none := by
  unfold grateMint
  simp [Nat.not_le_of_lt hUnder]

theorem grate_zero_owner_rejected (st : ContractState) :
    grateAcceptOwner st 0 = none := by
  simp [grateAcceptOwner]
end LeanVerify
