Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.KActorExplodable.CalcExplosionPhysics'
function CalcExplosionPhysics()
{
	local @NULL HitLocation;

	HitLocation = Location;
	__NFUN_184__(HitLocation.X, __NFUN_175__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), CollisionRadius), CollisionRadius));
	__NFUN_184__(HitLocation.Y, __NFUN_175__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), CollisionRadius), CollisionRadius));
	__NFUN_185__(HitLocation.Z, CollisionRadius);
	expm = __NFUN_171__(ExplosionMag, ExplodeDirectionRandom);
	exph = __NFUN_172__(expm, float(2));
	Momentum.Z = __NFUN_171__(__NFUN_195__(), expm);
	Momentum.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), expm), exph);
	Momentum.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), expm), exph);
	Momentum = __NFUN_215__(Momentum, __NFUN_213__(ExplosionMag, __NFUN_226__(ExplodeDirection)));
	return;
}
