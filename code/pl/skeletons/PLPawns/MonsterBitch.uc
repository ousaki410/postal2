// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.MonsterBitch'
class MonsterBitch extends PLBossPawn
	config(Footsteps)
	hidecategories(Shadow);

state Dying
{
}

defaultproperties
{
	CollisionClass=Class'PLPawns.MonsterBitchCollision'
	CollisionParts=/* Array type was not detected. */
	EyeOffset=(X=0.0000000,Y=0.0000000,Z=2000.0000000)
	BossEyeClass=Class'PLPawns.MonsterBitchBossEye'
	earlyclass=Class'PLPawns.MonsterBitchEarlyCheck'
	orbitheadclass=Class'PLPawns.MonsterBitchGaryHeadOrbit'
	ZapFactor=0.2500000
	RicHit[0]=Sound'WeaponSounds.bullet_ricochet1'
	RicHit[1]=Sound'WeaponSounds.bullet_ricochet2'
	sparkclass=Class'FX.SparkHitMachineGun'
	InhaleEventDamageType=Class'PLFX.MonsterBitchInhaleDamage'
	InhaleDudeEvent="AteDude"
	DialogMelee=/* Array type was not detected. */
	DialogAttack=/* Array type was not detected. */
	DialogHurt=/* Array type was not detected. */
	DialogCantHurt=/* Array type was not detected. */
	bNoDismemberment=true
	AW_SPMeshAnim=none
	ExtraAnims=/* Array type was not detected. */
	DeathVelMag=0.0000000
	CoreMeshAnim=MeshAnimation'PLCharacters.animMonsterBitch'
	bCellUser=false
	HealthMax=6000.0000000
	bIsFemale=true
	ControllerClass=Class'PLPawns.MonsterBitchController'
	ActorID="MonsterBitch"
	Mesh=SkeletalMesh'PLCharacters.MonsterBitch'
	Skins=/* Array type was not detected. */
	CullDistance=0.0000000
	SoundOcclusion=1
	TransientSoundVolume=255.0000000
	TransientSoundRadius=2048.0000000
	CollisionRadius=0.0000000
	CollisionHeight=0.0000000
	RotationRate=(Pitch=0,Yaw=20480,Roll=0)
}
