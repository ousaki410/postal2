Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.CheckToDissolve'
function CheckToDissolve()
{
	local @NULL RemoveF;

	RemoveRad = UseColRadius;
	// End:0x24
	if(__NFUN_176__(RemoveRad, float(50)))
	{
		RemoveRad = 50.0000000;
	}
	__NFUN_184__(RemoveRad, float(0));
	// End:0x1B2
	foreach __NFUN_310__(Class'BaseFX.Fluid', checkf, RemoveRad)
	{
		// End:0x1B1
		if(__NFUN_154__(int(checkf.MyType), int(MyType)))
		{
			ft = FluidTrail(checkf);
			// End:0xE9
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(ft, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(ft.Location, Location)), RemoveRad)), __NFUN_176__(__NFUN_225__(__NFUN_216__(ft.LastEndPoint, Location)), RemoveRad)))
			{
				checkf.SlowlyDestroy();
				// End:0xE6
				if(__NFUN_114__(RemoveF, checkf))
				{
					bHitRemoved = true;
				}
				// End:0x1B1
				continue;
			}
			// End:0x1B1
			if(__NFUN_119__(FluidPuddle(checkf), none))
			{
				// End:0x1B1
				if(__NFUN_119__(checkf, self))
				{
					// End:0x131
					if(__NFUN_177__(UseColRadius, checkf.UseColRadius))
					{
						keeppud = self;
						removepud = checkf;						
					}
					else
					{
						keeppud = checkf;
						removepud = self;
					}
					// End:0x1B1
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(removepud.Location, keeppud.Location)), __NFUN_174__(__NFUN_175__(keeppud.UseColRadius, removepud.UseColRadius), float(0))))
					{
						removepud.SlowlyDestroy();
						// End:0x1B1
						if(__NFUN_114__(RemoveF, checkf))
						{
							bHitRemoved = true;
						}
					}
				}
			}
		}		
	}	
	return bHitRemoved;
	return;
}
