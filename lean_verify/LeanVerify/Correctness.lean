import LeanVerify.Security
namespace LeanVerify
theorem cassini_huygens_descent_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cassini_huygens_descentMint st amt val = some st') :
    st'.totalSupply <= cassini_huygens_descentMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cassini_huygens_descentMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cassini_huygens_descent_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cassini_huygens_descentMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cassini_huygens_descentMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
