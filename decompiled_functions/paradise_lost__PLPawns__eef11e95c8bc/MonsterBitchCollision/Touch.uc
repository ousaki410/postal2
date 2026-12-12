Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchCollision.Touch'
singular event Touch()
{
	local @NULL Other;

	// End:0x1E9
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_129__(Other.bDeleteMe)), __NFUN_119__(MyPawn, none)), __NFUN_114__(MonsterBitchCollision(Other), none)), __NFUN_119__(Other, MyPawn)), __NFUN_114__(MonsterBitchGaryHeadOrbit(Other), none)))
	{
		// End:0xB4
		if(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Other.Owner, MyPawn)))
		{
			Projectile(Other).ProcessTouch(MyPawn, Other.Location);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(MyDamageType, MyPawn.InhaleEventDamageType), __NFUN_119__(Pawn(Other), none)), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
		{
			TriggerEvent(MyPawn.InhaleDudeEvent, self, MyPawn);			
		}
		else
		{
			// End:0x1E9
			if(__NFUN_151__(DamageDealt, 0))
			{
				Dir = __NFUN_226__(__NFUN_216__(Other.Location, MyPawn.Location));
				Momentum = __NFUN_213__(MomentumMag, Dir);
				Momentum.Z = __NFUN_186__(Momentum.Z);
				MyPawn.DamageThisActor(Other, DamageDealt, MyPawn, Location, Momentum, MyDamageType);
				__NFUN_264__(HitSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
				__NFUN_262__(true, false, false);
			}
		}
	}
	// End:0x217
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Touch(Other);
		MyPawn.StopBlockingPlayers();
	}
	return;
}
