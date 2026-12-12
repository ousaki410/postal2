Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.RemoveNextWord'
function RemoveNextWord()
{
	local string Text;

	bInsideTag = false;
	i = 0;
	J0x0F:

	// End:0x84 [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(Text)))
	{
		Ch = __NFUN_127__(Text, i, 1);
		// End:0x48
		if(__NFUN_122__(Ch, ">"))
		{
			bInsideTag = false;
		}
		// End:0x5D
		if(__NFUN_122__(Ch, "<"))
		{
			bInsideTag = true;
		}
		// End:0x7A
		if(__NFUN_130__(__NFUN_122__(Ch, " "), __NFUN_129__(bInsideTag)))
		{
			// [Explicit Break]
			goto J0x84;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	J0x84:

	// End:0xA3 [Loop If]
	if(__NFUN_122__(__NFUN_127__(Text, i, 1), " "))
	{
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x84;
	}
	NextWord = __NFUN_128__(Text, i);
	Text = __NFUN_127__(Text, i);
	return;
}
