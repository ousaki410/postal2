Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmProjectile.BounceCrazy'
function BounceCrazy()
{
	local @NULL HitNormal;

	vnorm = __NFUN_226__(Velocity);
	velcheck = __NFUN_225__(Velocity);
	// End:0x72
	if(__NFUN_119__(Pawn(HitActor), none))
	{
		Velocity = __NFUN_213__(__NFUN_171__(VelDampen, __NFUN_225__(Velocity)), __NFUN_220__(__NFUN_226__(Velocity), vect(0.0000000, 0.0000000, 1.0000000)));
		// End:0x6F
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			Velocity = __NFUN_211__(Velocity);
		}		
	}
	else
	{
		crazydir = __NFUN_175__(__NFUN_195__(), 0.5000000);
		// End:0x9E
		if(__NFUN_177__(crazydir, 0.1000000))
		{
			crazydir = 0.5000000;			
		}
		else
		{
			// End:0xB8
			if(__NFUN_176__(crazydir, -0.1000000))
			{
				crazydir = -0.5000000;
			}
		}
		Velocity = __NFUN_213__(__NFUN_171__(VelDampen, velcheck), __NFUN_216__(__NFUN_215__(__NFUN_213__(crazydir, __NFUN_220__(vnorm, HitNormal)), vnorm), __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(vnorm, HitNormal))));
	}
	// End:0x12B
	if(__NFUN_176__(VelDampen, 1.0000000))
	{
		VelDampen = __NFUN_174__(default.VelDampen, __NFUN_171__(float(2), 0.2500000));		
	}
	else
	{
		VelDampen = __NFUN_175__(default.VelDampen, 0.2500000);
	}
	StartSpinMag = __NFUN_171__(RotDampen, StartSpinMag);
	RandSpin(StartSpinMag);
	__NFUN_264__(NapalmBounce);
	return;
}
