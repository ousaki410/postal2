Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetDay'
exec function SetDay()
{
	local int Day;

	// End:0x17
	if(__NFUN_129__(GetPlayer().DebugEnabled()))
	{
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_168__(__NFUN_112__("CHEAT: SetDay() day=", string(Day)), "URL="), URL));
	p2p = GetPlayer();
	TheGameState.NextDay = __NFUN_147__(Day, 1);
	TheGameState.NextDay = __NFUN_249__(TheGameState.NextDay, __NFUN_147__(Days.Length, 1));
	TheGameState.NextDay = __NFUN_250__(TheGameState.NextDay, 0);
	TheGameState.bChangeDayPostTravel = true;
	TheGameState.bChangeDayForDebug = true;
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " Current day "), string(TheGameState.CurrentDay)), " new day "), string(__NFUN_147__(Day, 1))));
	// End:0x1E2
	if(__NFUN_151__(TheGameState.CurrentDay, __NFUN_147__(Day, 1)))
	{
		__NFUN_231__(__NFUN_112__(string(self), " going back "));
		Inv = p2p.MyPawn.Inventory;
		J0x162:

		// End:0x1B5 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			oldinv = Inv.Inventory;
			p2p.MyPawn.DeleteInventory(Inv);
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x162;
		}
		p2p.MyPawn.Inventory = none;
		startday = -1;
		SetAllErrandsUnComplete();		
	}
	else
	{
		// End:0x232
		if(__NFUN_150__(TheGameState.CurrentDay, __NFUN_147__(Day, 1)))
		{
			__NFUN_231__(__NFUN_112__(string(self), " going forward "));
			startday = TheGameState.CurrentDay;
			SetTodaysErrandsComplete();			
		}
		else
		{
			__NFUN_231__(__NFUN_112__(string(self), " same day "));
			startday = TheGameState.CurrentDay;
			SetAllErrandsUnComplete();
		}
	}
	Days[TheGameState.CurrentDay].TakeInventoryFromPlayer(p2p.MyPawn);
	i = __NFUN_146__(startday, 1);
	J0x299:

	// End:0x32A [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(Day, 1)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " intermediate day "), string(i)));
		Days[i].AddInStartingInventory(p2p.MyPawn);
		Days[i].TakeInventoryFromPlayer(p2p.MyPawn);
		SetThisDaysErrandsComplete(i);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x299;
	}
	// End:0x359
	if(__NFUN_122__(URL, ""))
	{
		SendPlayerTo(p2p, ParseLevelName(Level.GetLocalURL()));		
	}
	else
	{
		SendPlayerTo(p2p, URL);
	}
	return;
}
