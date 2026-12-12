Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.AddVelocity'
function AddVelocity()
{
	local @NULL NewVelocity;

	// End:0x0B
	if(bIgnoreForces)
	{
		return;
	}
	// End:0x5A
	if(__NFUN_132__(__NFUN_154__(int(Physics), int(1)), __NFUN_130__(__NFUN_132__(__NFUN_154__(int(Physics), int(11)), __NFUN_154__(int(Physics), int(9))), __NFUN_177__(NewVelocity.Z, default.JumpZ))))
	{
		__NFUN_3970__(2);
	}
	// End:0x95
	if(__NFUN_130__(__NFUN_177__(Velocity.Z, float(380)), __NFUN_177__(NewVelocity.Z, float(0))))
	{
		__NFUN_182__(NewVelocity.Z, 0.5000000);
	}
	__NFUN_223__(Velocity, NewVelocity);
	return;
}
