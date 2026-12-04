import LeanVerify.Transitions
namespace LeanVerify
def meshzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
