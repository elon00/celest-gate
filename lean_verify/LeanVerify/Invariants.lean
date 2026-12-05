import LeanVerify.Transitions
namespace LeanVerify
def celest_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= celest_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
