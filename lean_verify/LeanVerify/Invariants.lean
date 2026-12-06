import LeanVerify.Transitions
namespace LeanVerify
def cassini_huygens_descentSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cassini_huygens_descentMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
