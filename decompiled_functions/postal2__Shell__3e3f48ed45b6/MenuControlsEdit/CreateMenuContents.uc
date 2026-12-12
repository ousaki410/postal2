Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.CreateMenuContents'
function CreateMenuContents()
{
	local array<@NULL> aControls;

	super.CreateMenuContents();
	TitleAlign = 2;
	ItemFont = 4;
	aBindings.Length = 0;
	GetControls(aControls, aControlsLabel);
	iIter = 0;
	J0x35:

	// End:0xA1 [Loop If]
	if(__NFUN_150__(iIter, aControls.Length))
	{
		aBindings.Length = __NFUN_146__(aBindings.Length, 1);
		aBindings[iIter].win = AddKeyWidget(aControlsLabel[iIter], __NFUN_112__(__NFUN_112__(InputHelpPrefix, aControlsLabel[iIter]), InputHelpPostfix), 4, iIter);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x35;
	}
	// End:0x22E
	if(__NFUN_130__(__NFUN_151__(aControls.Length, 0), __NFUN_119__(aBindings[0].win, none)))
	{
		iIter = 0;
		J0xC8:

		// End:0x22E [Loop If]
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
			goto J0xC8;
		}
	}
	LoadValues();
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}
