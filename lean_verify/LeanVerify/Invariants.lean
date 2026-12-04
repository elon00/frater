import LeanVerify.Transitions
namespace LeanVerify
def fraterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fraterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
