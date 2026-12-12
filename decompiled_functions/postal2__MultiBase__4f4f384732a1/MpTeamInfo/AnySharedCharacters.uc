Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.AnySharedCharacters'
static function AnySharedCharacters()
{
	local Class Team1;

	i = 0;
	J0x07:

	// End:0x83 [Loop If]
	if(__NFUN_150__(i, 32))
	{
		// End:0x79
		if(__NFUN_119__(Team1.default.AllowedTeamMembers[i], none))
		{
			j = 0;
			J0x34:

			// End:0x79 [Loop If]
			if(__NFUN_150__(j, 32))
			{
				// End:0x6F
				if(__NFUN_114__(Team1.default.AllowedTeamMembers[i], Team2.default.AllowedTeamMembers[j]))
				{
					return true;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x34;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	i = 0;
	J0x8A:

	// End:0x171 [Loop If]
	if(__NFUN_150__(i, Team1.default.Roster.Length))
	{
		// End:0x167
		if(__NFUN_130__(__NFUN_119__(Team1.default.Roster[i], none), __NFUN_119__(Team1.default.Roster[i].PawnClass, none)))
		{
			j = 0;
			J0xE9:

			// End:0x167 [Loop If]
			if(__NFUN_150__(j, Team2.default.Roster.Length))
			{
				// End:0x15D
				if(__NFUN_119__(Team2.default.Roster[j], none))
				{
					// End:0x15D
					if(__NFUN_114__(Team1.default.Roster[i].PawnClass, Team2.default.Roster[j].PawnClass))
					{
						return true;
					}
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0xE9;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x8A;
	}
	return false;
	return;
}
