Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTMenuBotmatchCW.CreatePages'
function CreatePages()
{
	local Class PageClass;

	Pages = UMenuPageControl(CreateWindow(Class'UTBrowser.UMenuPageControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
	Pages.SetMultiLine(true);
	StartTab = Pages.AddPage(StartMatchTab, Class'UTBrowser.UTMenuStartMatchSC');
	// End:0x66
	if(__NFUN_114__(GameClass, none))
	{
		return;
	}
	// End:0xC3
	if(__NFUN_123__(GameClass.default.RulesMenuType, ""))
	{
		PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.RulesMenuType, Class'Core.Class'));
		// End:0xC3
		if(__NFUN_119__(PageClass, none))
		{
			Pages.AddPage(RulesTab, PageClass);
		}
	}
	// End:0x120
	if(__NFUN_123__(GameClass.default.SettingsMenuType, ""))
	{
		PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.SettingsMenuType, Class'Core.Class'));
		// End:0x120
		if(__NFUN_119__(PageClass, none))
		{
			Pages.AddPage(SettingsTab, PageClass);
		}
	}
	Pages.AddPage(MutatorTab, Class'UTBrowser.UMenuMutatorCW');
	// End:0x165
	if(__NFUN_119__(Class<TeamGame>(GameClass), none))
	{
		Pages.AddPage(TeamTab, Class'UTBrowser.UMenuTeamsCW');		
	}
	else
	{
		Pages.AddPage(RosterTab, Class'UTBrowser.UMenuRosterCW');
	}
	Pages.AddPage(BotConfigTab, Class'UTBrowser.UTBotConfigSClient');
	return;
}
