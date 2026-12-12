Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLCowPawn.BeingMilkedBy'
function BeingMilkedBy()
{
	local @NULL Milker;

	// End:0x29
	if(__NFUN_119__(PLCowController(Controller), none))
	{
		PLCowController(Controller).BeingMilkedBy(Milker);
	}
	// End:0x66
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Milker, none), __NFUN_178__(CowMilk, float(0))), bDiesAfterMilked))
	{
		Health = 0;
		Died(none, Class'Engine.Suicided', Location);
	}
	return;
}
