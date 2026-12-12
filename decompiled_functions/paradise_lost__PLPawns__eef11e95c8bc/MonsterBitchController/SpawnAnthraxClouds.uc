Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpawnAnthraxClouds'
function SpawnAnthraxClouds()
{
	local @NULL usecoords;

	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	userot = MyGas.Rotation;
	userot.Yaw = MyPawn.Rotation.Yaw;
	TraceEnd = __NFUN_215__(TraceStart, __NFUN_212__(Vector(userot), GasRange));
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Tracing", string(TraceStart)), "to"), string(TraceEnd)), "for gas attack"));
	// End:0x12A
	foreach __NFUN_309__(Class'Engine.Actor', Other, HitLocation, HitNormal, TraceEnd, TraceStart)
	{
		// End:0x129
		if(Other.bWorldGeometry)
		{
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("Hit world geometry actor", string(Other)), "at"), string(HitLocation)));
			bHitWorld = true;
			// End:0x12A
			break;
		}		
	}	
	// End:0x17C
	if(__NFUN_129__(bHitWorld))
	{
		dlog(__NFUN_168__("No hit actor, spawn gas cloud at trace end", string(TraceEnd)));
		HitLocation = TraceEnd;
	}
	usedist = __NFUN_225__(__NFUN_216__(HitLocation, TraceStart));
	usedist = __NFUN_225__(__NFUN_216__(HitLocation, TraceStart));
	J0x1A4:

	// End:0x1F1 [Loop If]
	if(__NFUN_177__(usedist, float(0)))
	{
		GasLocation = __NFUN_215__(TraceStart, __NFUN_212__(__NFUN_226__(__NFUN_216__(TraceEnd, TraceStart)), usedist));
		__NFUN_278__(GasCloudClass, self,, GasLocation);
		__NFUN_185__(usedist, GasDist);
		// [Loop Continue]
		goto J0x1A4;
	}
	return;
}
