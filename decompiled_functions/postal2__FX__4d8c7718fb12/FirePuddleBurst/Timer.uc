Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddleBurst.Timer'
function Timer()
{
	local @NULL Loc;

	Loc = Location;
	__NFUN_184__(Loc.X, __NFUN_172__(Emitters[0].Acceleration.X, float(2)));
	__NFUN_184__(Loc.Y, __NFUN_172__(Emitters[0].Acceleration.Y, float(2)));
	__NFUN_184__(Loc.Z, Emitters[0].StartVelocityRange.Z.Min);
	__NFUN_278__(Class'FX.SmokePuddlePuff',,, Loc);
	return;
}
