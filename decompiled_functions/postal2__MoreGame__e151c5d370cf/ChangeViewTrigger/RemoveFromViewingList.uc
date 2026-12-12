Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.RemoveFromViewingList'
function RemoveFromViewingList()
{
	local @NULL P;

	i = 0;
	J0x07:

	// End:0x45 [Loop If]
	if(__NFUN_150__(i, ViewingList.Length))
	{
		// End:0x3B
		if(__NFUN_114__(ViewingList[i], P))
		{
			ViewingList.Remove(i, 1);
			// [Explicit Break]
			goto J0x45;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x45:

	return;
}
