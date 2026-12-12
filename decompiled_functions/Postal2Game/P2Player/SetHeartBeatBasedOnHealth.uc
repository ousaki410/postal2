Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SetHeartBeatBasedOnHealth'
function SetHeartBeatBasedOnHealth()
{
	local float Pct;

	Pct = __NFUN_175__(1.0000000, __NFUN_172__(float(MyPawn.Health), MyPawn.HealthMax));
	// End:0x47
	if(__NFUN_176__(Pct, 0.0000000))
	{
		Pct = 0.0000000;
	}
	HeartBeatSpeed = __NFUN_174__(__NFUN_171__(HeartBeatSpeedAdd, Pct), default.HeartBeatSpeed);
	return;
}
