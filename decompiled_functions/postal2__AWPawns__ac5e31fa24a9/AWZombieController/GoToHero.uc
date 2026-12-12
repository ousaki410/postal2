Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.GoToHero'
function GoToHero()
{
	local bool bPlayerOnly;

	// End:0x25
	if(__NFUN_132__(__NFUN_114__(Hero, none), __NFUN_176__(ZPawn.FloatTime, float(0))))
	{
		return;
	}
	// End:0x46
	if(__NFUN_130__(bPlayerOnly, __NFUN_129__(Hero.bPlayer)))
	{
		return;
	}
	// End:0x59
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('Thinking');
	Dist = __NFUN_225__(__NFUN_216__(Hero.Location, ZPawn.Location));
	// End:0xCF
	if(__NFUN_176__(Dist, float(350)))
	{
		// End:0xCC
		if(__NFUN_130__(__NFUN_129__(__NFUN_281__('LegMotionToTarget')), __NFUN_129__(__NFUN_281__('Standing'))))
		{
			StateChange = 1;
			GotoStateSave('Standing');
			return;
		}		
	}
	else
	{
		// End:0x10E
		if(__NFUN_129__(__NFUN_281__('RunToHero')))
		{
			StateChange = 1;
			SetEndGoal(Hero, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(300))));
			GotoStateSave('RunToHero');
			return;
		}
	}
	return;
}
