Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.TakeCrap.LeaveTurd'
function LeaveTurd()
{
	local @NULL turd;

	pos = __NFUN_216__(__NFUN_212__(__NFUN_212__(__NFUN_252__(), MyPawn.CollisionRadius), 0.7500000), __NFUN_212__(__NFUN_226__(Vector(MyPawn.Rotation)), MyPawn.CollisionRadius));
	pos.Z = 0.0000000;
	pos = __NFUN_215__(pos, MyPawn.Location);
	__NFUN_185__(pos.Z, __NFUN_171__(float(2), MyPawn.CollisionHeight));
	HitActor = __NFUN_277__(HitLocation, HitNormal, pos, MyPawn.Location, true);
	// End:0x19A
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		__NFUN_184__(HitLocation.Z, float(2));
		turd = __NFUN_278__(Class'FPSGame.AnimNotifyActor',,, HitLocation);
		// End:0x19A
		if(__NFUN_119__(turd, none))
		{
			turd.SetDrawType(8);
			turd.SetStaticMesh(turdmesh);
			turd.SetDrawScale(__NFUN_174__(1.0000000, __NFUN_172__(__NFUN_195__(), float(4))));
			turd.LifeSpan = 1000.0000000;
			Rot = turd.Rotation;
			__NFUN_161__(Rot.Yaw, __NFUN_167__(65535));
			turd.__NFUN_299__(Rot);
			__NFUN_166__(CrapCount);
		}
	}
	return;
}
