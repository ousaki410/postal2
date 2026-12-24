// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.MutantChampController'
class MutantChampController extends P2EAIController
	hidecategories(Shadow);

state LayDown
{
}

defaultproperties
{
	ThinkInterval=0.1000000
	AnimBlendTime=0.1000000
	DudeReachedRadius=128.0000000
	DestinationReachedRadius=128.0000000
	IdleAnim=(Anim="stand",Rate=1.0000000,AnimTime=10.5299997)
	WalkAnim=(Anim="Walk",Rate=1.0000000,AnimTime=1.0599999)
	runanim=(Anim="Run",Rate=1.0000000,AnimTime=1.0300000)
	MouthBone="Bip001 Ponytail1Nub"
	FLPawBone="Bip001 L Finger0"
	FRPawBone="Bip001 R Finger0"
	BLPawBone="Bip001 L Toe0"
	BRPawBone="Bip001 R Toe0"
	RoarTime=3.5300000
	RoarAnim=(Anim="Roar",AnimTime=3.5300000)
	RoarSound=Sound'PLAnimalSounds.dogg.mutdog_roar'
	FireballCooldown=60.0000000
	FireballTime=4.5999999
	FireballOffset=(X=0.0000000,Y=15.0000000,Z=0.0000000)
	FireballRotationOffset=(Pitch=-16384,Yaw=-32768,Roll=0)
	FireballProjectileClass=Class'PLPawns.MutantChampHomingProjectile'
	FireballAnim=(Anim="bark",AnimTime=2.3000000)
	FireballSound=Sound'PLAnimalSounds.dogg.mutdog_biting2'
	FlamethrowerStartAngle=30.0000000
	FlamethrowerCooldown=15.0000000
	FlamethrowerTime=2.7000000
	FlamethrowerRange=750.0000000
	FlamethrowerRelativeLocation=(X=0.0000000,Y=15.0000000,Z=0.0000000)
	FlamethrowerRelativeRotation=(Pitch=0,Yaw=-24576,Roll=0)
	FlamethrowerEmitterClass=Class'PLFX.MutantChampFlamethrower'
	FlamethrowerAnim=(Anim="Flamethrower",AnimTime=2.7000000)
	NapalmPissCooldown=1.0000000
	NapalmPissTime=3.3599999
	NapalmPissRange=1500.0000000
	NapalmPissAnim=(Anim="piss",AnimTime=3.3599999)
	BiteTime=1.3600000
	BiteRange=600.0000000
	BiteLocationOffset=(X=-120.0000000,Y=0.0000000,Z=0.0000000)
	BiteRadius=300.0000000
	BiteAngle=45.0000000
	BiteDamage=30.0000000
	BiteFlyVel=250.0000000
	BiteMomentum=60000.0000000
	BiteDamageType=Class'PLFX.MutantChampBiteDamage'
	BiteAnim=(Anim="Bite",AnimTime=1.3600000)
	BiteSound=Sound'PLAnimalSounds.dogg.mutdog_biting3'
	FlailCooldown=30.0000000
	FlailTime=1.1600000
	FlailReleaseTime=1.3600000
	FlailLocationOffset=(X=0.0000000,Y=140.0000000,Z=0.0000000)
	FlailRotationOffset=(Pitch=-16384,Yaw=-32768,Roll=0)
	FlailDamage=15.0000000
	FlailReleaseVel=2000.0000000
	FlailDamageType=Class'PLFX.MutantChampBiteDamage'
	FlailAnim=(Anim="attack",AnimTime=1.1600000)
	FlailReleaseAnim=(Anim="AttackRelease",AnimTime=1.3600000)
	FlailSound=Sound'PLAnimalSounds.dogg.mutdog_meanbark2'
	StompCooldown=10.0000000
	StompTime=2.1800001
	StompRange=750.0000000
	StompDamage=60.0000000
	StompRadius=500.0000000
	StompFlyVel=750.0000000
	StompMomentum=60000.0000000
	StompShakeMag=150.0000000
	StompDamageType=Class'PLFX.MutantChampMeleeDamage'
	StompImpactEmitterClass=Class'Postal2Holidays.EasterBunnyGroundImpact'
	StompAnim=(Anim="Stomp",AnimTime=4.3600001)
	StompSound=Sound'WeaponSounds.foot_kickwall'
	JumpStompTime=0.8600000
	JumpStompRange=300.0000000
	JumpStompDamage=60.0000000
	JumpStompRadius=500.0000000
	JumpStompFlyVel=750.0000000
	JumpStompMomentum=60000.0000000
	JumpStompShakeMag=150.0000000
	JumpStompDamageType=Class'PLFX.MutantChampMeleeDamage'
	JumpStompAnim=(Anim="pounce",AnimTime=0.8600000)
	FootstepRadius=500.0000000
	FootstepDamage=15.0000000
	FootstepFlyVel=500.0000000
	FootstepMomentum=60000.0000000
	FootstepShakeMag=75.0000000
	FootstepDamageType=Class'PLFX.MutantChampMeleeDamage'
	MinMagForShake=20.0000000
	MaxShakeDist=2000.0000000
	StunHealthPct=0.1000000
	CureFailedHealthPct=0.4000000
	StunStartTime=2.7000000
	StunTime=5.0000000
	StunRecoverTime=2.7000000
	StunShotTime=0.7000000
	StunStartAnim=(Anim="StunStart",AnimTime=2.7000000)
	StunAnim=(Anim="StunLoop",Rate=1.0000000,AnimTime=6.6999998)
	StunRecoverAnim=(Anim="StunEnd",AnimTime=2.7000000)
	StunShotAnim=(Anim="StunShotReaction",AnimTime=0.7000000)
	StunnedSound=Sound'PLAnimalSounds.dogg.mutdog_whimper2'
	StunCollapseRadius=1000.0000000
	StunCollapseShakeMag=150.0000000
	StunCollapseFlyVel=750.0000000
	ShrinkExponent=2.0000000
	LayDownStartTime=2.0300000
	LayDownStartAnim=(Anim="lay_in",AnimTime=2.0300000)
	LayDownAnim=(Anim="lay_on",AnimTime=2.0300000)
	FreeMovementStage=2
	CureStages=/* Array type was not detected. */
	CollisionBoltonClass=Class'PLPawns.MutantChampCollision'
	CollisionBoltons=/* Array type was not detected. */
	bCanUseFlamethrower=true
	bCanUseNapalmPiss=true
	bCanUseFlail=true
	bCanUseStomp=true
	PathNotFoundThreshold=10
}
