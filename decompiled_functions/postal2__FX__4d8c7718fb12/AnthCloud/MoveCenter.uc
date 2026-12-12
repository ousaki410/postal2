Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthCloud.MoveCenter'
function MoveCenter()
{
	local float DeltaTime;

	__NFUN_223__(Velocity, __NFUN_212__(MainAcc, DeltaTime));
	__NFUN_267__(__NFUN_215__(Location, __NFUN_212__(Velocity, DeltaTime)));
	CollisionLocation = Location;
	CapVel(Velocity.X, VelocityMax.X);
	CapVel(Velocity.Y, VelocityMax.Y);
	CapVel(Velocity.Z, VelocityMax.Z);
	return;
}
