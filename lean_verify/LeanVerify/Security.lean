import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_subdao_spoke_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_subdao_spoke_sdkMint st amt val = none := by
  simp [qmoosa_dao_subdao_spoke_sdkMint, hLock]

theorem qmoosa_dao_subdao_spoke_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_subdao_spoke_sdkUnitCostWei) : qmoosa_dao_subdao_spoke_sdkMint st amt val = none := by
  unfold qmoosa_dao_subdao_spoke_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_subdao_spoke_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_subdao_spoke_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_dao_subdao_spoke_sdkAcceptOwner]
end LeanVerify
