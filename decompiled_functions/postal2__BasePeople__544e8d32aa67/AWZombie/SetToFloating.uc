Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.SetToFloating'
function SetToFloating()
{
	local @NULL usedude;

	bFloating = true;
	Controller = __NFUN_278__(ControllerClass);
	Controller.Possess(self);
	DissociateHead(true);
	bMissingBottomHalf = true;
	BoneArr[4] = 0;
	BoneArr[6] = 0;
	RemoveLimbsAfterLoad(self);
	bMissingLimbs = true;
	bMissingLegParts = true;
	__NFUN_283__(CrouchRadius, CrouchHeight);
	// End:0x89
	if(__NFUN_176__(ChargeFreq, default.ChargeFreq))
	{
		ChargeFreq = default.ChargeFreq;
	}
	// End:0xA3
	if(__NFUN_176__(VomitFreq, default.VomitFreq))
	{
		VomitFreq = default.VomitFreq;
	}
	ChangeAnimation();
	__NFUN_264__(ZapSound, 1, 1.0000000,, 1000.0000000);
	// End:0xE5
	foreach __NFUN_313__(Class'BasePeople.AWDude', makerdude)
	{
		// End:0xE4
		if(__NFUN_119__(makerdude, none))
		{
			usedude = makerdude;
		}		
	}	
	StartFloatTime();
	LambController(Controller).HookHero(usedude);
	GenAnimSpeed = 1.8000000;
	TakeStrengthFromHero(true);
	__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ZombiesResurrected);
	P2GameInfoSingle(Level.Game).Tunneling = __NFUN_146__(__NFUN_146__(18, __NFUN_167__(18)), 1);
	// End:0x1BE
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		PlayerController(usedude.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(usedude.Controller), 'Resurrection');
	}
	__NFUN_113__('FloatingAlive');
	return;
}
