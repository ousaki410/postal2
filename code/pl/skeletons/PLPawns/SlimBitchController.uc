// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.SlimBitchController'
class SlimBitchController extends P2EAIController
	hidecategories(Shadow);

state FinisherLand
{
}

defaultproperties
{
	ThinkInterval=0.1000000
	MoveReachedRadius=128.0000000
	AnimBlendTime=0.1000000
	LedgeNodeTag="LedgeNode"
	IdleAnim=(Anim="bitch_idle",Rate=1.0000000,AnimTime=3.3599999)
	WalkAnim=(Anim="s_walk_4",Rate=1.0000000,AnimTime=1.1600000)
	runanim=(Anim="bitch_run",Rate=1.0000000,AnimTime=0.6300000)
	PathNotFoundThreshold=10
	CombatTauntInterval=(Min=10.0000000,Max=15.0000000)
	PainSoundInterval=(Min=7.0000000,Max=10.0000000)
	CombatTaunts=/* Array type was not detected. */
	BansheeScreamSounds=/* Array type was not detected. */
	PainSounds=/* Array type was not detected. */
	CakeReactions=/* Array type was not detected. */
	VictoryTaunts=/* Array type was not detected. */
	SwordSwingSounds=/* Array type was not detected. */
	SwordHitSounds=/* Array type was not detected. */
	SlashMovementSpeed=750.0000000
	SlashRadius=150.0000000
	StartSlashRadius=175.0000000
	StartSlashAngle=30.0000000
	SlashDamageType=Class'PLFX.SlimBitchKatanaDamage'
	HorizontalSlashDamage=30.0000000
	HorizontalSlashMomentum=60000.0000000
	HorizontalSlashAngle=180.0000000
	VerticalSlashDamage=30.0000000
	VerticalSlashMomentum=60000.0000000
	VerticalSlashAngle=45.0000000
	BansheeScreamTime=1.0000000
	BansheeScreamAnim=(Anim="bitch_shriek",AnimTime=2.0300000)
	bUseHigherLeapArcFromDude=true
	bUseHigherLeapArcToLedge=true
	LeapToDudeSpeed=1500.0000000
	LeapBackFromDudeSpeed=1500.0000000
	LeapToLedgeSpeed=1500.0000000
	LeapTowardMinDistance=750.0000000
	LeapBackDistance=1000.0000000
	LeapPrepTime=0.5300000
	LeapLandTime=0.7000000
	LeapPrepAnim=(Anim="LeapStart",AnimTime=0.5300000)
	LeapAnim=(Anim="LeapLoop",Rate=1.0000000,AnimTime=0.3600000)
	LeapLandAnim=(Anim="LeapLand",AnimTime=0.7000000)
	BasicSlashTime=1.0000000
	BasicSlashAnims=/* Array type was not detected. */
	DashSlashCooldown=5.0000000
	DashSlashMinDistance=500.0000000
	DashSlashMinCakeDistance=250.0000000
	DashSlashSpeed=2000.0000000
	DashSlashHomingMinDistance=500.0000000
	DashSlashStopTime=1.0000000
	DashSlashHitDampFactor=0.3500000
	DashSlashFinisherDampFactor=0.2500000
	DashSlashMissDampFactor=0.5000000
	DashSlashWallHitDampFactor=0.3000000
	DashSlashPrepTime=1.0000000
	DashSlashStartTime=0.9000000
	DashSlashTime=1.0000000
	DashSlashEndTime=0.8600000
	DashSlashCakeTime=1.3800000
	DashSlashCakeCheckOffsets=/* Array type was not detected. */
	DashPrepAnim=(Anim="DashSlicePrep",AnimTime=1.0000000)
	DashStartAnim=(Anim="DashSliceStart",AnimTime=0.9000000)
	DashHitAnim=(Anim="DashSliceHit",AnimTime=1.3600000)
	DashMissAnim=(Anim="DashSliceMiss",AnimTime=0.8600000)
	DashCakeAnim=(Anim="DashSliceCakeSmash",AnimTime=2.7600000)
	FinisherHealthPct=0.5000000
	FinisherCooldown=20.0000000
	FinisherUpwardSlashDamage=30.0000000
	FinisherUpwardSlashAngle=120.0000000
	FinisherUpwardSlashTime=1.3000000
	FinisherHeight=1000.0000000
	FinisherOffset=150.0000000
	FinisherDudeJumpTime=1.9299999
	FinisherBitchJumpTime=0.9300000
	FinisherAerialLoops=4
	FinisherAerialSlashDamage=6.0000000
	FinisherAerialTime=0.6800000
	FinisherDownwardSlashDamage=30.0000000
	FinisherDownardSlashVelocity=500.0000000
	FinisherDownwardSlashTime=2.0300000
	FinisherFallTime=0.0300000
	FinisherLandTime=1.8000000
	FinisherUpwardSlashAnim=(Anim="FinisherUppercut",AnimTime=1.5300000)
	FinisherJumpAnim=(Anim="FinisherAirJump",AnimTime=0.9300000)
	FinisherAerialAnim=(Anim="FinisherFlurrySlice",AnimTime=1.3600000)
	FinisherDownSlashAnim=(Anim="FinisherDownSlice",AnimTime=2.0300000)
	FinisherFallAnim=(Anim="FinisherFall",AnimTime=0.0300000)
	FinisherLandAnim=(Anim="DiveKickEnd",AnimTime=1.8000000)
	bCanBeBlinded=true
	ReblindDelay=1.0000000
	BlindFallTime=1.6000000
	BlindGetUpTime=1.5000000
	BlindStartTime=2.7000000
	BlindTime=2.0000000
	BlindEndTime=1.0300000
	BlindFallAnim=(Anim="GrabFallDown",AnimTime=1.6000000)
	BlindGetUpAnim=(Anim="GrabGetUp",AnimTime=1.5000000)
	BlindStartAnim=(Anim="pl_blindreaction_in",AnimTime=2.7000000)
	BlindAnim=(Anim="pl_blindreaction_loop",Rate=1.0000000,AnimTime=2.3599999)
	BlindEndAnim=(Anim="pl_blindreaction_out",AnimTime=1.0300000)
	CakesForTakedown=4
	DanceAnimBlendTime=0.1000000
	GestureAnims=/* Array type was not detected. */
	DanceAnims=/* Array type was not detected. */
	bPlayPainSound=true
	bCanUseDashSlash=true
	bCanUseFinisher=true
	PrebattleWaitTime=1.5000000
	bControlAnimations=true
}
