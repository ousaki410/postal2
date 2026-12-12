Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DoKickingDamage'
simulated function DoKickingDamage()
{
	local @NULL HitPos;

	// End:0x2E
	if(__NFUN_119__(PersonController(Controller), none))
	{
		PersonController(Controller).DoKickingDamage(KickTarget, 100.0000000);
	}
	HitPos = Location;
	__NFUN_185__(HitPos.Z, CollisionHeight);
	userot = Vector(Rotation);
	userot.Z = 0.0000000;
	__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, float(100)), userot));
	HitMomentum.X = userot.X;
	HitMomentum.Y = userot.Y;
	HitMomentum.Z = 0.8000000;
	HitMomentum = __NFUN_212__(HitMomentum, float(50000));
	// End:0x106
	if(__NFUN_119__(KickTarget, none))
	{
		KickTarget.TakeDamage(8, self, KickTarget.Location, HitMomentum, Class'BaseFX.KickingDamage');		
	}
	else
	{
		HurtThings(HitPos, HitMomentum, 100.0000000, 8.0000000);
	}
	return;
}
