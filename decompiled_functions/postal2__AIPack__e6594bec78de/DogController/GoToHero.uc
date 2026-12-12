Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.GoToHero'
function GoToHero()
{
	local bool bPlayerOnly;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(Hero, none), __NFUN_150__(HeroLove, 0)))
	{
		return;
	}
	// End:0x3B
	if(__NFUN_130__(bPlayerOnly, __NFUN_129__(Hero.bPlayer)))
	{
		return;
	}
	// End:0x61
	if(bBotherHeroForLove)
	{
		bBotherHeroForLove = false;
		GotoStateSave('BotherHero');
		StateChange = 1;
		return;
	}
	// End:0x74
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('DisperseAroundHero');
	Dist = __NFUN_225__(__NFUN_216__(Hero.Location, MyPawn.Location));
	// End:0xFE
	if(__NFUN_176__(Dist, float(450)))
	{
		// End:0xFB
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_281__('LegMotionToTarget')), __NFUN_129__(__NFUN_281__('Standing'))), __NFUN_129__(__NFUN_281__('Sitting'))))
		{
			StateChange = 1;
			GotoStateSave('Thinking', 'HangAround');
			return;
		}		
	}
	else
	{
		switch(Catchup)
		{
			// End:0x14A
			case 2:
				// End:0x147
				if(__NFUN_129__(__NFUN_281__('RunToHero')))
				{
					StateChange = 1;
					SetEndGoal(Hero, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(400))));
					GotoStateSave('RunToHero');
				}
				// End:0x1D7
				break;
			// End:0x18F
			case 1:
				// End:0x18C
				if(__NFUN_129__(__NFUN_281__('TrotToHero')))
				{
					StateChange = 1;
					SetEndGoal(Hero, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(400))));
					GotoStateSave('TrotToHero');
				}
				// End:0x1D7
				break;
			// End:0x1D4
			case 0:
				// End:0x1D1
				if(__NFUN_129__(__NFUN_281__('WalkToHero')))
				{
					StateChange = 1;
					SetEndGoal(Hero, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(400))));
					GotoStateSave('WalkToHero');
				}
				// End:0x1D7
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	return;
}
