Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.StartRadarTarget'
function StartRadarTarget()
{
	local bool ReturnValue;

	// End:0x9D
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Pawn.Health, 0), __NFUN_154__(int(Pawn.Physics), int(1))), __NFUN_154__(int(RadarState), int(3))), __NFUN_154__(int(RadarTargetState), int(0))), __NFUN_114__(InterestPawn, none)))
	{
		RadarTargetX = 0.0000000;
		RadarTargetY = 0.0000000;
		RadarTargetState = 2;
		RadarTargetTimer = 10.0000000;
		RadarTargetAnimTime = 0.5000000;
		__NFUN_113__('PlayerRadarTargetting');
		return true;
	}
	return false;
	return;
}
