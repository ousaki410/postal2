Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.AutoFillChanged'
function AutoFillChanged()
{
	Class<DeathMatch>(BotmatchParent.GameClass).default.bAutoFillBots = AutoFillCheck.bChecked;
	// End:0x97
	if(AutoFillCheck.bChecked)
	{
		MinPlayersEdit.ShowWindow();
		SkillCombo.ShowWindow();
		AutoSkillCheck.ShowWindow();
		// End:0x94
		if(__NFUN_119__(Class<TeamGame>(BotmatchParent.GameClass), none))
		{
			BalanceCheck.ShowWindow();
		}		
	}
	else
	{
		MinPlayersEdit.HideWindow();
		SkillCombo.HideWindow();
		AutoSkillCheck.HideWindow();
		// End:0xEC
		if(__NFUN_119__(Class<TeamGame>(BotmatchParent.GameClass), none))
		{
			BalanceCheck.HideWindow();
		}
	}
	return;
}
