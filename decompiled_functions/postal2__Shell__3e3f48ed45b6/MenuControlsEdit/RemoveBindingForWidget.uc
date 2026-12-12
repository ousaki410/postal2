Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.RemoveBindingForWidget'
function RemoveBindingForWidget()
{
	local @NULL ctrl;

	// End:0x0D
	if(__NFUN_114__(ctrl, none))
	{
		return;
	}
	iBindIndex = ctrl.iBindIndex;
	iCurCtrl = ctrl.iCurCtrl;
	// End:0xDF
	if(__NFUN_130__(__NFUN_153__(iCurCtrl, 0), __NFUN_150__(iCurCtrl, aBindings[iBindIndex].aiKeys.Length)))
	{
		RemoveThisInput(aBindings[iBindIndex].astrKeys[iCurCtrl], aBindings[iBindIndex].ctrl);
		aBindings[iBindIndex].aiKeys[iCurCtrl] = -1;
		aBindings[iBindIndex].astrKeys[iCurCtrl] = "";
		ShowKeyStrs(aBindings[iBindIndex]);
		LookAndFeel.PlaySmallSound(self);
	}
	return;
}
