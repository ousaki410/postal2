// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.LabMonkeyController'
class LabMonkeyController extends P2EAIController
	hidecategories(Shadow);

state AttackEnemy
{
}

defaultproperties
{
	MoveReachedRadius=64.0000000
	MoveWalkRadius=192.0000000
	ExitRadius=128.0000000
	PathNotFoundMax=3
	TeleportRadius=1536.0000000
	TeleportMinRadiusFromDude=128.0000000
	OutOfSightAngle=180.0000000
	IdleThinkInterval=0.2000000
	MoveThinkInterval=0.1000000
	AttackThinkInterval=0.1000000
	PathWaitTime=2.0000000
	bCanFirePistol=true
	FiringFOV=30.0000000
	EnemyAbandonRadius=1536.0000000
	FiringInterval=(Min=1.0000000,Max=2.0000000)
	EnemyFiringRange=(Min=512.0000000,Max=1024.0000000)
	IdleDialogInterval=(Min=5.0000000,Max=10.0000000)
	SpotSoundChance=0.2500000
	IdleSounds=/* Array type was not detected. */
	SpotSounds=/* Array type was not detected. */
	PainSounds=/* Array type was not detected. */
	DeathSounds=/* Array type was not detected. */
	VisionFOV=360.0000000
	VisionRange=1024.0000000
}
