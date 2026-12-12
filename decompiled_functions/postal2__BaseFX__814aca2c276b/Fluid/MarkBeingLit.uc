Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Fluid.MarkBeingLit'
function MarkBeingLit()
{
	local @NULL NextOne;

	NumberToLight = int(__NFUN_174__(__NFUN_171__(__NFUN_195__(), float(5)), float(1)));
	NextOne = Next;
	i = 0;
	J0x27:

	// End:0x72 [Loop If]
	if(__NFUN_130__(__NFUN_119__(NextOne, none), __NFUN_150__(i, NumberToLight)))
	{
		__NFUN_165__(i);
		NextOne.bBeingLit = true;
		NextOne = NextOne.Next;
		// [Loop Continue]
		goto J0x27;
	}
	PrevOne = Prev;
	i = 0;
	J0x84:

	// End:0xCF [Loop If]
	if(__NFUN_130__(__NFUN_119__(PrevOne, none), __NFUN_150__(i, NumberToLight)))
	{
		__NFUN_165__(i);
		PrevOne.bBeingLit = true;
		PrevOne = PrevOne.Prev;
		// [Loop Continue]
		goto J0x84;
	}
	bBeingLit = true;
	return;
}
