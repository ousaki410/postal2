Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.AddVelocity'
function AddVelocity()
{
	local @NULL NewVelocity;

	// End:0x0B
	if(bIgnoreForces)
	{
		return;
	}
	// End:0x47
	if(__NFUN_130__(__NFUN_130__(__NFUN_180__(NewVelocity.X, float(0)), __NFUN_180__(NewVelocity.Y, float(0))), __NFUN_180__(NewVelocity.Z, float(0))))
	{
		return;
	}
	// End:0xBC
	if(__NFUN_132__(__NFUN_130__(__NFUN_155__(int(Physics), int(14)), __NFUN_130__(__NFUN_154__(int(Physics), int(1)), __NFUN_181__(NewVelocity.Z, float(0)))), __NFUN_130__(__NFUN_132__(__NFUN_154__(int(Physics), int(11)), __NFUN_154__(int(Physics), int(9))), __NFUN_177__(NewVelocity.Z, default.JumpZ))))
	{
		__NFUN_3970__(2);
	}
	// End:0xF7
	if(__NFUN_130__(__NFUN_177__(Velocity.Z, float(380)), __NFUN_177__(NewVelocity.Z, float(0))))
	{
		__NFUN_182__(NewVelocity.Z, 0.5000000);
	}
	__NFUN_223__(Velocity, NewVelocity);
	return;
}
