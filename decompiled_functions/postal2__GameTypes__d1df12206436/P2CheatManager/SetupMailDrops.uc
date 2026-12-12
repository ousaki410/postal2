Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.SetupMailDrops'
function SetupMailDrops()
{
	local int i;

	// End:0x0E
	if(__NFUN_151__(ValidMailDrops.Length, 0))
	{
		return;
	}
	N = Outer.Level.NavigationPointList;
	J0x2B:

	// End:0x7B [Loop If]
	if(__NFUN_119__(N, none))
	{
		// End:0x64
		if(__NFUN_258__(N.Class, Class'Engine.PathNode'))
		{
			ValidMailDrops.Insert(0, 1);
			ValidMailDrops[0] = N;
		}
		N = N.nextNavigationPoint;
		// [Loop Continue]
		goto J0x2B;
	}
	return;
}
