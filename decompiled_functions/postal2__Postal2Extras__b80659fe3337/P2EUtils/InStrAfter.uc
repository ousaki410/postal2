Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.InStrAfter'
static final function InStrAfter()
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
