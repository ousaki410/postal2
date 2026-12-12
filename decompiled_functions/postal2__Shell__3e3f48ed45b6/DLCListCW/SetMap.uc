Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCListCW.SetMap'
function SetMap()
{
	local string MapName;

	i = 0;
	J0x07:

	// End:0x68 [Loop If]
	if(__NFUN_150__(i, DLCItems.Length))
	{
		// End:0x5E
		if(__NFUN_122__(DLCItems[i].DLCSummary.Title, MapName))
		{
			DLCTabCW(ParentWindow).SetDLC(DLCItems[i].DLCSummary);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
