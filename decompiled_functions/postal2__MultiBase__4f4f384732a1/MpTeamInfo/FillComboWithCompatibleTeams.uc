Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.FillComboWithCompatibleTeams'
static function FillComboWithCompatibleTeams()
{
	local @NULL Any;

	// End:0x27
	if(__NFUN_123__(OtherTeam, ""))
	{
		OtherTeamClass = Class<MpTeamInfo>(DynamicLoadObject(OtherTeam, Class'Core.Class'));
	}
	Combo.Clear();
	NextTeam = Any.GetNextInt("MultiBase.MpTeamInfo", 0);
	J0x62:

	// End:0x13E [Loop If]
	if(__NFUN_123__(NextTeam, ""))
	{
		NextClass = Class<MpTeamInfo>(DynamicLoadObject(NextTeam, Class'Core.Class'));
		// End:0x104
		if(__NFUN_119__(NextClass, none))
		{
			// End:0x104
			if(__NFUN_129__(__NFUN_130__(bTeamGame, __NFUN_129__(NextClass.default.bSuitableForTeamGames))))
			{
				// End:0xFC
				if(__NFUN_132__(__NFUN_114__(OtherTeamClass, none), __NFUN_129__(AnySharedCharacters(OtherTeamClass, NextClass))))
				{
					Combo.AddItem(NextClass.default.TeamName, NextTeam);					
				}
				else
				{
					bFiltered = true;
				}
			}
		}
		__NFUN_165__(i);
		NextTeam = Any.GetNextInt("MultiBase.MpTeamInfo", i);
		// [Loop Continue]
		goto J0x62;
	}
	Combo.Sort();
	return bFiltered;
	return;
}
