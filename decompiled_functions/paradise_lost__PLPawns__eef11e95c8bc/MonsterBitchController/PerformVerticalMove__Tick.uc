Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PerformVerticalMove.Tick'
event Tick()
{
	local float dt;

	global.Tick(dt);
	__NFUN_184__(VerticalMoveTime, dt);
	// End:0x51
	if(bIsOnUpperLevel)
	{
		ZStart = __NFUN_174__(Origin.Z, 0.0000000);
		ZFinish = __NFUN_174__(Origin.Z, 1180.0000000);		
	}
	else
	{
		ZStart = __NFUN_174__(Origin.Z, 1180.0000000);
		ZFinish = __NFUN_174__(Origin.Z, 0.0000000);
	}
	Alpha = __NFUN_246__(__NFUN_172__(VerticalMoveTime, SWITCH_LEVEL_TIME), 0.0000000, 1.0000000);
	Z = __NFUN_248__(Alpha, ZStart, ZFinish);
	NewPos = Pawn.Location;
	NewPos.Z = Z;
	dlog(__NFUN_168__("setloc", string(NewPos)));
	Pawn.__NFUN_267__(NewPos);
	// End:0x185
	if(__NFUN_180__(Alpha, 1.0000000))
	{
		// End:0x153
		if(__NFUN_255__(NextStateName, 'None'))
		{
			LogAndGoto(NextStateName,, "PerformVerticalMove Tick Alpha = 1.f");			
		}
		else
		{
			LogAndGoto('Thinking',, "PerformVerticalMove Tick Alpha = 1.f");
		}
	}
	return;
}
