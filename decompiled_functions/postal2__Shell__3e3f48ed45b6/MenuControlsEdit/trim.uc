Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.trim'
function trim()
{
	local string strSrc;

	iRemLen = __NFUN_125__(strRemove);
	J0x0D:

	// End:0x41 [Loop If]
	if(__NFUN_122__(__NFUN_128__(strSrc, iRemLen), strRemove))
	{
		strSrc = __NFUN_234__(strSrc, __NFUN_147__(__NFUN_125__(strSrc), iRemLen));
		// [Loop Continue]
		goto J0x0D;
	}
	J0x41:

	// End:0x75 [Loop If]
	if(__NFUN_122__(__NFUN_234__(strSrc, iRemLen), strRemove))
	{
		strSrc = __NFUN_128__(strSrc, __NFUN_147__(__NFUN_125__(strSrc), iRemLen));
		// [Loop Continue]
		goto J0x41;
	}
	return strSrc;
	return;
}
