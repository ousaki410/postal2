Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterRing.SpawnPuddle'
function SpawnPuddle()
{
	local @NULL ReturnValue;

	// End:0x24
	if(__NFUN_119__(SpawnClass, none))
	{
		FireSource = __NFUN_278__(SpawnClass, Instigator,, Location);
	}
	return FireSource;
	return;
}
