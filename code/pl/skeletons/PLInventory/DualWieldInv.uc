// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.DualWieldInv'
class DualWieldInv extends OwnedInv
	hidecategories(Shadow);

state Activated
{
}

defaultproperties
{
	DrinkSound=Sound'PL-ItemSounds.DualWield.DualWieldDrink'
	Hint1="Press %KEY_InventoryActivate% to double your firepower with a sugar surge!"
	PowerupName="Habib's Power Station"
	PowerupDesc="Doubles your penetration power for pleasing all your wives! -Habib"
	InventoryGroup=100
	PickupClass=Class'PLInventory.DualWieldPickup'
	Icon=Texture'MrD_PL_Tex.HUD.Ballz_HUD'
}
