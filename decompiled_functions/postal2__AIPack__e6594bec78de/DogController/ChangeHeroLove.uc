Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.ChangeHeroLove'
function ChangeHeroLove()
{
	local int loveinc;

	// End:0x181
	if(__NFUN_155__(HeroLove, 130))
	{
		OldLove = HeroLove;
		OldType = Catchup;
		__NFUN_161__(HeroLove, loveinc);
		// End:0x65
		if(__NFUN_130__(__NFUN_130__(__NFUN_150__(OldLove, 0), __NFUN_153__(HeroLove, 0)), __NFUN_114__(Attacker, Hero)))
		{
			SetAttacker(none);
			PlayerAttackedMe = none;
		}
		// End:0x8A
		if(__NFUN_152__(HeroLove, 0))
		{
			// End:0x87
			if(__NFUN_119__(Attacker, Hero))
			{
				bBotherHeroForLove = true;
			}			
		}
		else
		{
			// End:0xED
			if(__NFUN_151__(HeroLove, 0))
			{
				// End:0xED
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					PlayerController(Hero.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Hero.Controller), 'DogHelper');
				}
			}
			// End:0x10B
			if(__NFUN_151__(loveinc, 0))
			{
				Catchup = 2;
				bBotherHeroForLove = false;				
			}
			else
			{
				// End:0x122
				if(__NFUN_152__(HeroLove, 8))
				{
					Catchup = 0;					
				}
				else
				{
					// End:0x139
					if(__NFUN_152__(HeroLove, 20))
					{
						Catchup = 1;						
					}
					else
					{
						Catchup = 2;
					}
				}
			}
			// End:0x15C
			if(__NFUN_150__(int(Catchup), int(OldType)))
			{
				bBotherHeroForLove = true;
			}
			// End:0x173
			if(__NFUN_153__(HeroLove, 130))
			{
				HeroLove = 130;				
			}
			else
			{
				__NFUN_280__(float(timeseg), false);
			}
		}		
	}
	else
	{
		__NFUN_280__(float(timeseg), false);
	}
	return;
}
