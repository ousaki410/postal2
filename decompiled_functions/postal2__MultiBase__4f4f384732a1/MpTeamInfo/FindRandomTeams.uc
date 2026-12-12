Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.FindRandomTeams'
static function FindRandomTeams()
{
	local @NULL Any;

	Any.GetNextIntDesc("MultiBase.MpTeamInfo", 0, NextTeam, NextDesc);
	J0x30:

	// End:0x122 [Loop If]
	if(__NFUN_123__(NextTeam, ""))
	{
		NextClass = Class<MpTeamInfo>(DynamicLoadObject(NextTeam, Class'Core.Class'));
		// End:0xE4
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(NextClass, none), NextClass.default.bSuitableForTeamGames), NextClass.default.bHighlyHomogeneous))
		{
			j = Teams.Length;
			Teams.Insert(j, 1);
			Teams[j].ClassName = NextTeam;
			Teams[j].Class = NextClass;
			Teams[j].Grudges = NextDesc;
		}
		__NFUN_165__(i);
		Any.GetNextIntDesc("MultiBase.MpTeamInfo", i, NextTeam, NextDesc);
		// [Loop Continue]
		goto J0x30;
	}
	// End:0x218
	if(__NFUN_153__(Teams.Length, 2))
	{
		J0x12F:

		// End:0x215 [Loop If]
		if(__NFUN_150__(Count, 500))
		{
			i = __NFUN_167__(Teams.Length);
			j = __NFUN_167__(Teams.Length);
			// End:0x1DD
			if(bWantGrudgeMatch)
			{
				// End:0x1DA
				if(TestGrudgeMatchDesc(Teams[i].ClassName, Teams[i].Grudges, Teams[j].ClassName, Teams[j].Grudges))
				{
					// End:0x1DA
					if(__NFUN_129__(AnySharedCharacters(Teams[i].Class, Teams[j].Class)))
					{
						// [Explicit Break]
						goto J0x215;
					}
				}
				// [Explicit Continue]
				goto J0x20B;
			}
			// End:0x20B
			if(__NFUN_129__(AnySharedCharacters(Teams[i].Class, Teams[j].Class)))
			{
				// [Explicit Break]
				goto J0x215;
			}
			J0x20B:

			__NFUN_165__(Count);
			// [Loop Continue]
			goto J0x12F;
		}
		J0x215:
		
	}
	else
	{
		__NFUN_232__("Not enough teams available to choose two different ones!");
		i = 0;
		j = 0;
	}
	Team1ClassName = Teams[i].ClassName;
	Team2ClassName = Teams[j].ClassName;
	return;
}
