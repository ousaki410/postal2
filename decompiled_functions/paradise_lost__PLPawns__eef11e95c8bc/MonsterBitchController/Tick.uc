Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.Tick'
event Tick()
{
	local float dt;

	super.Tick(dt);
	Pawn.__NFUN_3970__(0);
	// End:0x62
	if(__NFUN_119__(Dude, none))
	{
		DesiredRotation = Rotator(__NFUN_216__(Dude.Location, MyPawn.Location));
		DesiredRotation.Roll = 0;
		DesiredRotation.Pitch = 0;
	}
	DesiredRotation = Normalize(DesiredRotation);
	// End:0x1D8
	if(__NFUN_130__(bShouldRotate, __NFUN_203__(Rotation, DesiredRotation)))
	{
		DiffRot = Normalize(__NFUN_317__(DesiredRotation, Rotation));
		DiffRot.Yaw = int(__NFUN_246__(float(DiffRot.Yaw), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Yaw)), dt), __NFUN_171__(float(Pawn.RotationRate.Yaw), dt)));
		DiffRot.Roll = int(__NFUN_246__(float(DiffRot.Roll), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Roll)), dt), __NFUN_171__(float(Pawn.RotationRate.Roll), dt)));
		DiffRot.Pitch = int(__NFUN_246__(float(DiffRot.Pitch), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Pitch)), dt), __NFUN_171__(float(Pawn.RotationRate.Pitch), dt)));
		NewRotation = __NFUN_316__(Normalize(Pawn.Rotation), DiffRot);
		Pawn.__NFUN_299__(NewRotation);
	}
	i = 0;
	J0x1DF:

	// End:0x502 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x292
		if(CaughtActors[i].bLost)
		{
			__NFUN_185__(CaughtActors[i].CaughtTime, dt);
			dlog(__NFUN_168__(__NFUN_168__(string(CaughtActors[i].Actor), "caught time -dT "), string(CaughtActors[i].CaughtTime)));
			// End:0x28F
			if(__NFUN_178__(CaughtActors[i].CaughtTime, float(0)))
			{
				RemoveSnaggedActor(CaughtActors[i].Actor);
				__NFUN_166__(i);
			}
			// [Explicit Continue]
			goto J0x4F8;
		}
		__NFUN_184__(CaughtActors[i].CaughtTime, dt);
		dlog(__NFUN_168__(__NFUN_168__(string(CaughtActors[i].Actor), "caught time +dT "), string(CaughtActors[i].CaughtTime)));
		// End:0x38F
		if(__NFUN_130__(__NFUN_119__(Pawn(CaughtActors[i].Actor), none), __NFUN_130__(__NFUN_176__(CaughtActors[i].CaughtTime, CaughtActorDragTime), __NFUN_154__(int(CaughtActors[i].Actor.Physics), int(1)))))
		{
			addvel = __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(InhaleOrigin, CaughtActors[i].Actor.Location)), CaughtActorDragAccel), dt);
			addvel.Z = 0.0000000;			
		}
		else
		{
			addvel = __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(InhaleOrigin, CaughtActors[i].Actor.Location)), CaughtActorFlyAccel), dt);
			// End:0x40E
			if(__NFUN_119__(Pawn(CaughtActors[i].Actor), none))
			{
				__NFUN_224__(addvel, __NFUN_212__(__NFUN_212__(Pawn.PhysicsVolume.Gravity, dt), float(6)));				
			}
			else
			{
				__NFUN_224__(addvel, __NFUN_212__(__NFUN_212__(Pawn.PhysicsVolume.Gravity, dt), float(2)));
			}
		}
		// End:0x47B
		if(__NFUN_119__(Pawn(CaughtActors[i].Actor), none))
		{
			Pawn(CaughtActors[i].Actor).AddVelocity(addvel);
			// [Explicit Continue]
			goto J0x4F8;
		}
		__NFUN_223__(CaughtActors[i].Actor.Velocity, addvel);
		NewLocation = __NFUN_215__(CaughtActors[i].Actor.Location, __NFUN_212__(CaughtActors[i].Actor.Velocity, dt));
		CaughtActors[i].Actor.__NFUN_267__(NewLocation);
		J0x4F8:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1DF;
	}
	return;
}
