import LeanVerify.Transitions
namespace LeanVerify
def bryan_parno_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bryan_parno_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
