Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuBotmatchClientWindow.CreatePages'
function CreatePages()
{
	local Class PageClass;

	Pages = UMenuPageControl(CreateWindow(Class'UTBrowser.UMenuPageControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
	Pages.SetMultiLine(true);
	Pages.AddPage(StartMatchTab, Class'UTBrowser.UMenuStartMatchScrollClient');
	PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.RulesMenuType, Class'Core.Class'));
	// End:0x9B
	if(__NFUN_119__(PageClass, none))
	{
		Pages.AddPage(RulesTab, PageClass);
	}
	PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.SettingsMenuType, Class'Core.Class'));
	// End:0xE3
	if(__NFUN_119__(PageClass, none))
	{
		Pages.AddPage(SettingsTab, PageClass);
	}
	PageClass = Class<UWindowPageWindow>(DynamicLoadObject(GameClass.default.BotMenuType, Class'Core.Class'));
	// End:0x12B
	if(__NFUN_119__(PageClass, none))
	{
		Pages.AddPage(BotConfigTab, PageClass);
	}
	return;
}
