Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.Dead.PawnDied'
function PawnDied()
{
	local @NULL P;

	// End:0x36
	if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
	{
		__NFUN_232__(__NFUN_112__(string(self), " Pawndied while dead"));
	}
	return;
}
