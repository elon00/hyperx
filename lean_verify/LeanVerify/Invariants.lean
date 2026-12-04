import LeanVerify.Transitions
namespace LeanVerify
def hyperxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
