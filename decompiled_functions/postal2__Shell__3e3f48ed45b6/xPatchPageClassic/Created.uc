Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.Created'
function Created()
{
	bInitialized = false;
	super.Created();
	GameRadioGroup = UWindowRadioGroup(CreateControl(Class'UWindow.UWindowRadioGroup', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	ClassicGameRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	ClassicGameRadio.SetText(ClassicGameText);
	ClassicGameRadio.SetHelpText(ClassicGameHelp);
	ClassicGameRadio.SetFont(ControlFont);
	ClassicGameRadio.SetGroup(GameRadioGroup);
	RegularGameRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	RegularGameRadio.SetText(RegularGameText);
	RegularGameRadio.SetHelpText(RegularGameHelp);
	RegularGameRadio.SetFont(ControlFont);
	RegularGameRadio.SetGroup(GameRadioGroup);
	// End:0x15A
	if(__NFUN_154__(int(LastRadio), 0))
	{
		GameRadioGroup.SetSelectedButton(ClassicGameRadio);
		RGStr = "RG";		
	}
	else
	{
		GameRadioGroup.SetSelectedButton(RegularGameRadio);
		RGStr = "";
	}
	ClassicLoadCheckbox = AddCheckbox(ClassicLoadText, ClassicLoadHelp, ControlFont);
	ClassicAnimsCheckbox = AddCheckbox(ClassicAnimsText, ClassicAnimsHelp, ControlFont);
	ClassicIconsCheckbox = AddCheckbox(ClassicIconsText, ClassicIconsHelp, ControlFont);
	ClassicZombiesCheckbox = AddCheckbox(ClassicZombiesText, ClassicZombiesHelp, ControlFont);
	MeleeBloodCheckbox = AddCheckbox(MeleeBloodText, MeleeBloodHelp, ControlFont);
	ClassicCarsCheckbox = AddCheckbox(ClassicCarsText, ClassicCarsHelp, ControlFont);
	ClassicDudeCheckbox = AddCheckbox(ClassicDudeText, ClassicDudeHelp, ControlFont);
	ClassicHandsCheckbox = AddCheckbox(ClassicHandsText, ClassicHandsHelp, ControlFont);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.5000000));
	NoAWWeaponsCheckbox = AddCheckbox(NoAWWeaponsText, NoAWWeaponsHelp, ControlFont);
	AllowExceptionsCheckbox = AddCheckbox(AllowExceptionsText, AllowExceptionsHelp, ControlFont);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.5000000));
	ListTitleY = ControlOffset;
	__NFUN_184__(ControlOffset, float(18));
	FrameExclude = UMenuMutatorFrameCW(CreateWindow(Class'UTBrowser.UMenuMutatorFrameCW', 0.0000000, 0.0000000, 100.0000000, ListHeight));
	FrameInclude = UMenuMutatorFrameCW(CreateWindow(Class'UTBrowser.UMenuMutatorFrameCW', 0.0000000, 0.0000000, 100.0000000, ListHeight));
	Exclude = xWeaponExclude(CreateWindow(Class'Shell.xWeaponExclude', 0.0000000, 0.0000000, 100.0000000, ListHeight, self));
	FrameExclude.frame.SetFrame(Exclude);
	Include = xWeaponInclude(CreateWindow(Class'Shell.xWeaponInclude', 0.0000000, 0.0000000, 100.0000000, ListHeight, self));
	FrameInclude.frame.SetFrame(Include);
	Exclude.Register(self);
	Include.Register(self);
	Exclude.SetHelpText(ExcludeHelp);
	Include.SetHelpText(IncludeHelp);
	Include.DoubleClickList = Exclude;
	Exclude.DoubleClickList = Include;
	LoadWeapons();
	return;
}
