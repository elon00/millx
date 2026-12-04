import LeanVerify.Transitions
namespace LeanVerify
def millxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= millxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
