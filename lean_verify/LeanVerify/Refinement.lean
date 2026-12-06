import LeanVerify.Correctness
namespace LeanVerify
def substantia_nigra_dopamineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (substantia_nigra_dopamineMint substantia_nigra_dopamineInit 2 (2 * substantia_nigra_dopamineUnitCostWei)).isSome = true := by decide
example : substantia_nigra_dopamineMint { substantia_nigra_dopamineInit with locked := 2 } 1 substantia_nigra_dopamineUnitCostWei = none := by decide
example : substantia_nigra_dopamineAcceptOwner substantia_nigra_dopamineInit 0 = none := by decide
end LeanVerify
