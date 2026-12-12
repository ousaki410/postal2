Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.PostBeginPlay'
simulated function PostBeginPlay()
{
	SpawnTime = Level.TimeSeconds;
	super.PostBeginPlay();
	P2GameInfoSingle(Level.Game).BaseMod.ModifyAppearance(self);
	// End:0x384
	if(bStartupRandomization)
	{
		RandomizeAttribute(Psychic, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Champ, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Cajones, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Temper, 0.0800000, 1.0000000, 0.0000000);
		RandomizeAttribute(Glaucoma, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Twitch, 1.0000000, 1000.0000000, 0.0000000);
		RandomizeAttribute(TwitchFar, 1.0000000, 1000.0000000, 0.0000000);
		RandomizeAttribute(Rat, 0.1000000, 1.0000000, -1.0000000);
		RandomizeAttribute(Compassion, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(WarnPeople, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Conscience, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Beg, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(PainThreshold, 0.1000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Reactivity, 0.5000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Confidence, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Rebel, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Curiosity, 0.5000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Patience, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(WillDodge, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(WillKneel, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(WillUseCover, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Talkative, 0.0900000, 1.0000000, 0.0000000);
		RandomizeAttribute(Stomach, 0.1000000, 1.0000000, 0.0000000);
		RandomizeAttribute(SafeRangeMin, 1000.0000000, 100000.0000000, 0.0000000);
		RandomizeAttribute(VoicePitch, 0.2000000, 1.1500000, 0.8500000);
		RandomizeAttribute(DonutLove, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(Greed, 0.3000000, 1.0000000, 0.0000000);
		RandomizeAttribute(TalkWhileFighting, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(TalkBeforeFighting, 0.2000000, 1.0000000, 0.0000000);
		RandomizeAttribute(WeapChangeDist, __NFUN_171__(0.2000000, WeapChangeDist), 100000.0000000, 0.0000000);
		RandomizeAttribute(Fitness, 0.2000000, 1.0000000, 0.0000000);
		MaxMoneyToStart = __NFUN_167__(MaxMoneyToStart);
	}
	ClipFloat(Psychic, 1.0000000, 0.0000000);
	ClipFloat(Champ, 1.0000000, 0.0000000);
	ClipFloat(Cajones, 1.0000000, 0.0000000);
	ClipFloat(Temper, 1.0000000, 0.0000000);
	ClipFloat(Glaucoma, 1.0000000, 0.0000000);
	ClipFloat(Rat, 1.0000000, -1.0000000);
	ClipFloat(Compassion, 1.0000000, 0.0000000);
	ClipFloat(WarnPeople, 1.0000000, 0.0000000);
	ClipFloat(Conscience, 1.0000000, 0.0000000);
	ClipFloat(Beg, 1.0000000, 0.0000000);
	ClipFloat(PainThreshold, 1.0000000, 0.0000000);
	ClipFloat(Reactivity, 1.0000000, 0.0000000);
	ClipFloat(Confidence, 1.0000000, 0.0000000);
	ClipFloat(Rebel, 1.0000000, 0.0000000);
	ClipFloat(SafeRangeMin, 100000.0000000, 0.0000000);
	ClipFloat(Fitness, 1.0000000, 0.0000000);
	Health = int(HealthMax);
	SetMaxHealth(int(HealthMax));
	NonLethalHealth = HealthMax;
	Cowardice = __NFUN_175__(1.0000000, PainThreshold);
	SetMood(0, 1.0000000);
	BuildPatrolPath();
	bPlayerStarting = true;
	// End:0x55D
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		__NFUN_165__(P2GameInfo(Level.Game).PawnsActive);
	}
	// End:0x641
	if(__NFUN_130__(__NFUN_130__(bActorShadows, P2GameInfo(Level.Game).bPlayerShadows), __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		// End:0x641
		if(P2GameInfo(Level.Game).bSimpleShadows)
		{
			PlayerShadow = __NFUN_278__(Class'Postal2Game.P2ShadowProjector', self, 'None', Location);
			PlayerShadow.ShadowActor = self;
			PlayerShadow.LightDirection = __NFUN_226__(vect(1.0000000, 1.0000000, 3.0000000));
			PlayerShadow.LightDistance = 320.0000000;
			PlayerShadow.MaxTraceDistance = 350;
			PlayerShadow.InitShadow();
		}
	}
	return;
}
