Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.Fading.Tick'
simulated function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Emitters[0].StartSizeRange.X.Max, __NFUN_171__(__NFUN_171__(float(2), SizeChange), DeltaTime));
	__NFUN_184__(Emitters[0].StartSizeRange.X.Min, __NFUN_171__(SizeChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].InitialParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	__NFUN_184__(Emitters[0].ParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	// End:0x118
	if(__NFUN_130__(__NFUN_119__(P2Pawn(MyPawn), none), __NFUN_129__(P2Pawn(MyPawn).bPlayer)))
	{
		global.Tick(DeltaTime);
	}
	return;
}
