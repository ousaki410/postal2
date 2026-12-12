Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowBase.InStrAfter'
static function InStrAfter()
{
	local string Text;

	i = __NFUN_126__(__NFUN_127__(Text, pos), Match);
	// End:0x35
	if(__NFUN_155__(i, -1))
	{
		return __NFUN_146__(i, pos);
	}
	return -1;
	return;
}
