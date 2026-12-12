Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartGameCW.Created'
function Created()
{
	NoAchievementsWindow = UWindowLabelControl(CreateWindow(Class'UWindow.UWindowLabelControl', 10.0000000, __NFUN_175__(WinHeight, float(45)), 450.0000000, 64.0000000));
	// End:0x5A
	if(GetLevel().IsSteamBuild())
	{
		NoAchievementsWindow.SetText(NoAchievementsText);		
	}
	else
	{
		NoAchievementsWindow.SetText(NoAchievementsText2);
	}
	NoAchievementsWindow.SetFont(9);
	// End:0x92
	if(__NFUN_129__(bKeepMutators))
	{
		MutatorList = "";
	}
	CreatePages();
	CloseButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton.SetText(BackText);
	ResetButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(106)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	ResetButton.SetText(ResetText);
	StartButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(156)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	StartButton.SetText(StartText);
	super(UWindowWindow).Created();
	CloseButton.SetFont(9);
	StartButton.SetFont(9);
	ResetButton.SetFont(9);
	return;
}
