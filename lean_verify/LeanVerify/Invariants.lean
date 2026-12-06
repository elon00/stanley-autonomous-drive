import LeanVerify.Transitions
namespace LeanVerify
def stanley_autonomous_driveSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stanley_autonomous_driveMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
