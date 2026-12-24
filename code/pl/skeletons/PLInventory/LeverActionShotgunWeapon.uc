// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.LeverActionShotgunWeapon'
class LeverActionShotgunWeapon extends DualCatableWeapon
	hidecategories(Shadow);

function ();

defaultproperties
{
	AltDamageTypeInflicted=Class'BaseFX.BurnedDamage'
	AltDamageAmount=1.0000000
	LeverSound=Sound'WeaponSoundsToo.1887Lever'
	StartShotsWithCat=9
	CatFireSound=Sound'WeaponSounds.shotgun_catfire'
	bAttachCat=true
	CatBoneName="dummy_muzzle"
	CatRelativeLocation=(X=0.0000000,Y=2.0000000,Z=3.0000000)
	CatRelativeRotation=(Pitch=0,Yaw=16384,Roll=0)
	bUsesAltFire=true
	ViolenceRank=3
	RecognitionDist=1100.0000000
	ShotCountMaxForNotify=4
	AI_BurstCountMin=3
	holdstyle=5
	switchstyle=5
	firingstyle=5
	MinRange=200.0000000
	ShakeOffsetTime=2.5000000
	bAllowHints=true
	bShowHints=true
	HudHint1="Press %KEY_AltFire% for incendiary rounds."
	CombatRating=4.0000000
	FirstPersonMeshSuffix="Shotgun"
	WeaponSpeedIdle=1.0000000
	OverrideHUDIcon=Texture'MrD_PL_Tex.HUD.LeverHUD'
	bSpawnMuzzleFlash=true
	MFBoneName="dummy_muzzle"
	MFTex=Texture'Timb.muzzle_flash.shotgun_corona'
	AmmoName=Class'Inventory.ShotGunBulletAmmoInv'
	AutoSwitchPriority=3
	ShakeRotMag=(X=400.0000000,Y=50.0000000,Z=50.0000000)
	ShakeRotTime=2.5000000
	ShakeOffsetMag=(X=20.0000000,Y=4.0000000,Z=4.0000000)
	TraceAccuracy=0.7000000
	aimerror=400.0000000
	AIRating=0.3000000
	MaxRange=512.0000000
	FireSound=Sound'WeaponSounds.shotgun_fire'
	FlashOffsetY=-0.0500000
	FlashOffsetX=0.0600000
	FlashLength=0.0500000
	MuzzleFlashSize=128.0000000
	MFTexture=Texture'Timb.muzzle_flash.shotgun_corona'
	MuzzleFlashScale=2.4000001
	MuzzleFlashStyle=1
	InventoryGroup=3
	GroupOffset=1
	PickupClass=Class'PLInventory.LeverActionShotgunPickup'
	PlayerViewOffset=(X=8.0000000,Y=0.0000000,Z=-12.0000000)
	BobDamping=1.1200000
	AttachmentClass=Class'PLInventory.LeverActionShotgunAttachment'
	ItemName="Lever-Action Shotgun"
	Mesh=SkeletalMesh'PL_Win_1887.pl_win_1887_viewmodel'
	Skins=/* Array type was not detected. */
	SoundRadius=255.0000000
}
