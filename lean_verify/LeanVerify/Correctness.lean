import LeanVerify.Security
namespace LeanVerify
theorem evmcore_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : evmcoreMint st amt val = some st') :
    st'.totalSupply <= evmcoreMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold evmcoreMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem evmcore_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : evmcoreMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold evmcoreMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
