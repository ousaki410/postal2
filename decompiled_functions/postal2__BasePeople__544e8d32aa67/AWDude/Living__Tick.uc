Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.Living.Tick'
simulated event Tick()
{
	local float dt;

	// End:0x0D
	if(__NFUN_114__(Controller, none))
	{
		return;
	}
	super(PersonPawn).Tick(dt);
	speed = __NFUN_225__(Velocity);
	// End:0x66
	if(__NFUN_130__(__NFUN_177__(speed, float(0)), __NFUN_154__(int(Controller.bRun), 0)))
	{
		FootstepTime = __NFUN_171__(__NFUN_172__(default.GroundSpeed, speed), 0.3500000);		
	}
	else
	{
		// End:0x96
		if(__NFUN_177__(speed, float(0)))
		{
			FootstepTime = __NFUN_171__(__NFUN_172__(__NFUN_171__(default.GroundSpeed, WalkingPct), speed), 0.6000000);			
		}
		else
		{
			// End:0xB1
			if(__NFUN_177__(LastFootstepTime, float(0)))
			{
				FootstepTime = 0.0000000;				
			}
			else
			{
				LastFootstepTime = 0.0000000;
				LastFootprintTime = 0.0000000;
			}
		}
	}
	__NFUN_184__(LastFootstepTime, dt);
	__NFUN_184__(LastSurfaceTime, dt);
	__NFUN_184__(LastFootprintTime, dt);
	// End:0x125
	if(__NFUN_130__(__NFUN_177__(speed, float(0)), __NFUN_177__(LastSurfaceTime, 0.2000000)))
	{
		LastSurfaceTime = 0.0000000;
		UpdateSurfaceType();
		SetGroundSpeedOn(SurfaceType);
	}
	// End:0x163
	if(__NFUN_181__(FootstepTime, float(0)))
	{
		// End:0x147
		if(__NFUN_179__(LastFootstepTime, FootstepTime))
		{
			FootstepTimer();
		}
		// End:0x163
		if(__NFUN_179__(LastFootprintTime, __NFUN_172__(FootstepTime, 2.0000000)))
		{
			DrawFootprint();
		}
	}
	return;
}
