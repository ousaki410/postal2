Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.TakeFallingDamage'
function TakeFallingDamage()
{
	local float Shake;

	// End:0x154
	if(__NFUN_176__(Velocity.Z, __NFUN_171__(-0.5000000, MaxFallSpeed)))
	{
		__NFUN_512__(__NFUN_244__(2.0000000, __NFUN_172__(__NFUN_171__(-0.5000000, Velocity.Z), __NFUN_245__(JumpZ, 150.0000000))));
		// End:0xB2
		if(__NFUN_176__(Velocity.Z, __NFUN_171__(float(-1), MaxFallSpeed)))
		{
			// End:0xB2
			if(__NFUN_154__(int(Role), int(ROLE_Authority)))
			{
				TakeDamage(int(__NFUN_172__(__NFUN_171__(float(-100), __NFUN_174__(Velocity.Z, MaxFallSpeed)), MaxFallSpeed)), none, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.fell');
			}
		}
		// End:0x154
		if(__NFUN_119__(Controller, none))
		{
			Shake = __NFUN_244__(1.0000000, __NFUN_172__(__NFUN_171__(-1.0000000, Velocity.Z), MaxFallSpeed));
			Controller.ShakeView(__NFUN_213__(Shake, vect(30.0000000, 0.0000000, 0.0000000)), __NFUN_213__(float(120000), vect(1.0000000, 0.0000000, 0.0000000)), __NFUN_174__(0.1500000, __NFUN_171__(0.0050000, Shake)), __NFUN_213__(Shake, vect(0.0000000, 0.0000000, 0.0300000)), vect(1.0000000, 1.0000000, 1.0000000), 0.2000000);
		}
	}
	return;
}
