Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.WayIsClear'
function WayIsClear()
{
	local bool ReturnValue;

	HitActor = __NFUN_277__(HitLocation, HitNormal, BackPoint, FrontPoint, true);
	// End:0x4E
	if(__NFUN_132__(__NFUN_114__(P2Pawn(HitActor), none), __NFUN_152__(P2Pawn(HitActor).Health, 0)))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
