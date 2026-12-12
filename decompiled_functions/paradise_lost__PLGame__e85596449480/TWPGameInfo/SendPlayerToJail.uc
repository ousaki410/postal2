Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.SendPlayerToJail'
function SendPlayerToJail()
{
	local @NULL Player;

	// End:0x63
	if(__NFUN_130__(__NFUN_122__(JailURL, ""), __NFUN_122__(Days[TheGameState.CurrentDay].JailURL, "")))
	{
		P2RootWindow(Player.Player.InteractionMaster.BaseMenu).ArrestedDemo();
		return;
	}
	// End:0x94
	if(__NFUN_150__(TheGameState.JailCellNumber, TheGameState.LastJailCellNumber))
	{
		__NFUN_165__(TheGameState.JailCellNumber);
	}
	TheGameState.bSendingPlayerToJail = true;
	__NFUN_165__(TheGameState.TimesArrested);
	TheGameState.bTakePlayerInventory = true;
	ppawn = P2Pawn(Player.Pawn);
	// End:0x12E
	if(__NFUN_130__(__NFUN_119__(ppawn, none), __NFUN_176__(float(ppawn.Health), ppawn.HealthMax)))
	{
		ppawn.Health = int(ppawn.HealthMax);
	}
	TheGameState.ResetCopRadioTime();
	// End:0x1A7
	if(__NFUN_123__(Days[TheGameState.CurrentDay].JailURL, ""))
	{
		SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(Days[TheGameState.CurrentDay].JailURL, string(TheGameState.JailCellNumber)), "?peer"));		
	}
	else
	{
		// End:0x1E0
		if(IsSecondWeek())
		{
			SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(string(PLJailURL), string(TheGameState.JailCellNumber)), "?peer"));			
		}
		else
		{
			SendPlayerTo(Player, __NFUN_112__(__NFUN_112__(JailURL, string(TheGameState.JailCellNumber)), "?peer"));
		}
	}
	return;
}
