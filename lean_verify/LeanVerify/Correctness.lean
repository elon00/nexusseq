import LeanVerify.Security
namespace LeanVerify
theorem nexusseq_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nexusseqMint st amt val = some st') :
    st'.totalSupply <= nexusseqMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nexusseqMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nexusseq_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nexusseqMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nexusseqMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
