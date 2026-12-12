Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.MadCowController.PreCharge.SetupCharge'
function SetupCharge()
{
	local @NULL usept;

	usept = __NFUN_215__(__NFUN_213__(float(2000), Vector(MyPawn.Rotation)), MyPawn.Location);
	HitActor = MyPawn.__NFUN_277__(HitLoc, HitNormal, ChargeTarget.Location, MyPawn.Location, true);
	// End:0xAD
	if(__NFUN_132__(__NFUN_114__(HitActor, ChargeTarget), __NFUN_114__(HitActor, none)))
	{
		SetEndPoint(usept, 70.0000000);
		SetNextState('FinishCharge');
		GotoStateSave('Charging');		
	}
	else
	{
		GotoStateSave('ThinkAngry', 'RunAround');
	}
	return;
}
