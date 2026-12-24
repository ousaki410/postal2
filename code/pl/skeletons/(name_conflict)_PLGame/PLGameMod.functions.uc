// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLGameMod.GameInfoIsNowValid

function GameInfoIsNowValid()
	{
		local @NULL Z;

		// End:0x20
		foreach __NFUN_313__(Class'PLPawns.PLZombieController', Z)
		{
			Z.GameInfoIsNowValid();			
		}		
		// End:0x41
		foreach __NFUN_313__(Class'PLPawns.Colemen', C)
		{
			C.GameInfoIsNowValid();			
		}		
		// End:0x62
		foreach __NFUN_313__(Class'PLPawns.PLFanatics', f)
		{
			f.GameInfoIsNowValid();			
		}		
		// End:0x83
		foreach __NFUN_313__(Class'PLPawns.PLKumquat', k)
		{
			k.GameInfoIsNowValid();			
		}		
		// End:0xA4
		foreach __NFUN_313__(Class'PLPawns.PLPostalBabe', B)
		{
			B.GameInfoIsNowValid();			
		}		
		// End:0xC5
		foreach __NFUN_313__(Class'PLPawns.PLRWSFollower', R)
		{
			R.GameInfoIsNowValid();			
		}		
		// End:0xE6
		foreach __NFUN_313__(Class'PLPawns.PLRWSStaff', S)
		{
			S.GameInfoIsNowValid();			
		}		
		super.GameInfoIsNowValid();
		return;
	}
