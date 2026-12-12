Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFMessage.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x1C9
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(TeamInfo(OptionalObject), none), __NFUN_119__(MpPlayer(P), none)), __NFUN_119__(P.PlayerReplicationInfo, none)), __NFUN_119__(P.PlayerReplicationInfo.Team, none)))
	{
		// End:0x96
		if(__NFUN_155__(P.PlayerReplicationInfo.Team.TeamIndex, TeamInfo(OptionalObject).TeamIndex))
		{
			YouOrThem = 1;
		}
		switch(Switch)
		{
			// End:0xCE
			case 0:
				// End:0xAF
				if(__NFUN_114__(RelatedPRI_1, none))
				{
					return "";
				}
				return __NFUN_168__(RelatedPRI_1.PlayerName, default.CapturedString[YouOrThem]);
				// End:0x1C9
				break;
			// End:0x108
			case 1:
				// End:0xE9
				if(__NFUN_114__(RelatedPRI_1, none))
				{
					return default.ReturnedString[YouOrThem];
				}
				return __NFUN_168__(RelatedPRI_1.PlayerName, default.ReturnedByString[YouOrThem]);
				// End:0x1C9
				break;
			// End:0x13A
			case 2:
				// End:0x11B
				if(__NFUN_114__(RelatedPRI_1, none))
				{
					return "";
				}
				return __NFUN_168__(RelatedPRI_1.PlayerName, default.DroppedString[YouOrThem]);
				// End:0x1C9
				break;
			// End:0x14E
			case 3:
				return default.ReturnedString[YouOrThem];
				// End:0x1C9
				break;
			// End:0x180
			case 4:
				// End:0x161
				if(__NFUN_114__(RelatedPRI_1, none))
				{
					return "";
				}
				return __NFUN_168__(RelatedPRI_1.PlayerName, default.TakenString[YouOrThem]);
				// End:0x1C9
				break;
			// End:0x194
			case 5:
				return default.ReturnedString[YouOrThem];
				// End:0x1C9
				break;
			// End:0x1C6
			case 6:
				// End:0x1A7
				if(__NFUN_114__(RelatedPRI_1, none))
				{
					return "";
				}
				return __NFUN_168__(RelatedPRI_1.PlayerName, default.TakenString[YouOrThem]);
				// End:0x1C9
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		return "";
		return;
	}
}
