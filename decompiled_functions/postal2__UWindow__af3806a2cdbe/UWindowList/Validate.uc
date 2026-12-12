Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowList.Validate'
function Validate()
{
	local @NULL i;

	// End:0x46
	if(__NFUN_119__(Sentinel, self))
	{
		__NFUN_231__(__NFUN_112__("Calling Sentinel.Validate() from ", string(self)));
		Sentinel.Validate();
		return;
	}
	__NFUN_231__(__NFUN_112__("BEGIN Validate(): ", string(Class)));
	Count = 0;
	Previous = self;
	i = Next;
	J0x7E:

	// End:0x1FD [Loop If]
	if(__NFUN_119__(i, none))
	{
		__NFUN_231__(__NFUN_112__("Checking item: ", string(Count)));
		// End:0xDE
		if(__NFUN_119__(i.Sentinel, self))
		{
			__NFUN_231__("   I.Sentinel reference is broken");
		}
		// End:0x117
		if(__NFUN_119__(i.Prev, Previous))
		{
			__NFUN_231__("   I.Prev reference is broken");
		}
		// End:0x170
		if(__NFUN_130__(__NFUN_114__(Last, i), __NFUN_119__(i.Next, none)))
		{
			__NFUN_231__("   Item is Sentinel.Last but Item has valid Next");
		}
		// End:0x1D4
		if(__NFUN_130__(__NFUN_114__(i.Next, none), __NFUN_119__(Last, i)))
		{
			__NFUN_231__("   Item is Item.Next is none, but Item is not Sentinel.Last");
		}
		Previous = i;
		__NFUN_165__(Count);
		i = i.Next;
		// [Loop Continue]
		goto J0x7E;
	}
	__NFUN_231__(__NFUN_112__("END Validate(): ", string(Class)));
	return;
}
