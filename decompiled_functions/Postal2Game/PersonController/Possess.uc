Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.Possess'
function Possess()
{
	local @NULL aPawn;

	super.Possess(aPawn);
	MyPawn = P2MoCapPawn(Pawn);
	// End:0x45
	if(__NFUN_114__(MyPawn, none))
	{
		PrintStateError("Possess: MyPawn is None");
	}
	MyPawn.SetMovementPhysics();
	// End:0x7B
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		MyPawn.__NFUN_3970__(2);
	}
	MyNextLabel = 'Begin';
	OldEndPoint = MyPawn.Location;
	UseReactivity = MyPawn.Reactivity;
	UsePatience = MyPawn.Patience;
	PersonalSpace = __NFUN_174__(__NFUN_171__(1.5000000, MyPawn.CollisionRadius), float(__NFUN_167__(int(__NFUN_171__(float(2), MyPawn.CollisionRadius)))));
	GenSafeRangeMin();
	MyPawn.AddDefaultInventory();
	P2GameInfoSingle(Level.Game).BaseMod.ModifyNPC(Pawn);
	Hero = FPSPawn(FindActorByTag(MyPawn.HeroTag));
	// End:0x3DF
	if(__NFUN_129__(MyPawn.bInitialDifficulty))
	{
		MyPawn.bInitialDifficulty = true;
		// End:0x1C3
		if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
		{
			MyPawn.Glaucoma = __NFUN_171__(0.8500000, MyPawn.Glaucoma);
		}
		gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
		diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
		// End:0x3DF
		if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_181__(diffoffset, float(0))))
		{
			__NFUN_184__(MyPawn.HealthMax, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.HealthMax), 0.0100000));
			__NFUN_184__(MyPawn.DamageMult, __NFUN_171__(diffoffset, 0.2000000));
			__NFUN_184__(MyPawn.Twitch, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.Twitch), -0.1500000));
			__NFUN_184__(MyPawn.TwitchFar, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.TwitchFar), -0.1000000));
			__NFUN_184__(MyPawn.WillDodge, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.WillDodge), 0.1000000));
			__NFUN_184__(MyPawn.WillUseCover, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.WillUseCover), 0.1000000));
			__NFUN_184__(MyPawn.Glaucoma, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.Glaucoma), -0.1000000));
			__NFUN_184__(MyPawn.Champ, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.Champ), 0.1000000));
			// End:0x3DF
			if(__NFUN_177__(diffoffset, float(0)))
			{
				__NFUN_184__(MyPawn.PainThreshold, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.PainThreshold), 0.2000000));
				__NFUN_184__(MyPawn.Cajones, __NFUN_171__(__NFUN_171__(diffoffset, MyPawn.Cajones), 0.3000000));
			}
		}
	}
	return;
}
