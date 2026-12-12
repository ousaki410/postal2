Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BanditLeader.PostBeginPlay'
simulated event PostBeginPlay()
{
	local @NULL S;

	super(AWPerson).PostBeginPlay();
	diff = int(P2GameInfo(Level.Game).GetGameDifficulty());
	// End:0x45
	if(__NFUN_150__(diff, 4))
	{
		HealthBarText = HealthBarText_Easy;		
	}
	else
	{
		// End:0x5F
		if(__NFUN_150__(diff, 6))
		{
			HealthBarText = HealthBarText_Moderate;			
		}
		else
		{
			// End:0x79
			if(__NFUN_150__(diff, 8))
			{
				HealthBarText = HealthBarText_Hard;				
			}
			else
			{
				// End:0x90
				if(__NFUN_152__(diff, 10))
				{
					HealthBarText = HealthBarText_Badass;
				}
			}
		}
	}
	// End:0xBB
	if(P2GameInfo(Level.Game).InLiebermode())
	{
		HealthBarText = HealthBarText_Wuss;
	}
	// End:0x108
	if(__NFUN_132__(P2GameInfo(Level.Game).InHestonmode(), P2GameInfo(Level.Game).InNightmareMode()))
	{
		HealthBarText = HealthBarText_SuperBadass;
	}
	// End:0x133
	if(P2GameInfoSingle(Level.Game).InImpossibleMode())
	{
		HealthBarText = HealthBarText_Impossible;
	}
	// End:0x1E3
	foreach __NFUN_304__(Class'FPSGame.ScriptedSequence', S)
	{
		i = 0;
		J0x14A:

		// End:0x1E2 [Loop If]
		if(__NFUN_150__(i, S.Actions.Length))
		{
			// End:0x1D8
			if(__NFUN_130__(__NFUN_119__(ACTION_EnemyHealth(S.Actions[i]), none), __NFUN_122__(ACTION_EnemyHealth(S.Actions[i]).HealthBarText, TwoEarsHealthText)))
			{
				ACTION_EnemyHealth(S.Actions[i]).HealthBarText = HealthBarText;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x14A;
		}		
	}	
	return;
}
