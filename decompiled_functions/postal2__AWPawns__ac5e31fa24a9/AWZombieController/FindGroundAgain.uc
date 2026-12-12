Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.FindGroundAgain'
function FindGroundAgain()
{
	local byte StateChange;

	endpt = ZPawn.Location;
	__NFUN_185__(endpt.Z, float(1000));
	HitActor = ZPawn.__NFUN_277__(HitLocation, HitNormal, endpt, ZPawn.Location, true);
	__NFUN_185__(HitLocation.Z, float(0));
	// End:0xFD
	if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_177__(__NFUN_175__(ZPawn.Location.Z, HitLocation.Z), float(130))))
	{
		StateChange = 1;
		// End:0xD2
		if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(Attacker.bDeleteMe)))
		{
			SetNextState('AttackTarget');			
		}
		else
		{
			SetNextState('Thinking', 'DecideNow');
		}
		SetEndPoint(HitLocation, 30.0000000);
		GotoStateSave('WalkToTarget');
	}
	return;
}
