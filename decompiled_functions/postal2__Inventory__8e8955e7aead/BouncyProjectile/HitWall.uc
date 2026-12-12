Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BouncyProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x11D
	if(__NFUN_242__(bBounce, true))
	{
		speed = __NFUN_225__(Velocity);
		// End:0x69
		if(__NFUN_176__(speed, MinSpeedForBounce))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(100));
			// End:0x69
			if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
			{
				bStopped = true;
			}
		}
		// End:0x94
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			// End:0x8D
			if(__NFUN_153__(BounceCounter, 3))
			{
				bStopped = true;
			}
			__NFUN_165__(BounceCounter);
		}
		// End:0xF2
		if(bStopped)
		{
			bBounce = false;
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			RotationRate.Pitch = 0;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;			
		}
		else
		{
			BounceRecoil(HitNormal);
		}
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
	}
	return;
}
