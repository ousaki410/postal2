Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:388 Names Offset:64 Exports Count:799 Exports Offset:57079 Imports Count:17 Imports Offset:56927
GUID:DC90201245F52505F48B139058777584
Generations Count:1
Performing command: 'obj decompile Core.Object.StopWatchStart'
static final function StopWatchStart()
{
	local name Label;

	// End:0x1A
	if(__NFUN_254__(Label, 'None'))
	{
		Label = 'StopWatch';
	}
	__NFUN_231__("!TimeBeg!", Label, true);
	return;
}
