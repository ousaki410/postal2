Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireElephantEmitter.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_267__(__NFUN_215__(MyPawn.Location, __NFUN_214__(MyPawn.Velocity, float(12))));
	super.Tick(DeltaTime);
	__NFUN_184__(PawnDamagePortion, __NFUN_171__(DeltaTime, Damage));
	usedamage = int(PawnDamagePortion);
	// End:0x9B
	if(__NFUN_151__(usedamage, 0))
	{
		MyPawn.TakeDamage(usedamage, Instigator, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.OnFireDamage');
		__NFUN_185__(PawnDamagePortion, float(usedamage));
	}
	// End:0xB6
	if(__NFUN_152__(MyPawn.Health, 0))
	{
		__NFUN_113__('Fading');
	}
	return;
}
