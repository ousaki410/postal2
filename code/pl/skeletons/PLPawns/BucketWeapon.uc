// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.BucketWeapon'
class BucketWeapon extends P2WeaponStreaming
	hidecategories(Shadow);

state Idle
{
}

defaultproperties
{
	MilkTex=ConstantColor'PL_BucketTex.malk'
	ProgressBarColor=(R=255,G=255,B=255,A=192)
	HudHint_GetCloser1="You're not close enough to a cow."
	HudHint_GetCloser2="Move in closer and face the cow's udders"
	HudHint_GetCloser3="before holding %KEY_Fire% to milk it."
	HudHint_NoMilk1="This cow's already been milked dry."
	HudHint_NoMilk2="Go look for another cow to milk."
	HudHint_StopWalking1="You can't milk while you're walking."
	HudHint_StopWalking2="Stand completely still before holding %KEY_Fire%."
	MilkingSounds=/* Array type was not detected. */
	RecognitionDist=900.0000000
	holdstyle=7
	switchstyle=7
	firingstyle=7
	bNoHudReticle=true
	ShakeOffsetTime=2.0000000
	PlayerMeleeDist=200.0000000
	NPCMeleeDist=200.0000000
	bAllowHints=true
	bShowHints=true
	HudHint1="Get close to the cow's udders"
	HudHint2="and hold %KEY_Fire% to milk it."
	bBumpStartsFight=false
	FirstPersonMeshSuffix="pl_bucket"
	WeaponSpeedLoad=1.5000000
	WeaponSpeedReload=1.5000000
	WeaponSpeedHolster=1.5000000
	WeaponSpeedShoot1Rand=0.2000000
	AmmoName=Class'PLPawns.BucketAmmoInv'
	AutoSwitchPriority=5
	FireOffset=(X=40.0000000,Y=10.0000000,Z=-1.0000000)
	TraceAccuracy=0.9000000
	bMeleeWeapon=true
	aimerror=0.0000000
	AIRating=0.1500000
	InventoryGroup=0
	GroupOffset=99
	PickupClass=Class'PLPawns.BucketPickup'
	BobDamping=0.9750000
	AttachmentClass=Class'PLPawns.BucketAttachment'
	ItemName="Bucket"
	Mesh=SkeletalMesh'PLBucket.pl_bucket'
	Skins=/* Array type was not detected. */
}
