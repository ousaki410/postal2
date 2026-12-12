Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.DrawLevelAction'
function DrawLevelAction()
{
	local @NULL C;

	// End:0x6F
	if(__NFUN_154__(int(Level.LevelAction), int(0)))
	{
		// End:0x65
		if(__NFUN_130__(__NFUN_119__(Level.Pauser, none), __NFUN_177__(Level.TimeSeconds, __NFUN_174__(Level.PauseDelay, 0.2000000))))
		{
			BigMessage = PausedMessage;			
		}
		else
		{
			BigMessage = "";
			return false;
		}
	}
	// End:0xA9
	if(__NFUN_123__(BigMessage, ""))
	{
		C.Style = 1;
		UseLargeFont(C);
		PrintActionMessage(C, BigMessage);
		return true;
	}
	return false;
	return;
}
