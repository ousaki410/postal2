Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Landed'
event Landed()
{
	local @NULL HitNormal;

	LandBob = __NFUN_244__(50.0000000, __NFUN_171__(0.0550000, Velocity.Z));
	TakeFallingDamage();
	// End:0x3F
	if(__NFUN_151__(Health, 0))
	{
		PlayLanded(Velocity.Z);
	}
	// End:0x7C
	if(__NFUN_176__(Velocity.Z, __NFUN_171__(-1.4000000, JumpZ)))
	{
		__NFUN_512__(__NFUN_172__(__NFUN_171__(-0.5000000, Velocity.Z), __NFUN_245__(JumpZ, 150.0000000)));
	}
	bJustLanded = true;
	return;
}
