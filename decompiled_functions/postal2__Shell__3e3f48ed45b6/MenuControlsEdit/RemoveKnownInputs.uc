Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.RemoveKnownInputs'
function RemoveKnownInputs()
{
	local string strInputs;

	astrInputs = Split(strInputs, "|");
	strInputs = "";
	iInput = 0;
	J0x23:

	// End:0xEE [Loop If]
	if(__NFUN_150__(iInput, astrInputs.Length))
	{
		bFound = false;
		iCtrl = 0;
		J0x42:

		// End:0xA2 [Loop If]
		if(__NFUN_130__(__NFUN_150__(iCtrl, aControls.Length), __NFUN_129__(bFound)))
		{
			// End:0x98
			if(__NFUN_129__(aControls[iCtrl].bNoClear))
			{
				bFound = IsBinding(astrInputs[iInput], aControls[iCtrl]);
			}
			__NFUN_165__(iCtrl);
			// [Loop Continue]
			goto J0x42;
		}
		// End:0xE4
		if(__NFUN_129__(bFound))
		{
			// End:0xCC
			if(__NFUN_151__(__NFUN_125__(strInputs), 0))
			{
				strInputs = __NFUN_112__(strInputs, " | ");
			}
			strInputs = __NFUN_112__(strInputs, astrInputs[iInput]);
		}
		__NFUN_165__(iInput);
		// [Loop Continue]
		goto J0x23;
	}
	return strInputs;
	return;
}
