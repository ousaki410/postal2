Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.NotifyKilled'
function NotifyKilled()
{
	local @NULL Killer;

	// End:0x0D
	if(__NFUN_114__(Killed, none))
	{
		return;
	}
	// End:0xE9
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Team, none), __NFUN_119__(Killed.PlayerReplicationInfo, none)), __NFUN_114__(Killed.PlayerReplicationInfo.Team, Team)))
	{
		// End:0xE7
		if(IsOnSquad(Killed))
		{
			B = SquadMembers;
			J0x6A:

			// End:0xE7 [Loop If]
			if(__NFUN_119__(B, none))
			{
				// End:0xD0
				if(__NFUN_130__(__NFUN_119__(B, Killed), B.__NFUN_514__(KilledPawn)))
				{
					B.SendMessage(none, 'Other', B.GetMessageIndex('MANDOWN'), 10.0000000, 'Team');
					// [Explicit Break]
					goto J0xE7;
				}
				B = B.NextSquadMember;
				// [Loop Continue]
				goto J0x6A;
			}
		}
		J0xE7:

		return;
	}
	RemoveEnemy(KilledPawn);
	B = Bot(Killer);
	// End:0x184
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(B, none), __NFUN_114__(B.Squad, self)), __NFUN_114__(B.Enemy, none)), __NFUN_119__(B.Pawn, none)), AllowTaunt(B)))
	{
		B.Target = KilledPawn;
		B.Celebrate();
	}
	return;
}
