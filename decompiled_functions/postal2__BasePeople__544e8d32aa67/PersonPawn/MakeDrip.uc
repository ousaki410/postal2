Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.MakeDrip'
function MakeDrip()
{
	local byte ftype;

	// End:0x18E
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIsCrouched), __NFUN_129__(bIsDeathCrawling)), __NFUN_129__(bIsCowering)))
	{
		// End:0xA5
		if(__NFUN_130__(__NFUN_119__(myHead, none), CheckHeadForHit(HitLocation, ZDist)))
		{
			// End:0x63
			if(__NFUN_154__(int(ftype), int(2)))
			{
				UseClass = Class'FX.UrineHeadDrip';				
			}
			else
			{
				// End:0x7E
				if(__NFUN_154__(int(ftype), int(1)))
				{
					UseClass = Class'FX.GasHeadDrip';
				}
			}
			// End:0xA2
			if(__NFUN_119__(UseClass, none))
			{
				Head(myHead).MakeDrip(UseClass);
			}			
		}
		else
		{
			// End:0xC3
			if(__NFUN_154__(int(ftype), int(2)))
			{
				UseClass = PeeBody;				
			}
			else
			{
				// End:0xDE
				if(__NFUN_154__(int(ftype), int(1)))
				{
					UseClass = GasBody;
				}
			}
			// End:0x18E
			if(__NFUN_119__(UseClass, none))
			{
				// End:0x156
				if(__NFUN_119__(BodyDrips, none))
				{
					// End:0x128
					if(__NFUN_132__(__NFUN_180__(BodyDrips.LifeSpan, float(0)), BodyDrips.bDeleteMe))
					{
						BodyDrips = none;						
					}
					else
					{
						// End:0x156
						if(__NFUN_119__(BodyDrips.Class, UseClass))
						{
							BodyDrips.SlowlyDestroy();
							BodyDrips = none;
						}
					}
				}
				// End:0x18E
				if(__NFUN_114__(BodyDrips, none))
				{
					BodyDrips = __NFUN_278__(UseClass, self,, Location);
					// End:0x18E
					if(__NFUN_119__(BodyDrips, none))
					{
						BodyDrips.__NFUN_298__(self);
					}
				}
			}
		}
	}
	return;
}
