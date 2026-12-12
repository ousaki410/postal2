Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.UpdateShakeRotComponent'
function UpdateShakeRotComponent()
{
	local float Max;

	Current = __NFUN_156__(int(__NFUN_174__(float(__NFUN_156__(Current, 65535)), __NFUN_171__(Rate, dt))), 65535);
	// End:0x46
	if(__NFUN_151__(Current, 32768))
	{
		__NFUN_162__(Current, 65536);
	}
	fCurrent = float(Current);
	CheckShake(Max, fCurrent, Rate, Time, dt);
	Current = int(fCurrent);
	return;
}
