Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuBotmatchClientWindow.GameChanged'
function GameChanged()
{
	local @NULL RulesPage;

	// End:0x90
	if(__NFUN_123__(GameClass.default.RulesMenuType, ""))
	{
		PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.RulesMenuType, Class'Core.Class'));
		RulesPage = Pages.GetPage(RulesTab);
		// End:0x7C
		if(__NFUN_119__(PageClass, none))
		{
			Pages.InsertPage(RulesPage, RulesTab, PageClass);
		}
		Pages.DeletePage(RulesPage);
	}
	// End:0x120
	if(__NFUN_123__(GameClass.default.SettingsMenuType, ""))
	{
		PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.SettingsMenuType, Class'Core.Class'));
		SettingsPage = Pages.GetPage(SettingsTab);
		// End:0x10C
		if(__NFUN_119__(PageClass, none))
		{
			Pages.InsertPage(SettingsPage, SettingsTab, PageClass);
		}
		Pages.DeletePage(SettingsPage);
	}
	TeamPage = Pages.GetPage(TeamTab);
	// End:0x15F
	if(__NFUN_114__(TeamPage, none))
	{
		TeamPage = Pages.GetPage(RosterTab);
	}
	// End:0x190
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		Pages.InsertPage(TeamPage, TeamTab, Class'UTBrowser.UMenuTeamsCW');		
	}
	else
	{
		Pages.InsertPage(TeamPage, RosterTab, Class'UTBrowser.UMenuRosterCW');
	}
	// End:0x1CD
	if(__NFUN_119__(TeamPage, none))
	{
		Pages.DeletePage(TeamPage);
	}
	BotConfigPage = Pages.GetPage(BotConfigTab);
	Pages.InsertPage(BotConfigPage, BotConfigTab, Class'UTBrowser.UTBotConfigSClient');
	Pages.DeletePage(BotConfigPage);
	return;
}
