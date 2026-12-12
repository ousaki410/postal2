Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.ReplaceText'
final function ReplaceText()
{
	local string Text;

	Input = Text;
	Text = "";
	i = __NFUN_126__(Input, Replace);
	J0x25:

	// End:0x84 [Loop If]
	if(__NFUN_155__(i, -1))
	{
		Text = __NFUN_112__(__NFUN_112__(Text, __NFUN_128__(Input, i)), With);
		Input = __NFUN_127__(Input, __NFUN_146__(i, __NFUN_125__(Replace)));
		i = __NFUN_126__(Input, Replace);
		// [Loop Continue]
		goto J0x25;
	}
	Text = __NFUN_112__(Text, Input);
	return;
}
