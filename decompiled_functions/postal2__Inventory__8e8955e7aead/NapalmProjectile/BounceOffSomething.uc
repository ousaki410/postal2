Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmProjectile.BounceOffSomething'
function BounceOffSomething()
{
	local @NULL HitNormal;

	// End:0xF1
	if(__NFUN_242__(bBounce, true))
	{
		// End:0x2F
		if(bExplodeOnContact)
		{
			GenExplosion(Location, HitNormal, Wall);
			return;			
		}
		else
		{
			speed = __NFUN_225__(Velocity);
			// End:0x8C
			if(__NFUN_176__(speed, MinSpeedForBounce))
			{
				endpt = Location;
				__NFUN_185__(endpt.Z, float(100));
				// End:0x8C
				if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
				{
					bStopped = true;
				}
			}
			// End:0xAF
			if(bStopped)
			{
				GenExplosion(Location, HitNormal, Wall);
				return;				
			}
			else
			{
				__NFUN_139__(BounceCount);
				// End:0xCE
				if(__NFUN_154__(int(BounceCount), 1))
				{
					StartSpinMag = FirstBounceSpinMag;
				}
				BounceCrazy(HitNormal, Wall);
				// End:0xF1
				if(__NFUN_154__(int(BounceCount), 1))
				{
					StartFuelLeak();
				}
			}
		}
	}
	return;
}
