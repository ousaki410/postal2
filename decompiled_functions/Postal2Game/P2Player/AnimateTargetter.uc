Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerRadarTargetting.AnimateTargetter'
function AnimateTargetter()
{
	local float DeltaTime;

	__NFUN_185__(RadarTargetAnimTime, DeltaTime);
	// End:0x2B
	if(__NFUN_176__(RadarTargetAnimTime, float(0)))
	{
		__NFUN_184__(RadarTargetAnimTime, __NFUN_171__(0.5000000, float(2)));
	}
	return;
}
