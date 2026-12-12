Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MrD_ShellProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0xE8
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
		// End:0xC7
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
		__NFUN_264__(ShellBounce,,,, TransientSoundRadius, GetRandPitch());
	}
	return;
}
