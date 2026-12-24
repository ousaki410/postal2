// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.WeedWeapon'
class WeedWeapon extends ChainsawWeapon
	hidecategories(Shadow);

function ();

defaultproperties
{
	SpinUpTime=0.7500000
	SpinDownTime=2.0000000
	DeltaTimeForHit=0.0500000
	WeedMesh=StaticMesh'PL_tylermesh2.Compound_GREEN.weed_plant'
	WeedHitEmitter=Class'PLFX.WeedShredEmitter'
	WeedHitSound=Sound'LevelSoundsToo.Bush.bush04'
	IdleSound=Sound'PL_WeedWhackerSounds.weed_idle'
	BloodSkins=/* Array type was not detected. */
	soundStart=Sound'PL_WeedWhackerSounds.weed_streamstart'
	soundLoop1=Sound'PL_WeedWhackerSounds.weed_streamloop'
	soundEnd=Sound'PL_WeedWhackerSounds.weed_streamend'
	bDelayedStartSound=true
	WeaponSpeedPrep=1.0000000
	WeaponSpeedEnd=1.0000000
	HolsterSound=Sound'PL_WeedWhackerSounds.weed_holster'
	holdstyle=9
	switchstyle=9
	firingstyle=9
	WeaponSpeedLoad=1.0000000
	WeaponSpeedHolster=1.0000000
	WeaponSpeedShoot1Rand=0.0000000
	AltFireSound=Sound'PL_WeedWhackerSounds.weed_altfire'
	OverrideHUDIcon=Texture'MrD_PL_Tex.HUD.WeedHUD'
	SelectSound=Sound'PL_WeedWhackerSounds.weed_select'
	GroupOffset=96
	PickupClass=Class'PLInventory.WeedPickup'
	ThirdPersonRelativeLocation=(X=24.0000000,Y=-18.0000000,Z=-20.0000000)
	ThirdPersonRelativeRotation=(Pitch=34000,Yaw=8000,Roll=26000)
	AttachmentClass=Class'PLInventory.WeedAttachment'
	ItemName="Weed Whacker"
	Mesh=SkeletalMesh'PLWeedwhackerMESH.pl_weedwhacker'
	Skins=/* Array type was not detected. */
}
