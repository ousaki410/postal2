// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.BlastingCapInv'
class BlastingCapInv extends OwnedInv
	hidecategories(Shadow);

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	bAllowHints=false
	PowerupName="Blasting Cap"
	PowerupDesc="A component for making a bomb to blow up the Hell Hole seal."
	InventoryGroup=102
	GroupOffset=21
	PickupClass=Class'PLInventory.BlastingCapPickup'
	Icon=Texture'PLHud.Icons.Icon_Inv_BlastingCap'
}
