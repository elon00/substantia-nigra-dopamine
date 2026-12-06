-- Grounded in substantia-nigra-dopamine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def substantia_nigra_dopamineUnitCostWei : Nat := 100000
def substantia_nigra_dopamineMaxCap : Nat := 10000
def substantia_nigra_dopamineDecimals : Nat := 18
inductive SubstantiaNigraDopamineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
