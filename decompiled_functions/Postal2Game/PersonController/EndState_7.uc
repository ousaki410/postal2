Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PoisonedByAnthrax.EndState'
function EndState()
{
	local float TakeDamage;

	super(Object).EndState();
	// End:0x79
	if(__NFUN_151__(MyPawn.Health, 0))
	{
		TakeDamage = __NFUN_171__(MyPawn.TakesAnthraxDamage, MyPawn.HealthMax);
		MyPawn.TakeDamage(int(TakeDamage), Attacker, MyPawn.Location, vect(0.0000000, 0.0000000, 1.0000000), Class'BaseFX.AnthKillDamage');
	}
	return;
}
