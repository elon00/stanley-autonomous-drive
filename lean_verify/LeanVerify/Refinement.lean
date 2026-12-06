import LeanVerify.Correctness
namespace LeanVerify
def stanley_autonomous_driveInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stanley_autonomous_driveMint stanley_autonomous_driveInit 2 (2 * stanley_autonomous_driveUnitCostWei)).isSome = true := by decide
example : stanley_autonomous_driveMint { stanley_autonomous_driveInit with locked := 2 } 1 stanley_autonomous_driveUnitCostWei = none := by decide
example : stanley_autonomous_driveAcceptOwner stanley_autonomous_driveInit 0 = none := by decide
end LeanVerify
