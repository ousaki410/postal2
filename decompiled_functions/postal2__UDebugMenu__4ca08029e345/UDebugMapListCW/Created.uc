Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapListCW.Created'
function Created()
{
	local int Index;

	WinWidth = float(__NFUN_249__(400, int(__NFUN_175__(Root.WinWidth, float(50)))));
	WinHeight = float(__NFUN_249__(210, int(__NFUN_175__(Root.WinHeight, float(50)))));
	super(UWindowWindow).Created();
	MapList = UDebugMapListBox(CreateWindow(Class'UDebugMenu.UDebugMapListBox', 0.0000000, 0.0000000, 100.0000000, 100.0000000, self));
	LoadMapList();
	CloseButton = UWindowSmallCloseButton(CreateWindow(Class'UWindow.UWindowSmallCloseButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	OKButton = UDebugSmallLoadMapButton(CreateWindow(Class'UDebugMenu.UDebugSmallLoadMapButton', __NFUN_175__(WinWidth, float(120)), __NFUN_175__(WinHeight, float(24)), 58.0000000, 16.0000000));
	GameCombo = UWindowComboControl(CreateWindow(Class'UWindow.UWindowComboControl', 5.0000000, __NFUN_175__(WinHeight, float(24)), __NFUN_175__(WinWidth, float(130)), 16.0000000));
	GameCombo.SetButtons(true);
	GameCombo.SetText("Game Type:");
	GameCombo.SetFont(0);
	GameCombo.SetEditable(false);
	GameCombo.AddItem("People.GameSinglePlayer");
	GameCombo.AddItem("Engine.GameInfo");
	NetworkCombo = UWindowComboControl(CreateWindow(Class'UWindow.UWindowComboControl', 5.0000000, __NFUN_175__(WinHeight, float(20)), __NFUN_175__(WinWidth, float(130)), 16.0000000));
	NetworkCombo.SetButtons(true);
	NetworkCombo.SetText("Network Game:");
	NetworkCombo.SetFont(0);
	NetworkCombo.SetEditable(false);
	NetworkCombo.AddItem("Single Player");
	NetworkCombo.AddItem("Listen Server");
	NetworkCombo.SetSelectedIndex(0);
	return;
}
