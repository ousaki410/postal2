Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.CreateMenuContents'
function CreateMenuContents()
{
	local array<@NULL> aControls;

	super(ShellMenuCW).CreateMenuContents();
	TitleAlign = 2;
	AddTitle(ControlsTitleText, TitleFont, TitleAlign);
	ItemFont = 4;
	aBindings.Length = 0;
	GetControls(aControls, aControlsLabel);
	iIter = 0;
	J0x4A:

	// End:0xB6 [Loop If]
	if(__NFUN_150__(iIter, aControls.Length))
	{
		aBindings.Length = __NFUN_146__(aBindings.Length, 1);
		aBindings[iIter].win = AddKeyWidget(aControlsLabel[iIter], __NFUN_112__(__NFUN_112__(InputHelpPrefix, aControlsLabel[iIter]), InputHelpPostfix), 4, iIter);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x4A;
	}
	// End:0x243
	if(__NFUN_130__(__NFUN_151__(aControls.Length, 0), __NFUN_119__(aBindings[0].win, none)))
	{
		iIter = 0;
		J0xDD:

		// End:0x243 [Loop If]
		if(__NFUN_150__(iIter, aBindings[0].win.aInputs.Length))
		{
			chHeader = ShellMenuChoice(CreateWindow(Class'Shell.ShellMenuChoice', __NFUN_174__(aBindings[0].win.WinLeft, aBindings[0].win.aIcons[iIter].WinLeft), __NFUN_175__(__NFUN_174__(aBindings[0].win.WinTop, aBindings[0].win.aIcons[iIter].WinTop), __NFUN_174__(float(20), ItemSpacingY)), aBindings[0].win.aIcons[iIter].WinWidth, 16.0000000));
			chHeader.Align = 2;
			chHeader.SetFont(ItemFont);
			chHeader.SetTextColor(ShellLookAndFeel(LookAndFeel).NormalTextColor);
			chHeader.SetText(__NFUN_168__("Input", string(__NFUN_146__(iIter, 1))));
			chHeader.bActive = false;
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0xDD;
		}
	}
	ItemHeight = __NFUN_172__(ItemHeight, float(3));
	MoveSenseSlider = AddSlider(MoveSenseText, MoveSenseHelp, ItemFont, 1, 10);
	MoveSpeedSlider = AddSlider(MoveSpeedText, MoveSpeedHelp, ItemFont, 0, 10);
	MoveDeadZoneSlider = AddSlider(MoveDeadZoneText, MoveDeadZoneHelp, ItemFont, 0, 10);
	MoveInvertCheckbox = AddCheckbox(MoveInvertText, MoveInvertHelp, ItemFont);
	StrafeSpeedSlider = AddSlider(StrafeSpeedText, StrafeSpeedHelp, ItemFont, 0, 10);
	StrafeDeadZoneSlider = AddSlider(StrafeDeadZoneText, StrafeDeadZoneHelp, ItemFont, 0, 10);
	StrafeInvertCheckbox = AddCheckbox(StrafeInvertText, StrafeInvertHelp, ItemFont);
	ResponsivenessSliderY = AddSlider(ResponsivenessTextY, ResponsivenessHelpY, ItemFont, 1, 10);
	LookYSpeedSlider = AddSlider(LookYSpeedText, LookYSpeedHelp, ItemFont, 0, 10);
	LookYDeadZoneSlider = AddSlider(LookYDeadZoneText, LookYDeadZoneHelp, ItemFont, 0, 10);
	LookYInvertCheckbox = AddCheckbox(LookYInvertText, LookYInvertHelp, ItemFont);
	ResponsivenessSliderX = AddSlider(ResponsivenessTextX, ResponsivenessHelpX, ItemFont, 1, 10);
	LookXSpeedSlider = AddSlider(LookXSpeedText, LookXSpeedHelp, ItemFont, 0, 10);
	LookXDeadZoneSlider = AddSlider(LookXDeadZoneText, LookXDeadZoneHelp, ItemFont, 0, 10);
	LookXInvertCheckbox = AddCheckbox(LookXInvertText, LookXInvertHelp, ItemFont);
	ItemHeight = default.ItemHeight;
	LoadValues();
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	bUpdate = true;
	return;
}
