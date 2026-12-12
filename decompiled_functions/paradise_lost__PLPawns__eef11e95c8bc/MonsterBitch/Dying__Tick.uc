Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.Dying.Tick'
event Tick()
{
	local float dt;

	// End:0x0D
	if(__NFUN_129__(bSmerpWhenKilled))
	{
		return;
	}
	global.Tick(dt);
	__NFUN_184__(VerticalMoveTime, dt);
	ZStart = SmerpToZStart;
	ZFinish = SmerpToZFinish;
	Alpha = __NFUN_246__(__NFUN_172__(VerticalMoveTime, SmerpTime), 0.0000000, 1.0000000);
	Z = __NFUN_248__(Alpha, ZStart, ZFinish);
	NewPos = Location;
	NewPos.Z = Z;
	__NFUN_267__(NewPos);
	// End:0xA9
	if(__NFUN_180__(Alpha, 1.0000000))
	{
		bSmerpWhenKilled = false;
	}
	return;
}
