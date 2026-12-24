// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.EnsmallenWeapon'
class EnsmallenWeapon extends P2Weapon
	hidecategories(Shadow);

state InjectFinish extends NormalFire
{
}

defaultproperties
{
	ViolenceRank=1
	holdstyle=9
	switchstyle=9
	firingstyle=9
	bNoHudReticle=true
	PlayerMeleeDist=120.0000000
	NPCMeleeDist=80.0000000
	bBumpStartsFight=false
	WeaponSpeedLoad=2.0000000
	WeaponSpeedReload=4.0000000
	WeaponSpeedHolster=4.0000000
	WeaponSpeedShoot1=1.7500000
	WeaponSpeedShoot2=1.7500000
	AmmoName=Class'PLInventory.EnsmallenAmmoInv'
	TraceAccuracy=0.0050000
	bMeleeWeapon=true
	aimerror=200.0000000
	AIRating=0.0000000
	MaxRange=95.0000000
	InventoryGroup=0
	GroupOffset=6
	PickupClass=Class'PLInventory.EnsmallenPickup'
	BobDamping=1.1200000
	AttachmentClass=Class'PLInventory.EnsmallenAttachment'
	ItemName="Ensmallen Cure"
	Mesh=SkeletalMesh'MrD_PL_Anims.Needle_SM'
	Skins=/* Array type was not detected. */
}
