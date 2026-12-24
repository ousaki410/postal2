// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.FGrenadePickup'
class FGrenadePickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	AmmoGiveCount=4
	BounceSound=Sound'PL_FlashGrenadeSound.FlashGrenade_Bounce'
	MPAmmoGiveCount=4
	bNoBotPickup=true
	MaxDesireability=-1.0000000
	InventoryType=Class'PLInventory.FGrenadeWeapon'
	PickupMessage="You picked up some Flash Grenades."
	DrawType=8
	StaticMesh=StaticMesh'MrD_PL_Mesh.Weapons.Flash_Nade'
	CollisionRadius=35.0000000
	CollisionHeight=20.0000000
}
