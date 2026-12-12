Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.ClearValue'
function ClearValue()
{
	local @NULL bind;

	// End:0x15
	if(bind.ctrl.bNoClear)
	{
		return;
	}
	iIter = 0;
	J0x1C:

	// End:0x61 [Loop If]
	if(__NFUN_150__(iIter, bind.astrKeys.Length))
	{
		ClearKey(bind.astrKeys[iIter], bind.aiKeys[iIter]);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x1C;
	}
	return;
}
