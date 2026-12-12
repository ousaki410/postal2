Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x0D
	if(__NFUN_114__(OurPlayer, none))
	{
		return;
	}
	__NFUN_184__(OurPlayer.HeartTime, __NFUN_171__(OurPlayer.HeartBeatSpeed, DeltaTime));
	OurPlayer.ModifyHeartTime(DeltaTime);
	// End:0x73
	if(__NFUN_177__(OurPlayer.HeartTime, 3.1415927))
	{
		__NFUN_185__(OurPlayer.HeartTime, 3.1415927);
	}
	HeartSizeBase = __NFUN_171__(2.0000000, OurPlayer.HeartScale);
	HeartPumpSizeX = __NFUN_175__(HeartSizeBase, __NFUN_171__(__NFUN_187__(OurPlayer.HeartTime), OurPlayer.HeartScale));
	HeartPumpSizeY = __NFUN_172__(__NFUN_175__(HeartSizeBase, __NFUN_171__(__NFUN_187__(__NFUN_175__(OurPlayer.HeartTime, __NFUN_172__(3.1415927, float(4)))), OurPlayer.HeartScale)), float(4));
	i = 0;
	J0x102:

	// End:0x185 [Loop If]
	if(__NFUN_150__(i, 6))
	{
		// End:0x17B
		if(__NFUN_177__(OurPlayer.HurtBarTime[i], float(0)))
		{
			__NFUN_185__(OurPlayer.HurtBarTime[i], DeltaTime);
			// End:0x17B
			if(__NFUN_176__(OurPlayer.HurtBarTime[i], float(0)))
			{
				OurPlayer.HurtBarTime[i] = 0.0000000;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x102;
	}
	OurPlayer.CalcSniperBars(DeltaTime, 0.6000000);
	// End:0x284
	if(__NFUN_155__(int(OurPlayer.RadarState), 0))
	{
		// End:0x23E
		if(OurPlayer.ShowRadarBringingUp())
		{
			// End:0x23B
			if(__NFUN_177__(OurPlayer.RadarBackY, __NFUN_174__(0.7800000, 0.0390000)))
			{
				__NFUN_185__(OurPlayer.RadarBackY, __NFUN_171__(0.6000000, DeltaTime));
				// End:0x23B
				if(__NFUN_176__(OurPlayer.RadarBackY, __NFUN_174__(0.7800000, 0.0390000)))
				{
					OurPlayer.RadarBackY = __NFUN_174__(0.7800000, 0.0390000);
				}
			}			
		}
		else
		{
			// End:0x284
			if(OurPlayer.ShowRadarDroppingDown())
			{
				// End:0x284
				if(__NFUN_176__(OurPlayer.RadarBackY, 1.2500000))
				{
					__NFUN_184__(OurPlayer.RadarBackY, __NFUN_171__(0.6000000, DeltaTime));
				}
			}
		}
	}
	i = 0;
	J0x28B:

	// End:0x32F [Loop If]
	if(__NFUN_150__(i, OurPlayer.KillJobs.Length))
	{
		// End:0x325
		if(__NFUN_177__(OurPlayer.KillJobs[i].ShakeKillTime, float(0)))
		{
			__NFUN_185__(OurPlayer.KillJobs[i].ShakeKillTime, DeltaTime);
			// End:0x325
			if(__NFUN_176__(OurPlayer.KillJobs[i].ShakeKillTime, float(0)))
			{
				OurPlayer.KillJobs[i].ShakeKillTime = 0.0000000;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x28B;
	}
	// End:0x351
	if(__NFUN_155__(int(CatnipActive), 0))
	{
		MoveSwirl(catnipeffects, CatnipActive, DeltaTime);
	}
	// End:0x373
	if(__NFUN_155__(int(StartActive), 0))
	{
		MoveSwirl(startinjuries, StartActive, DeltaTime);
	}
	// End:0x395
	if(__NFUN_155__(int(WalkActive), 0))
	{
		MoveSwirl(walkinjuries, WalkActive, DeltaTime);
	}
	// End:0x3B7
	if(__NFUN_155__(int(StopActive), 0))
	{
		MoveSwirl(stopinjuries, StopActive, DeltaTime);
	}
	// End:0x406
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(StartActive), 0), __NFUN_154__(int(WalkActive), 0)), __NFUN_154__(int(StopActive), 0)), __NFUN_155__(int(GaryActive), 0)))
	{
		MoveSwirl(garyeffects, GaryActive, DeltaTime);
	}
	return;
}
