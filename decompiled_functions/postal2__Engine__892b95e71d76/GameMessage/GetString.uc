Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameMessage.GetString'
static function GetString()
{
	local @NULL P;

	switch(Switch)
	{
		// End:0x14
		case 0:
			return default.OvertimeMessage;
			// End:0x138
			break;
		// End:0x3F
		case 1:
			// End:0x26
			if(__NFUN_114__(RelatedPRI_1, none))
			{
				return "";
			}
			return __NFUN_112__(RelatedPRI_1.PlayerName, default.EnteredMessage);
			// End:0x138
			break;
		// End:0x7B
		case 2:
			// End:0x52
			if(__NFUN_114__(RelatedPRI_1, none))
			{
				return "";
			}
			return __NFUN_168__(__NFUN_168__(RelatedPRI_1.OldName, default.GlobalNameChange), RelatedPRI_1.PlayerName);
			// End:0x138
			break;
		// End:0xD1
		case 3:
			// End:0x8E
			if(__NFUN_114__(RelatedPRI_1, none))
			{
				return "";
			}
			// End:0x9C
			if(__NFUN_114__(OptionalObject, none))
			{
				return "";
			}
			return __NFUN_112__(__NFUN_168__(__NFUN_168__(RelatedPRI_1.PlayerName, default.NewTeamMessage), TeamInfo(OptionalObject).TeamName), default.NewTeamMessageTrailer);
			// End:0x138
			break;
		// End:0xFD
		case 4:
			// End:0xE4
			if(__NFUN_114__(RelatedPRI_1, none))
			{
				return "";
			}
			return __NFUN_112__(RelatedPRI_1.PlayerName, default.LeftMessage);
			// End:0x138
			break;
		// End:0x10B
		case 5:
			return default.SwitchLevelMessage;
			// End:0x138
			break;
		// End:0x119
		case 6:
			return default.FailedTeamMessage;
			// End:0x138
			break;
		// End:0x127
		case 7:
			return default.MaxedOutMessage;
			// End:0x138
			break;
		// End:0x135
		case 8:
			return default.NoNameChange;
			// End:0x138
			break;
		// End:0xFFFF
		default:
			break;
	}
	return "";
	return;
}
