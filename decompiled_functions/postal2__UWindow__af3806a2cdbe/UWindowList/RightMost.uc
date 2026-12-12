Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.RightMost'
function RightMost()
{
	local @NULL ReturnValue;

	assert(Sentinel.bTreeSort);
	// End:0x1F
	if(__NFUN_114__(BranchRight, none))
	{
		return none;
	}
	L = self;
	J0x26:

	// End:0x51 [Loop If]
	if(__NFUN_119__(L.BranchRight, none))
	{
		L = L.BranchRight;
		// [Loop Continue]
		goto J0x26;
	}
	return L;
	return;
}
