// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.WaterBottleInv'
class WaterBottleInv extends OwnedInv
	hidecategories(Shadow);

state Activated
{
}

defaultproperties
{
	HealingPct=2.0000000
	UrethraAmmoAdd=10
	bEdible=true
	Hint1="Might just give you that extra"
	Hint2="'ammo' you need for your 'gun'."
	HealingString="You drank a bottle of water."
	PowerupName="Nuka Aqua"
	PowerupDesc="Might just give you that extra 'ammo' you need for your 'gun'"
	InventoryGroup=100
	GroupOffset=8
	PickupClass=Class'PLInventory.WaterBottlePickup'
	Icon=Texture'PLHud.Icons.Icon_Inv_WaterBottle'
}
