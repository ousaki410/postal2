// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.BeanBagWeapon'
class BeanBagWeapon extends P2Weapon
	hidecategories(Shadow);

state Idle
{
}

defaultproperties
{
	EnhancedSpeedMult=1.5000000
	ViolenceRank=9
	holdstyle=4
	switchstyle=4
	firingstyle=4
	bThrownByFiring=true
	ShakeOffsetTime=4.0000000
	bSpawnMuzzleFlash=true
	bMFAlwaysSpawn=true
	MFClass=Class'FX2.MuzzleSmoke03'
	MFBoneName="Motor"
	MFRelativeLocation=(X=0.0000000,Y=58.0000000,Z=10.0000000)
	AmmoName=Class'PLInventory.BeanBagGunAmmoInv'
	FireOffset=(X=75.0000000,Y=5.0000000,Z=-20.0000000)
	ShakeRotMag=(X=330.0000000,Y=35.0000000,Z=35.0000000)
	ShakeOffsetMag=(X=3.5000000,Y=2.5000000,Z=2.5000000)
	TraceAccuracy=53.9000015
	aimerror=1500.0000000
	MaxRange=900.0000000
	FireSound=Sound'PL_BeanBagSounds.BeanBag_Fire'
	InventoryGroup=10
	GroupOffset=3
	PickupClass=Class'PLInventory.BeanBagGunPickup'
	PlayerViewOffset=(X=1.0000000,Y=0.3000000,Z=-1.3000000)
	BobDamping=1.1200000
	AttachmentClass=Class'PLInventory.BeanBagGunAttachment'
	ItemName="Bean Bag Launcher"
	Mesh=SkeletalMesh'MrD_PL_Anims.MiniGun_D'
	Skins=/* Array type was not detected. */
	SoundRadius=355.0000000
}
