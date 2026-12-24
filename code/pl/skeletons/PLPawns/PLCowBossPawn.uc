// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLCowBossPawn'
class PLCowBossPawn extends AWCowBossPawn
	config(User)
	hidecategories(Shadow);

defaultproperties
{
	ChargeGroundSpeed=1250.0000000
	EyeOffset=(X=0.0000000,Y=0.0000000,Z=400.0000000)
	SquirtSpeedMin=300.0000000
	SquirtSpeedMax=500.0000000
	HealthMax=2000.0000000
	Gang="ZombieGang"
	WalkingPct=0.4000000
	ControllerClass=Class'PLPawns.PLCowBossController'
	ActorID="PLCowBossPawn"
	AmbientGlow=30
}
