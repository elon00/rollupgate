import LeanVerify.Invariants
namespace LeanVerify
theorem rollupgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollupgateMint st amt val = none := by
  simp [rollupgateMint, hLock]

theorem rollupgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollupgateUnitCostWei) : rollupgateMint st amt val = none := by
  unfold rollupgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollupgate_zero_owner_rejected (st : ContractState) :
    rollupgateAcceptOwner st 0 = none := by
  simp [rollupgateAcceptOwner]
end LeanVerify
