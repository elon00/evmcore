import LeanVerify.Invariants
namespace LeanVerify
theorem evmcore_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evmcoreMint st amt val = none := by
  simp [evmcoreMint, hLock]

theorem evmcore_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evmcoreUnitCostWei) : evmcoreMint st amt val = none := by
  unfold evmcoreMint
  simp [Nat.not_le_of_lt hUnder]

theorem evmcore_zero_owner_rejected (st : ContractState) :
    evmcoreAcceptOwner st 0 = none := by
  simp [evmcoreAcceptOwner]
end LeanVerify
