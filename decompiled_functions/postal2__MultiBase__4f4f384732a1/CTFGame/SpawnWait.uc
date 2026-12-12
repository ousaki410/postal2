Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFGame.SpawnWait'
function SpawnWait()
{
	local @NULL B;

	// End:0x21
	if(B.PlayerReplicationInfo.bOutOfLives)
	{
		return 999.0000000;
	}
	// End:0x99
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		// End:0x7B
		if(__NFUN_130__(__NFUN_129__(CTFSquadAI(Bot(B).Squad).FriendlyFlag.bHome), __NFUN_152__(NumBots, 16)))
		{
			return __NFUN_195__();
		}
		return __NFUN_171__(__NFUN_171__(0.5000000, __NFUN_245__(2.0000000, float(__NFUN_147__(NumBots, 4)))), __NFUN_195__());
	}
	return __NFUN_195__();
	return;
}
