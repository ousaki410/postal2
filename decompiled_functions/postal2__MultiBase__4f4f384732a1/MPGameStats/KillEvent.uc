Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameStats.KillEvent'
function KillEvent()
{
	local string Killtype;

	// End:0x49
	if(__NFUN_132__(__NFUN_132__(Victim.bBot, Victim.bOnlySpectator), __NFUN_130__(__NFUN_119__(Killer, none), Killer.bBot)))
	{
		return;
	}
	// End:0x272
	if(__NFUN_123__(MpPlayer(Killer.Owner).StatsPassword, ""))
	{
		Out = __NFUN_112__(__NFUN_112__(__NFUN_112__("", Header()), Killtype), __NFUN_236__(9));
		// End:0xF6
		if(__NFUN_119__(Killer, none))
		{
			Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Out, Killer.PlayerName), MpPlayer(Killer.Owner).StatsPassword), __NFUN_236__(9));
			Out = __NFUN_112__(__NFUN_112__(Out, GetItemName(string(Damage))), __NFUN_236__(9));			
		}
		else
		{
			Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(Out, "-1"), __NFUN_236__(9)), GetItemName(string(Damage))), __NFUN_236__(9));
		}
		// End:0x1AE
		if(__NFUN_123__(MpPlayer(Victim.Owner).StatsPassword, ""))
		{
			Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(Out, Victim.PlayerName), MpPlayer(Victim.Owner).StatsPassword), __NFUN_236__(9)), GetItemName(string(Controller(Victim.Owner).GetLastWeapon())));			
		}
		else
		{
			Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Out, "0"), __NFUN_236__(9)), GetItemName(string(Controller(Victim.Owner).GetLastWeapon())));
		}
		// End:0x267
		if(__NFUN_130__(__NFUN_119__(PlayerController(Victim.Owner), none), PlayerController(Victim.Owner).bIsTyping))
		{
			// End:0x267
			if(__NFUN_119__(PlayerController(Killer.Owner), PlayerController(Victim.Owner)))
			{
				SpecialEvent(Killer, "type_kill");
			}
		}
		Logf(Out);
	}
	return;
}
