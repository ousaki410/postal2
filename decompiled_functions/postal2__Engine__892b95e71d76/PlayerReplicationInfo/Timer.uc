Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerReplicationInfo.Timer'
function Timer()
{
	local @NULL C;

	UpdatePlayerLocation();
	__NFUN_280__(__NFUN_174__(1.5000000, __NFUN_195__()), true);
	// End:0x21
	if(__NFUN_176__(__NFUN_195__(), 0.6500000))
	{
		return;
	}
	// End:0x67
	if(__NFUN_129__(bBot))
	{
		C = Controller(Owner);
		// End:0x67
		if(__NFUN_129__(bReceivedPing))
		{
			Ping = int(C.ConsoleCommand("GETPING"));
		}
	}
	return;
}
