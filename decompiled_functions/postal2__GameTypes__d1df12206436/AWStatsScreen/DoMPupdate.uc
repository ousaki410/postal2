Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWStatsScreen.DoMPupdate'
function DoMPupdate()
{
	local @NULL useinfo;

	useinfo = GetGameSingle();
	newgs = AWGameState(gamest);
	// End:0x83
	if(__NFUN_119__(newgs, none))
	{
		// End:0x55
		if(__NFUN_155__(newgs.BryanSurvived, 0))
		{
			useinfo.MultCast = __NFUN_146__(__NFUN_146__(5, __NFUN_167__(5)), 1);
		}
		// End:0x83
		if(__NFUN_155__(newgs.KillElephantsScythe, 0))
		{
			useinfo.FinStop = __NFUN_146__(__NFUN_146__(23, __NFUN_167__(23)), 1);
		}
	}
	bMP1 = false;
	bMP2 = false;
	bMP3 = false;
	bMPupdate = false;
	return;
}
