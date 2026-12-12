Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.GraftLeft'
function GraftLeft()
{
	local @NULL NewLeft;

	assert(Sentinel.bTreeSort);
	BranchLeft = NewLeft;
	// End:0x38
	if(__NFUN_119__(NewLeft, none))
	{
		NewLeft.ParentNode = self;
	}
	return;
}
