Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpHUDBase.EndMatchIntro'
simulated function EndMatchIntro()
{
	// End:0x60
	if(__NFUN_119__(MyMatchIntro, none))
	{
		MyMatchIntro.End();
		MyMatchIntro = none;
		// End:0x60
		if(__NFUN_130__(__NFUN_119__(MpPlayer(PlayerOwner), none), __NFUN_129__(MpPlayer(PlayerOwner).bPendingDelete)))
		{
			MpPlayer(PlayerOwner).ServerIntroFinished();
		}
	}
	return;
}
