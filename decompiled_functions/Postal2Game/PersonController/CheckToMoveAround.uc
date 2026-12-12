Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckToMoveAround'
function CheckToMoveAround()
{
	local bool bForce;

	PerformStrategicMoves(bForce,, StateChange);
	// End:0x4F
	if(__NFUN_154__(int(StateChange), 0))
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_155__(int(SafePointStatus), 0), __NFUN_178__(__NFUN_195__(), MyPawn.WillUseCover)))
		{
			RunToSafePoint(float(__NFUN_167__(3)));
		}
	}
	return;
}
