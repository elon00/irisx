import LeanVerify.Transitions
namespace LeanVerify
def irisxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= irisxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
