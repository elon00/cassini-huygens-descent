-- Grounded in cassini-huygens-descent (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cassini_huygens_descentUnitCostWei : Nat := 100000
def cassini_huygens_descentMaxCap : Nat := 10000
def cassini_huygens_descentDecimals : Nat := 18
inductive CassiniHuygensDescentErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
