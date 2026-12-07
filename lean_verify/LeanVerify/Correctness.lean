import LeanVerify.Security
namespace LeanVerify
theorem stanley_autonomous_drive_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : stanley_autonomous_driveMint st amt val = some st') :
    st'.totalSupply <= stanley_autonomous_driveMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold stanley_autonomous_driveMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem stanley_autonomous_drive_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : stanley_autonomous_driveMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold stanley_autonomous_driveMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
