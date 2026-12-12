Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.Killed'
function Killed()
{
	local @NULL Killer;

	// End:0x170
	if(__NFUN_130__(__NFUN_119__(Killed, none), Killed.bIsPlayer))
	{
		__NFUN_184__(Killed.PlayerReplicationInfo.Deaths, float(1));
		BroadcastDeathMessage(Killer, Killed, DamageType);
		// End:0xC4
		if(__NFUN_132__(__NFUN_114__(Killer, Killed), __NFUN_114__(Killer, none)))
		{
			// End:0x97
			if(__NFUN_114__(Killer, none))
			{
				KillEvent("K", none, Killed.PlayerReplicationInfo, DamageType);				
			}
			else
			{
				KillEvent("K", Killer.PlayerReplicationInfo, Killed.PlayerReplicationInfo, DamageType);
			}			
		}
		else
		{
			// End:0x146
			if(__NFUN_130__(__NFUN_130__(bTeamGame, __NFUN_119__(Killer.PlayerReplicationInfo, none)), __NFUN_114__(Killer.PlayerReplicationInfo.Team, Killed.PlayerReplicationInfo.Team)))
			{
				KillEvent("TK", Killer.PlayerReplicationInfo, Killed.PlayerReplicationInfo, DamageType);				
			}
			else
			{
				KillEvent("K", Killer.PlayerReplicationInfo, Killed.PlayerReplicationInfo, DamageType);
			}
		}
	}
	// End:0x18B
	if(__NFUN_119__(Killed, none))
	{
		ScoreKill(Killer, Killed);
	}
	DiscardInventory(KilledPawn);
	NotifyKilled(Killer, Killed, KilledPawn);
	return;
}
