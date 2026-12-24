// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.PLZombie'
class PLZombie extends AWZombie
	config(Footsteps)
	hidecategories(Shadow);

function ();

defaultproperties
{
	GenDifficultyMod=3.0000000
	AttackChanceSmash=0.5000000
	bVomitLeadsTarget=true
	VomitDamage=50.0000000
	ZWalkPct=0.3500000
	SwipeDamage=20.0000000
	SmashDamage=50.0000000
	ChargeFreq=0.4500000
	VomitFreq=0.5000000
	SpitSpeedMin=600.0000000
	SpitSpeedMax=1000.0000000
	WalkAttackTimeHalf=1.0000000
	ChargeAttackTimeHalf=0.5000000
	CrawlAttackTimeHalf=1.5000000
	PreSledgeChargeFreq=0.7000000
	PreSledgeAttackFreq=0.7000000
	PreSledgeFleeFreq=0.9000000
	vomitclass=Class'PLFX.PLVomitProjectile'
	Gang="ZombieGang"
	ControllerClass=Class'PLPawns.PLZombieController'
	ActorID="PLZombie"
	AmbientGlow=30
}
