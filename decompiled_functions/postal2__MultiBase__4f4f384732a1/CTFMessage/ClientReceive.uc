Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFMessage.ClientReceive'
static simulated function ClientReceive()
{
	local @NULL P;

	super(LocalMessage).ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	// End:0x185
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(TeamInfo(OptionalObject), none), __NFUN_119__(MpPlayer(P), none)), __NFUN_119__(P.PlayerReplicationInfo, none)), __NFUN_119__(P.PlayerReplicationInfo.Team, none)))
	{
		// End:0xB5
		if(__NFUN_155__(P.PlayerReplicationInfo.Team.TeamIndex, TeamInfo(OptionalObject).TeamIndex))
		{
			YouOrThem = 1;
		}
		switch(Switch)
		{
			// End:0xF6
			case 0:
				MpPlayer(P).PlayAnnouncement(MpTeamInfo(RelatedPRI_1.Team).default.TeamScoreSound, 1, true);
				// End:0x185
				break;
			// End:0xFA
			case 1:
			// End:0xFF
			case 3:
			// End:0x129
			case 5:
				MpPlayer(P).PlayAnnouncement(default.ReturnSounds[YouOrThem], 2, true);
				// End:0x185
				break;
			// End:0x153
			case 2:
				MpPlayer(P).PlayAnnouncement(default.DroppedSounds[YouOrThem], 2, true);
				// End:0x185
				break;
			// End:0x158
			case 4:
			// End:0x182
			case 6:
				MpPlayer(P).PlayAnnouncement(default.TakenSounds[YouOrThem], 2, true);
				// End:0x185
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		return;
	}
}
