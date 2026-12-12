Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x14C
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0x2F
		if(__NFUN_114__(MyPawn, none))
		{
			__NFUN_113__('WaitAfterFade');
			ClientGotoState('WaitAfterFade');
			return;
		}
		__NFUN_267__(__NFUN_215__(MyPawn.Location, __NFUN_214__(MyPawn.Velocity, float(12))));
		super.Tick(DeltaTime);
		__NFUN_184__(PawnDamagePortion, __NFUN_171__(DeltaTime, Damage));
		// End:0xBA
		if(__NFUN_119__(P2Pawn(MyPawn), none))
		{
			// End:0xB7
			if(__NFUN_151__(int(__NFUN_171__(float(int(PawnDamagePortion)), P2Pawn(MyPawn).TakesOnFireDamage)), 0))
			{
				usedamage = int(PawnDamagePortion);
			}			
		}
		else
		{
			usedamage = int(PawnDamagePortion);
		}
		// End:0x11B
		if(__NFUN_151__(usedamage, 0))
		{
			useinst = Instigator;
			MyPawn.TakeDamage(usedamage, useinst, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.OnFireDamage');
			__NFUN_185__(PawnDamagePortion, float(usedamage));
		}
		// End:0x14C
		if(__NFUN_130__(__NFUN_152__(MyPawn.Health, 0), __NFUN_129__(bAlreadyDead)))
		{
			__NFUN_113__('Fading');
			__NFUN_278__(Class'BaseFX.FireEmitterTalk', self);
		}
	}
	return;
}
