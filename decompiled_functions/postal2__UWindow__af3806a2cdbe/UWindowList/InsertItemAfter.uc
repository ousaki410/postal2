Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.InsertItemAfter'
function InsertItemAfter()
{
	local @NULL NewElement;

	N = Next;
	// End:0x4C
	if(bCheckShowItem)
	{
		J0x14:

		// End:0x4C [Loop If]
		if(__NFUN_130__(__NFUN_119__(N, none), __NFUN_129__(N.ShowThisItem())))
		{
			N = N.Next;
			// [Loop Continue]
			goto J0x14;
		}
	}
	// End:0x6E
	if(__NFUN_119__(N, none))
	{
		N.InsertItemBefore(NewElement);		
	}
	else
	{
		Sentinel.DoAppendItem(NewElement);
	}
	Sentinel.bItemOrderChanged = true;
	return;
}
