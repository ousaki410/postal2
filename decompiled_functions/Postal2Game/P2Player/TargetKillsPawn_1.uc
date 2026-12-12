Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerRadarTargetting.TargetKillsPawn'
function TargetKillsPawn()
{
	local @NULL KillMe;

	SetViewTarget(KillMe);
	bBehindView = true;
	RadarTargetState = 4;
	RadarTargetX = __NFUN_175__(__NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.1000000)), __NFUN_172__(0.1000000, float(2)));
	RadarTargetY = __NFUN_175__(__NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.3000000)), __NFUN_172__(0.3000000, float(2)));
	MyPawn.AmbientSound = none;
	__NFUN_113__('PlayerRadarTargetting', 'WatchPawnDie');
	return;
}
