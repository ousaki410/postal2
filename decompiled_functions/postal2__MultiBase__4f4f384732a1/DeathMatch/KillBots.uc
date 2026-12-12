Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.KillBots'
exec function KillBots()
{
	local int Num;

	// End:0x16
	if(__NFUN_154__(Num, 0))
	{
		Num = NumBots;
	}
	C = Level.ControllerList;
	// End:0x4A
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		MinPlayers = 0;
	}
	bKillBots = true;
	J0x52:

	// End:0xA1 [Loop If]
	if(__NFUN_130__(__NFUN_119__(C, none), __NFUN_151__(Num, 0)))
	{
		nextC = C.nextController;
		// End:0x93
		if(KillBot(C))
		{
			__NFUN_164__(Num);
		}
		C = nextC;
		// [Loop Continue]
		goto J0x52;
	}
	bKillBots = false;
	return;
}
