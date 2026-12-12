Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Decoration.PhysicsVolumeChange'
singular function PhysicsVolumeChange()
{
	local @NULL NewVolume;

	// End:0x8D
	if(NewVolume.bWaterVolume)
	{
		// End:0x8D
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bSplash, __NFUN_129__(PhysicsVolume.bWaterVolume)), __NFUN_178__(Mass, Buoyancy)), __NFUN_132__(__NFUN_176__(__NFUN_186__(Velocity.Z), float(100)), __NFUN_180__(Mass, float(0)))), __NFUN_176__(__NFUN_195__(), 0.0500000)), __NFUN_129__(__NFUN_532__())))
		{
			bSplash = false;
			__NFUN_3970__(0);
		}
	}
	// End:0x103
	if(__NFUN_130__(PhysicsVolume.bWaterVolume, __NFUN_177__(Buoyancy, Mass)))
	{
		// End:0xDB
		if(__NFUN_177__(Buoyancy, __NFUN_171__(1.1000000, Mass)))
		{
			Buoyancy = __NFUN_171__(0.9500000, Buoyancy);			
		}
		else
		{
			// End:0x103
			if(__NFUN_177__(Buoyancy, __NFUN_171__(1.0300000, Mass)))
			{
				Buoyancy = __NFUN_171__(0.9900000, Buoyancy);
			}
		}
	}
	return;
}
