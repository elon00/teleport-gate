-- Grounded in teleport-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def teleport_gateUnitCostWei : Nat := 100000
def teleport_gateMaxCap : Nat := 10000
def teleport_gateDecimals : Nat := 18
inductive TeleportGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
