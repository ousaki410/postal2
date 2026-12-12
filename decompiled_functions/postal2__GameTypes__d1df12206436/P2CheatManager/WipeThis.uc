Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.WipeThis'
exec function WipeThis()
{
	local name Achievement;

	// End:0x8D
	if(FPSPlayer(Outer).DebugEnabled())
	{
		// End:0x8D
		if(__NFUN_155__(int(Outer.Level.NetMode), int(NM_DedicatedServer)))
		{
			Outer.ClientMessage(__NFUN_168__("Wiping achievement", string(Achievement)));
			Outer.GetEntryLevel().GetAchievementManager().ResetAll(Achievement);
		}
	}
	return;
}
