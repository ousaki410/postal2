Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.SetScoreBoardClass'
simulated function SetScoreBoardClass()
{
	local Class ScoreboardClass;

	// End:0x17
	if(__NFUN_119__(ScoreBoard, none))
	{
		ScoreBoard.__NFUN_279__();
	}
	// End:0x2C
	if(__NFUN_114__(ScoreboardClass, none))
	{
		ScoreBoard = none;		
	}
	else
	{
		ScoreBoard = __NFUN_278__(ScoreboardClass, Owner);
		// End:0x98
		if(__NFUN_114__(ScoreBoard, none))
		{
			__NFUN_232__(__NFUN_112__("Hud::SetScoreBoardClass(): Could not spawn a scoreboard of class ", string(ScoreboardClass)));
		}
	}
	return;
}
