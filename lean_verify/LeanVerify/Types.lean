-- Grounded in qmoosa-dao-subdao-spoke-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_subdao_spoke_sdkUnitCostWei : Nat := 100000
def qmoosa_dao_subdao_spoke_sdkMaxCap : Nat := 10000
def qmoosa_dao_subdao_spoke_sdkDecimals : Nat := 18
inductive QmoosaDaoSubdaoSpokeSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
