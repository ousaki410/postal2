// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.CureInv'
class CureInv extends OwnedInv
	hidecategories(Shadow);

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	Hint1="Get this back to Big McWillis."
	PowerupName="Cure Chemicals"
	PowerupDesc="Get these back to Big McWillis."
	InventoryGroup=102
	GroupOffset=19
	PickupClass=Class'PLInventory.CurePickup'
	Icon=Texture'MrD_PL_Tex.HUD.Needle_HUD'
}
