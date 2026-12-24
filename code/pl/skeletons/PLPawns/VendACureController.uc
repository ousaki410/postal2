// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.VendACureController'
class VendACureController extends P2EAIController
	hidecategories(Shadow);

state DeActivate
{
}

defaultproperties
{
	IdleThinkInterval=0.1000000
	MoveThinkInterval=0.1000000
	IdleWaitTime=2.0000000
	RangedTargetWaitTime=10.0000000
	RangedAttackBias=0.2500000
	RangedAttackSwitchTime=5.0000000
	MeleeAttackRange=(Min=96.0000000,Max=128.0000000)
	MeleeAttacks=/* Array type was not detected. */
	MeleeHitSound=Sound'WeaponSounds.foot_kickhead'
	UrineProjectileSpread=1024
	UrineProjectileSpeed=1280.0000000
	RangedAttack=(Duration=1.0000000,Anim=(Anim="Ranged",AnimTime=1.7000000))
	UrineFireOffset=(X=24.0000000,Y=0.0000000,Z=16.0000000)
	UrineProjectileClass=Class'PLPawns.VendACureProjectile'
	UnrineDazeBreakTime=5.0000000
	UrineHitAngle=67.5000000
	DeactivateUrineAmount=1.0000000
	IdleDialogIntervals=(Min=10.0000000,Max=15.0000000)
	CombatTauntIntervals=(Min=10.0000000,Max=15.0000000)
	PainSoundInterval=(Min=5.0000000,Max=10.0000000)
	TalkAbandonTime=10.0000000
	TalkAbandonRadius=500.0000000
	GreetingSounds=/* Array type was not detected. */
	IdleSounds=/* Array type was not detected. */
	UrineReactionSounds=/* Array type was not detected. */
	ThankSounds=/* Array type was not detected. */
	CombatTauntSounds=/* Array type was not detected. */
	PainSounds=/* Array type was not detected. */
	DeactivationSounds=/* Array type was not detected. */
	DeathScreamSounds=/* Array type was not detected. */
	MoveReachedRadius=128.0000000
	InterestReachedRadius=200.0000000
	PathNotFoundThreshold=10
	bPlayPainSound=true
	bPatrolDownList=true
	PatrolNodePtr=-1
	VisionFOV=360.0000000
	VisionRange=2000.0000000
}
