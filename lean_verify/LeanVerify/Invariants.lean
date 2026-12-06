import LeanVerify.Transitions
namespace LeanVerify
def teleport_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teleport_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
