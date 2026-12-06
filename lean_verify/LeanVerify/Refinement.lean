import LeanVerify.Correctness
namespace LeanVerify
def teleport_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teleport_gateMint teleport_gateInit 2 (2 * teleport_gateUnitCostWei)).isSome = true := by decide
example : teleport_gateMint { teleport_gateInit with locked := 2 } 1 teleport_gateUnitCostWei = none := by decide
example : teleport_gateAcceptOwner teleport_gateInit 0 = none := by decide
end LeanVerify
