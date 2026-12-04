import LeanVerify.Security
namespace LeanVerify
theorem hyperx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hyperxMint st amt val = some st') :
    st'.totalSupply <= hyperxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hyperxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hyperx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hyperxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hyperxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
