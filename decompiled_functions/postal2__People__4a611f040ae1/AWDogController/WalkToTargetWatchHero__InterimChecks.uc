Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.WalkToTargetWatchHero.InterimChecks'
function InterimChecks()
{
	local float Dist;

	Dist = __NFUN_225__(__NFUN_216__(Hero.Location, MyPawn.Location));
	// End:0x43
	if(__NFUN_177__(Dist, float(450)))
	{
		GoToHero(, StateChange);
	}
	// End:0x56
	if(__NFUN_154__(int(StateChange), 0))
	{
		super.InterimChecks();
	}
	return;
}
