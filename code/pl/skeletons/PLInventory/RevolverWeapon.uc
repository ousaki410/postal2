// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.RevolverWeapon'
class RevolverWeapon extends DualCatableWeapon
	hidecategories(Shadow);

state Idle
{
}

defaultproperties
{
	MaxExecutionLevel=100
	MinExecutionCountForTaunt=3
	ExecutionReticle=Texture'P2Misc.Reticle.Reticle_Crosshair_Redline'
	ExecutionBarIcon=Texture'nathans.Inventory.b_Star_Shield'
	ExecutionFont=Font'P2Fonts.Fancy24'
	ExecutionBarColor=(R=180,G=10,B=10,A=120)
	bHintGainingExecution=true
	HudHint_GainExecution1="Take out enemies with the Revolver"
	HudHint_GainExecution2="to fill up the execution bar."
	bHintMarkingTargets=true
	HudHint_MarkTargets1="Hold the %KEY_AltFire% and highlight"
	HudHint_MarkTargets2="targets to mark them for execution."
	HudHint_MarkTargets3="Let go to perform a wild west quick draw."
	bHintExecutionCost=true
	HudHints_ExecutionCost1="Remember, not all enemies can"
	HudHints_ExecutionCost2="be marked for execution, but"
	HudHints_ExecutionCost3="most can!"
	ExceptionClassNames=/* Array type was not detected. */
	ExecutionCost=15
	ExecutionKillGain=20
	ExecutionAimTime=0.2000000
	WeaponSpeedReload=1.0000000
	WeaponSpeedTaunt=1.0000000
	MuzzleBoneName="dummy_muzzle"
	MuzzleSmokeEmitterClass=Class'PLInventory.RevolverMuzzleSmoke'
	TauntSound=Sound'PLWeapons.Revolver.Revolver_taunt1'
	ThirdPersonRelativeLocationLeft=(X=15.0000000,Y=-3.0000000,Z=-6.0000000)
	ThirdPersonRelativeRotationLeft=(Pitch=-16384,Yaw=16384,Roll=0)
	StartShotsWithCat=9
	CatFireSound=Sound'WeaponSounds.machinegun_catfire'
	bAttachCat=true
	CatBoneName="dummy_muzzle"
	CatRelativeLocation=(X=0.0000000,Y=0.0000000,Z=3.0000000)
	CatRelativeRotation=(Pitch=0,Yaw=16384,Roll=0)
	ViolenceRank=3
	RecognitionDist=900.0000000
	HolsterSound=Sound'PLWeapons.Revolver.Revolver_holster1'
	AI_BurstCountExtra=3
	AI_BurstTime=0.8000000
	holdstyle=1
	switchstyle=1
	firingstyle=1
	MinRange=250.0000000
	ShakeOffsetTime=2.2000000
	bAllowHints=true
	bShowHints=true
	CombatRating=3.0000000
	FirstPersonMeshSuffix="Pistol"
	WeaponSpeedShoot1=1.5000000
	WeaponSpeedShoot2=0.7500000
	AltFireSound=Sound'PLWeapons.Revolver.Revolver_shoot2'
	OverrideHUDIcon=Texture'RevolverTex.hud_Revolver'
	bAllowMiddleFinger=true
	bSpawnMuzzleFlash=true
	MFBoneName="dummy_muzzle"
	MFTex=Texture'Timb.muzzle_flash.pistol_corona'
	MFScale=(Min=0.8000000,Max=0.8000000)
	AmmoName=Class'PLInventory.RevolverAmmoInv'
	AutoSwitchPriority=2
	ShakeRotMag=(X=220.0000000,Y=30.0000000,Z=30.0000000)
	ShakeRotTime=2.2000000
	ShakeOffsetMag=(X=10.0000000,Y=2.0000000,Z=2.0000000)
	TraceAccuracy=0.1500000
	aimerror=400.0000000
	AIRating=0.2000000
	MaxRange=1024.0000000
	FireSound=Sound'PLWeapons.Revolver.Revolver_shoot1'
	SelectSound=Sound'PLWeapons.Revolver.Revolver_load1'
	FlashOffsetY=0.1500000
	FlashOffsetX=0.2150000
	FlashLength=0.0100000
	MuzzleFlashSize=128.0000000
	MFTexture=Texture'Timb.muzzle_flash.pistol_corona'
	MuzzleFlashScale=2.4000001
	MuzzleFlashStyle=1
	InventoryGroup=2
	GroupOffset=3
	PickupClass=Class'PLInventory.RevolverPickup'
	PlayerViewOffset=(X=0.0000000,Y=0.0000000,Z=-10.0000000)
	BobDamping=1.1200000
	ThirdPersonRelativeLocation=(X=15.0000000,Y=0.0000000,Z=6.0000000)
	ThirdPersonRelativeRotation=(Pitch=16384,Yaw=16384,Roll=0)
	AttachmentClass=Class'PLInventory.RevolverAttachment'
	ItemName="Revolver"
	Mesh=SkeletalMesh'PL_Revolver_Mesh.pl_revolver_viewmodel'
	Skins=/* Array type was not detected. */
	AmbientGlow=90
	SoundRadius=255.0000000
}
