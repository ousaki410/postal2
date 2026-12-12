Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboControl.Created'
function Created()
{
	super.Created();
	EditBoxHeight = __NFUN_175__(WinHeight, EditBoxHeightReduction);
	EditBoxWidth = __NFUN_172__(WinWidth, float(2));
	EditBox = UWindowEditBox(CreateWindow(Class'UWindow.UWindowEditBox', 0.0000000, 0.0000000, EditBoxWidth, EditBoxHeight));
	EditBox.NotifyOwner = self;
	EditBox.bTransient = true;
	Button = UWindowComboButton(CreateWindow(Class'UWindow.UWindowComboButton', 0.0000000, 0.0000000, ButtonWidth, EditBoxHeight));
	Button.Owner = self;
	List = UWindowComboList(Root.CreateWindow(ListClass, 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	List.LookAndFeel = LookAndFeel;
	List.Owner = self;
	List.Setup();
	List.HideWindow();
	bListVisible = false;
	SetEditTextColor(LookAndFeel.EditBoxTextColor);
	return;
}
