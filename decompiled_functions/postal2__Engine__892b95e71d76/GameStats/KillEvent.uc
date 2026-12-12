Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.KillEvent'
function KillEvent()
{
	local string Killtype;

	// End:0x49
	if(__NFUN_132__(__NFUN_132__(Victim.bBot, Victim.bOnlySpectator), __NFUN_130__(__NFUN_119__(Killer, none), Killer.bBot)))
	{
		return;
	}
	Out = __NFUN_112__(__NFUN_112__(__NFUN_112__("", Header()), Killtype), __NFUN_236__(9));
	// End:0xB5
	if(__NFUN_119__(Killer, none))
	{
		Out = __NFUN_112__(__NFUN_112__(Out, Killer.PlayerName), __NFUN_236__(9));
		Out = __NFUN_112__(__NFUN_112__(Out, GetItemName(string(Damage))), __NFUN_236__(9));		
	}
	else
	{
		Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(Out, "-1"), __NFUN_236__(9)), GetItemName(string(Damage))), __NFUN_236__(9));
	}
	Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Out, Victim.PlayerName), __NFUN_236__(9)), GetItemName(string(Controller(Victim.Owner).GetLastWeapon())));
	// End:0x1A5
	if(__NFUN_130__(__NFUN_119__(PlayerController(Victim.Owner), none), PlayerController(Victim.Owner).bIsTyping))
	{
		// End:0x1A5
		if(__NFUN_119__(PlayerController(Killer.Owner), PlayerController(Victim.Owner)))
		{
			SpecialEvent(Killer, "type_kill");
		}
	}
	Logf(Out);
	return;
}
