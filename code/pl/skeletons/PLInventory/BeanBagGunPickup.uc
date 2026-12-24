// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.BeanBagGunPickup'
class BeanBagGunPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	AmmoGiveCount=30
	BounceSound=Sound'MiscSounds.Doors.MetalCrateDoor'
	MPAmmoGiveCount=30
	InventoryType=Class'PLInventory.BeanBagWeapon'
	PickupMessage="You've picked up a Bean Bag Gun"
	DrawType=8
	StaticMesh=StaticMesh'MrD_PL_Mesh.Weapons.Minigun_PU'
}
