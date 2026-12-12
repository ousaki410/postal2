Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuTeamsCW.UpdateTeams'
function UpdateTeams()
{
	local Class TeamClass;

	// End:0x3A
	if(__NFUN_114__(TeamRadioGroup.GetSelectedButton(), RandomTeamsRadio))
	{
		Class<TeamGame>(BotmatchParent.GameClass).default.TeamSelectionMode = 0;		
	}
	else
	{
		// End:0xCC
		if(__NFUN_114__(TeamRadioGroup.GetSelectedButton(), PickTeamsRadio))
		{
			Class<TeamGame>(BotmatchParent.GameClass).default.TeamSelectionMode = 1;
			Class<TeamGame>(BotmatchParent.GameClass).default.PickedRedTeam = T1Combo.GetValue2();
			Class<TeamGame>(BotmatchParent.GameClass).default.PickedBlueTeam = T2Combo.GetValue2();			
		}
		else
		{
			Class<TeamGame>(BotmatchParent.GameClass).default.TeamSelectionMode = 2;
		}
	}
	T1Description.Clear();
	T2Description.Clear();
	TeamClass = Class<MpTeamInfo>(DynamicLoadObject(T1Combo.GetValue2(), Class'Core.Class'));
	// End:0x1B2
	if(__NFUN_119__(TeamClass, none))
	{
		// End:0x16D
		if(__NFUN_119__(TeamClass.default.TeamTextureNoMips, none))
		{
			T1Banner.SetBanner(TeamClass.default.TeamTextureNoMips);			
		}
		else
		{
			T1Banner.SetBanner(none);
		}
		// End:0x1AF
		if(__NFUN_123__(TeamClass.default.TeamDescription, ""))
		{
			T1Description.AddText(TeamClass.default.TeamDescription);
		}		
	}
	else
	{
		T1Banner.SetBanner(none);
	}
	TeamClass = Class<MpTeamInfo>(DynamicLoadObject(T2Combo.GetValue2(), Class'Core.Class'));
	// End:0x26B
	if(__NFUN_119__(TeamClass, none))
	{
		// End:0x226
		if(__NFUN_119__(TeamClass.default.TeamTextureNoMips, none))
		{
			T2Banner.SetBanner(TeamClass.default.TeamTextureNoMips);			
		}
		else
		{
			T2Banner.SetBanner(none);
		}
		// End:0x268
		if(__NFUN_123__(TeamClass.default.TeamDescription, ""))
		{
			T2Description.AddText(TeamClass.default.TeamDescription);
		}		
	}
	else
	{
		T2Banner.SetBanner(none);
	}
	return;
}
