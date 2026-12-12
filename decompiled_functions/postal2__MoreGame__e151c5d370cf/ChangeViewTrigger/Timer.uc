Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ChangeViewTrigger.Timer'
event Timer()
{
	local int i;

	CurrentView = GetNextView(CurrentView);
	// End:0x71
	if(__NFUN_119__(CurrentView, none))
	{
		i = 0;
		J0x23:

		// End:0x71 [Loop If]
		if(__NFUN_150__(i, ViewingList.Length))
		{
			ViewingList[i].ClientSetViewTarget(CurrentView);
			ViewingList[i].SetViewTarget(CurrentView);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x23;
		}
	}
	return;
}
