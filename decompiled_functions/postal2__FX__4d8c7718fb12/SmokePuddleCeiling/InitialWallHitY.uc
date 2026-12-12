Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokePuddleCeiling.InitialWallHitY'
function InitialWallHitY()
{
	local float Y;

	// End:0x50
	if(__NFUN_177__(Y, float(0)))
	{
		Emitters[0].StartLocationRange.Y.Max = 0.0000000;
		Emitters[0].StartVelocityRange.Y.Max = 0.0000000;		
	}
	else
	{
		Emitters[0].StartLocationRange.Y.Min = 0.0000000;
		Emitters[0].StartVelocityRange.Y.Min = 0.0000000;
	}
	return;
}
