Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.PawnKilledByDude'
function PawnKilledByDude()
{
	local @NULL Victim;

	bValid = true;
	i = 0;
	J0x0F:

	// End:0x46 [Loop If]
	if(__NFUN_150__(i, InvalidDudeKills.Length))
	{
		// End:0x3C
		if(__NFUN_114__(DamageType, InvalidDudeKills[i]))
		{
			bValid = false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	// End:0x21A
	if(bValid)
	{
		// End:0x6D
		if(Victim.__NFUN_303__('ElephantPawn'))
		{
			__NFUN_165__(ElephantsKilled);			
		}
		else
		{
			// End:0x8B
			if(Victim.__NFUN_303__('CatPawn'))
			{
				__NFUN_165__(CatsKilled);				
			}
			else
			{
				// End:0xA9
				if(Victim.__NFUN_303__('DogPawn'))
				{
					__NFUN_165__(DogsKilled);					
				}
				else
				{
					// End:0x1C3
					if(Victim.__NFUN_303__('PersonPawn'))
					{
						// End:0xDB
						if(Victim.__NFUN_303__('AWZombie'))
						{
							__NFUN_165__(ZombiesKilledOverall);							
						}
						else
						{
							__NFUN_165__(PeopleKilled);
						}
						// End:0x113
						if(__NFUN_132__(Victim.__NFUN_303__('Fanatics'), Victim.__NFUN_303__('AWFanatics')))
						{
							__NFUN_165__(FanaticsKilled);
						}
						// End:0x144
						if(__NFUN_132__(Victim.__NFUN_303__('Military'), Victim.__NFUN_303__('AWMilitary')))
						{
							__NFUN_165__(ArmyKilled);
						}
						// End:0x15F
						if(Victim.__NFUN_303__('Police'))
						{
							__NFUN_165__(CopsKilled);
						}
						// End:0x188
						if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')))
						{
							__NFUN_165__(PeopleRoasted);
						}
						// End:0x1C3
						if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ChainSawDamage'), __NFUN_258__(DamageType, Class'BaseFX.ChainSawBodyDamage')), __NFUN_258__(DamageType, Class'BaseFX.ChainSawCuttingDamage')))
						{
							__NFUN_165__(ChainsawKills);
						}
					}
				}
			}
		}
		// End:0x21A
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bShovelEndingDQ), __NFUN_119__(DamageType, Class'BaseFX.ShovelDamage')), __NFUN_119__(DamageType, Class'BaseFX.CuttingDamageShovel')), __NFUN_119__(DamageType, Class'BaseFX.MacheteDamageShovel')), __NFUN_119__(DamageType, Class'BaseFX.BodyDamageShovel')))
		{
			bShovelEndingDQ = true;
		}
	}
	return;
}
