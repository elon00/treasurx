import LeanVerify.Transitions
namespace LeanVerify
def treasurxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treasurxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
