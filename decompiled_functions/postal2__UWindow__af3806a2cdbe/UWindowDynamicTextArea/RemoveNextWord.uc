Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.RemoveNextWord'
function RemoveNextWord()
{
	local string Text;

	i = __NFUN_126__(Text, " ");
	// End:0x35
	if(__NFUN_154__(i, -1))
	{
		NextWord = Text;
		Text = "";		
	}
	else
	{
		J0x35:

		// End:0x54 [Loop If]
		if(__NFUN_122__(__NFUN_127__(Text, i, 1), " "))
		{
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x35;
		}
		NextWord = __NFUN_128__(Text, i);
		Text = __NFUN_127__(Text, i);
	}
	return;
}
