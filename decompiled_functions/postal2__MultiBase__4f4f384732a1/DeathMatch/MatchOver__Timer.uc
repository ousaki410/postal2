Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.MatchOver.Timer'
function Timer()
{
	local @NULL C;

	global.Timer();
	// End:0x3A
	if(__NFUN_130__(__NFUN_129__(bGameRestarted), __NFUN_177__(Level.TimeSeconds, __NFUN_174__(EndTime, float(RestartWait)))))
	{
		RestartGame();
	}
	// End:0xB5
	if(__NFUN_119__(EndGameFocus, none))
	{
		EndGameFocus.bAlwaysRelevant = true;
		C = Level.ControllerList;
		J0x6A:

		// End:0xB5 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0x9E
			if(__NFUN_119__(PlayerController(C), none))
			{
				PlayerController(C).ClientSetViewTarget(EndGameFocus);
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x6A;
		}
	}
	return;
}
