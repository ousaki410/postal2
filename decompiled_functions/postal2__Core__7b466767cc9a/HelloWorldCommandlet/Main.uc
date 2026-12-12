Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:388 Names Offset:64 Exports Count:799 Exports Offset:57079 Imports Count:17 Imports Offset:56927
GUID:DC90201245F52505F48B139058777584
Generations Count:1
Performing command: 'obj decompile Core.HelloWorldCommandlet.Main'
function Main()
{
	local string Parms;

	__NFUN_231__("Hello, world!");
	// End:0x40
	if(__NFUN_123__(Parms, ""))
	{
		__NFUN_231__(__NFUN_112__("Command line parameters=", Parms));
	}
	// End:0x6E
	if(__NFUN_155__(intparm, 0))
	{
		__NFUN_231__(__NFUN_112__("You specified intparm=", string(intparm)));
	}
	// End:0x9B
	if(__NFUN_123__(strparm, ""))
	{
		__NFUN_231__(__NFUN_112__("You specified strparm=", strparm));
	}
	return 0;
	return;
}
