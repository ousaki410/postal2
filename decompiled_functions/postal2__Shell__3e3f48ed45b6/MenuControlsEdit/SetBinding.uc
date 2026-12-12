Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.SetBinding'
function SetBinding()
{
	local int iBindIndex;

	// End:0x12
	if(__NFUN_153__(iBindIndex, aBindings.Length))
	{
		return;
	}
	bind = aBindings[iBindIndex];
	iIter = 0;
	J0x2A:

	// End:0x67 [Loop If]
	if(__NFUN_150__(iIter, bind.aiKeys.Length))
	{
		// End:0x5D
		if(__NFUN_154__(bind.aiKeys[iIter], int(Key)))
		{
			return;
		}
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x2A;
	}
	// End:0x87
	if(__NFUN_129__(bind.ctrl.bNoClear))
	{
		RemoveBindings(Key);
	}
	// End:0xE6
	if(__NFUN_130__(__NFUN_130__(__NFUN_153__(iColumn, 0), __NFUN_150__(iColumn, bind.astrKeys.Length)), __NFUN_129__(bind.ctrl.bNoClear)))
	{
		ClearKey(bind.astrKeys[iColumn], bind.aiKeys[iColumn]);
	}
	SetKey(bind, int(Key), iColumn);
	ShowKeyStrs(bind);
	aBindings[iBindIndex] = bind;
	SetValue(bind);
	return;
}
