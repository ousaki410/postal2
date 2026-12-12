Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.CheckShake'
function CheckShake()
{
	local float MaxOffset;

	// End:0x15
	if(__NFUN_176__(__NFUN_186__(offset), __NFUN_186__(MaxOffset)))
	{
		return;
	}
	offset = MaxOffset;
	// End:0x94
	if(__NFUN_177__(Time, float(1)))
	{
		// End:0x69
		if(__NFUN_178__(__NFUN_171__(Time, __NFUN_186__(__NFUN_172__(MaxOffset, Rate))), float(1)))
		{
			MaxOffset = __NFUN_171__(MaxOffset, __NFUN_175__(__NFUN_172__(float(1), Time), float(1)));			
		}
		else
		{
			__NFUN_182__(MaxOffset, float(-1));
		}
		__NFUN_185__(Time, dt);
		__NFUN_182__(Rate, float(-1));		
	}
	else
	{
		MaxOffset = 0.0000000;
		offset = 0.0000000;
		Rate = 0.0000000;
	}
	return;
}
