Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameModsPage.Created'
function Created()
{
	super(UBrowserPageWindow).Created();
	DynamicLoadObject("Shell.WorkshopStartGameCW", Class'Core.Class');
	KeepCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', 10.0000000, ControlOffset, 270.0000000, ControlHeight));
	KeepCheck.SetText(KeepText);
	KeepCheck.SetHelpText(KeepHelp);
	KeepCheck.SetFont(9);
	KeepCheck.bChecked = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Shell.WorkshopStartGameCW bKeepMutators")));
	KeepCheck.Align = 4;
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 1.5000000));
	ListTitleY = ControlOffset;
	__NFUN_184__(ControlOffset, float(18));
	FrameExclude = UMenuMutatorFrameCW(CreateWindow(Class'UTBrowser.UMenuMutatorFrameCW', 0.0000000, 0.0000000, 100.0000000, ListHeight));
	FrameInclude = UMenuMutatorFrameCW(CreateWindow(Class'UTBrowser.UMenuMutatorFrameCW', 0.0000000, 0.0000000, 100.0000000, ListHeight));
	Exclude = UMenuMutatorExclude(CreateWindow(Class'UTBrowser.UMenuMutatorExclude', 0.0000000, 0.0000000, 100.0000000, ListHeight, self));
	FrameExclude.frame.SetFrame(Exclude);
	Include = UMenuMutatorInclude(CreateWindow(Class'UTBrowser.UMenuMutatorInclude', 0.0000000, 0.0000000, 100.0000000, ListHeight, self));
	FrameInclude.frame.SetFrame(Include);
	Exclude.Register(self);
	Include.Register(self);
	Exclude.SetHelpText(ExcludeHelp);
	Include.SetHelpText(IncludeHelp);
	Include.DoubleClickList = Exclude;
	Exclude.DoubleClickList = Include;
	DescWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	DescWindow.bAutoScrollbar = true;
	DescWindow.bScrollOnResize = false;
	DescWindow.bTopCentric = true;
	LoadMutators();
	return;
}
