import LeanVerify.Transitions
namespace LeanVerify
def vibexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vibexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
