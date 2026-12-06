-- Grounded in stanley-autonomous-drive (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stanley_autonomous_driveUnitCostWei : Nat := 100000
def stanley_autonomous_driveMaxCap : Nat := 10000
def stanley_autonomous_driveDecimals : Nat := 18
inductive StanleyAutonomousDriveErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
