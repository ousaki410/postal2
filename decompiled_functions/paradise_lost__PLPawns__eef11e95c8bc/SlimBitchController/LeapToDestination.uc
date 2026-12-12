Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.LeapToDestination'
function LeapToDestination()
{
	local float LeapSpeed;

	LeapTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(Pawn.Location, LeapDestination, LeapSpeed, vect(0.0000000, 0.0000000, 0.0000000), 0, Pawn.PhysicsVolume.Gravity.Z,, bUseHigherArc);
	Pawn.AirSpeed = __NFUN_171__(LeapSpeed, float(2));
	Pawn.__NFUN_3970__(2);
	Pawn.Velocity = __NFUN_212__(Vector(LeapTrajectory), LeapSpeed);
	return;
}
