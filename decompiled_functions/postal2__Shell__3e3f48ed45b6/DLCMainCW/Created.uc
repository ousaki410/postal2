Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCMainCW.Created'
function Created()
{
	CreatePages();
	CloseButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton.SetText(BackText);
	BuyButton = UWindowButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(160)), __NFUN_175__(WinHeight, float(72)), 96.0000000, 64.0000000));
	BuyButton.WinHeight = 64.0000000;
	BuyButton.SetText(StartText);
	BuyButton.bAlwaysOnTop = true;
	MoneyWasted = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 10.0000000, __NFUN_175__(WinHeight, float(72)), 600.0000000, 64.0000000));
	UpdateMoneyWasted(0.0000000);
	MoneyWasted.SetFont(3);
	super(UWindowWindow).Created();
	CloseButton.SetFont(9);
	BuyButton.SetFont(3);
	return;
}
