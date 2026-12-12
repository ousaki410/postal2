Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.CompressAccel'
function CompressAccel()
{
	local int C;

	// End:0x1D
	if(__NFUN_153__(C, 0))
	{
		C = __NFUN_249__(C, 127);		
	}
	else
	{
		C = __NFUN_146__(__NFUN_249__(int(__NFUN_186__(float(C))), 127), 128);
	}
	return C;
	return;
}
