import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_subdao_spoke_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_subdao_spoke_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
