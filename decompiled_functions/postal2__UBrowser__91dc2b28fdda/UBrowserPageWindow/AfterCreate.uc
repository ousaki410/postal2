Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPageWindow.AfterCreate'
function AfterCreate()
{
	super(UWindowWindow).AfterCreate();
	// End:0x91
	if(bHelpArea)
	{
		helparea = MenuWrappedTextControl(CreateControl(Class'UBrowser.MenuWrappedTextControl', 0.0000000, 0.0000000, ControlWidth, 100.0000000));
		helparea.SetFont(9);
		helparea.SetTextColor(HelpColor);
		helparea.bActive = false;
		helparea.bShadow = false;
		helparea.bCenterVertical = true;
	}
	return;
}
