Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellInputControl.Created'
function Created()
{
	local int iIter;

	super.Created();
	iCurCtrl = -1;
	YOffset = int(__NFUN_169__(__NFUN_172__(WinHeight, float(2))));
	iIter = 0;
	J0x2D:

	// End:0x1D2 [Loop If]
	if(__NFUN_150__(iIter, 3))
	{
		aInputs.Length = __NFUN_146__(iIter, 1);
		InputPos = GetInputPosX(iIter);
		InputWidth = GetInputWidth();
		aIcons[iIter] = ShellInputIcon(CreateWindow(Class'Shell.ShellInputIcon', float(GetInputPosX(iIter)), 0.0000000, float(GetInputWidth()), WinHeight));
		aIcons[iIter].bStretch = false;
		aIcons[iIter].bAlpha = true;
		aIcons[iIter].bFit = true;
		aIcons[iIter].bCenter = true;
		aIcons[iIter].NotifyOwner = self;
		aIcons[iIter].NotifyControl = self;
		aInputs[iIter] = ShellInputBox(CreateWindow(Class'Shell.ShellInputBox', float(GetInputPosX(iIter)), 0.0000000, float(GetInputWidth()), WinHeight));
		aInputs[iIter].NotifyOwner = self;
		aInputs[iIter].NotifyControl = self;
		aInputs[iIter].bSelectOnFocus = false;
		aInputs[iIter].SetEditable(false);
		SetTargetStatus(iIter, false);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
