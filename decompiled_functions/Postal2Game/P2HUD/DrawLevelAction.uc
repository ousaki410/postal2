Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawLevelAction'
function DrawLevelAction()
{
	local @NULL C;

	Y = 0.5000000;
	BigMessage = "";
	// End:0x99
	if(__NFUN_154__(int(Level.LevelAction), int(0)))
	{
		// End:0x96
		if(__NFUN_130__(__NFUN_119__(Level.Pauser, none), __NFUN_177__(Level.TimeSeconds, __NFUN_174__(Level.PauseDelay, 0.2000000))))
		{
			// End:0x96
			if(__NFUN_130__(__NFUN_114__(OurPlayer.CurrentScreen, none), __NFUN_129__(AreAnyRootWindowsRunning())))
			{
				BigMessage = PausedMessage;
			}
		}		
	}
	else
	{
		// End:0xB5
		if(__NFUN_154__(int(Level.LevelAction), int(1)))
		{			
		}
		else
		{
			// End:0xD9
			if(__NFUN_154__(int(Level.LevelAction), int(4)))
			{
				BigMessage = PrecachingMessage;
			}
		}
	}
	// End:0x129
	if(__NFUN_123__(BigMessage, ""))
	{
		MyFont.DrawTextEx(C, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.5000000, CanvasHeight), BigMessage, 3, false, 2);
		return true;
	}
	return false;
	return;
}
