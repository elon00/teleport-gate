import LeanVerify.Invariants
namespace LeanVerify
theorem teleport_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teleport_gateMint st amt val = none := by
  simp [teleport_gateMint, hLock]

theorem teleport_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teleport_gateUnitCostWei) : teleport_gateMint st amt val = none := by
  unfold teleport_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem teleport_gate_zero_owner_rejected (st : ContractState) :
    teleport_gateAcceptOwner st 0 = none := by
  simp [teleport_gateAcceptOwner]
end LeanVerify
