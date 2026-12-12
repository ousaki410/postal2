Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Fragment.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	Velocity = __NFUN_213__(0.5000000, __NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_219__(Velocity, HitNormal), HitNormal), -2.0000000), Velocity));
	speed = __NFUN_225__(Velocity);
	// End:0x9F
	if(__NFUN_130__(bFirstHit, __NFUN_176__(speed, float(400))))
	{
		bFirstHit = false;
		bRotateToDesired = true;
		bFixedRotationDir = false;
		DesiredRotation.Pitch = 0;
		DesiredRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65536)));
		DesiredRotation.Roll = 0;
	}
	RotationRate.Yaw = int(__NFUN_171__(float(RotationRate.Yaw), 0.7500000));
	RotationRate.Roll = int(__NFUN_171__(float(RotationRate.Roll), 0.7500000));
	RotationRate.Pitch = int(__NFUN_171__(float(RotationRate.Pitch), 0.7500000));
	// End:0x13A
	if(__NFUN_130__(__NFUN_176__(speed, float(60)), __NFUN_177__(HitNormal.Z, 0.7000000)))
	{
		__NFUN_3970__(0);
		bBounce = false;
		__NFUN_113__('Dying');		
	}
	else
	{
		// End:0x1B9
		if(__NFUN_177__(speed, float(80)))
		{
			// End:0x188
			if(__NFUN_176__(__NFUN_195__(), 0.5000000))
			{
				__NFUN_264__(ImpactSound, 0, __NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.5000000)),, 300.0000000, __NFUN_174__(0.8500000, __NFUN_171__(__NFUN_195__(), 0.3000000)), true);				
			}
			else
			{
				__NFUN_264__(AltImpactSound, 0, __NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.5000000)),, 300.0000000, __NFUN_174__(0.8500000, __NFUN_171__(__NFUN_195__(), 0.3000000)), true);
			}
		}
	}
	return;
}
