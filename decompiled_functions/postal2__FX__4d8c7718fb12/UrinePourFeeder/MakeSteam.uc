Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePourFeeder.MakeSteam'
function MakeSteam()
{
	// End:0x39
	if(__NFUN_132__(__NFUN_114__(MySteam, none), __NFUN_254__(MySteam.__NFUN_284__(), 'FinishingUp')))
	{
		MySteam = __NFUN_278__(Class'FX.SteamEmitter', MyOwner);		
	}
	else
	{
		MySteam.Refresh();
		MySteam.__NFUN_298__(none);
	}
	return;
}
