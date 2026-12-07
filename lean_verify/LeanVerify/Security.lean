import LeanVerify.Invariants
namespace LeanVerify
theorem stanley_autonomous_drive_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stanley_autonomous_driveMint st amt val = none := by
  simp [stanley_autonomous_driveMint, hLock]

theorem stanley_autonomous_drive_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stanley_autonomous_driveUnitCostWei) : stanley_autonomous_driveMint st amt val = none := by
  unfold stanley_autonomous_driveMint
  simp [Nat.not_le_of_lt hUnder]

theorem stanley_autonomous_drive_zero_owner_rejected (st : ContractState) :
    stanley_autonomous_driveAcceptOwner st 0 = none := by
  simp [stanley_autonomous_driveAcceptOwner]
end LeanVerify
