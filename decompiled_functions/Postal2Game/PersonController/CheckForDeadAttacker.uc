Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckForDeadAttacker'
function CheckForDeadAttacker()
{
	local byte StateChange;

	// End:0x95
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
	{
		// End:0x43
		if(__NFUN_119__(Focus, none))
		{
			FocalPoint = Attacker.Location;			
		}
		else
		{
			FocalPoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(MyPawn.CollisionRadius, Vector(MyPawn.Rotation)));
		}
		SetAttacker(none);
		Enemy = none;
		DecideNextState();
		StateChange = 1;
	}
	return;
}
