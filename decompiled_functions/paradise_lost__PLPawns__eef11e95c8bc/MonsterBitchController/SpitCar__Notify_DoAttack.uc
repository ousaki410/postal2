Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpitCar.Notify_DoAttack'
function Notify_DoAttack()
{
	local @NULL Car;

	global.Notify_DoAttack();
	MaybeSpitPowerup();
	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	Car = __NFUN_278__(Spit_Car_Class,,, TraceStart, __NFUN_320__(true));
	Car.bReadyForImpact = true;
	Car.KWake();
	userot = MyPawn.GetBoneRotation('mouf', 1);
	UseNormal = Vector(userot);
	UseNormal.Z = __NFUN_226__(__NFUN_216__(Dude.Location, TraceStart)).Z;
	Impulse = __NFUN_212__(UseNormal, Spit_Car_Speed);
	__NFUN_182__(Impulse.Z, -0.1000000);
	Car.KAddImpulse(Impulse, Car.Location);
	return;
}
