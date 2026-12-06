import LeanVerify.Security
namespace LeanVerify
theorem substantia_nigra_dopamine_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : substantia_nigra_dopamineMint st amt val = some st') :
    st'.totalSupply <= substantia_nigra_dopamineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold substantia_nigra_dopamineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem substantia_nigra_dopamine_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : substantia_nigra_dopamineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold substantia_nigra_dopamineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
