// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.MotherboardInv'
class MotherboardInv extends OwnedInv
	hidecategories(Shadow);

state Activated
{
}

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	bAllowHints=false
	Hint1="Press %KEY_InventoryActivate% to install motherboard."
	PowerupName="Motherboard"
	PowerupDesc="Deliver these to Yeeland's Fun Land."
	InventoryGroup=102
	GroupOffset=16
	PickupClass=Class'PLInventory.MotherboardPickup'
	Icon=Texture'MrD_PL_Tex.HUD.motherboard_HUD'
}
