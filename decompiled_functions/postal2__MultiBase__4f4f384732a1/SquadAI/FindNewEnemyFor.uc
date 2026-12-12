Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.FindNewEnemyFor'
function FindNewEnemyFor()
{
	local @NULL B;

	// End:0x16
	if(__NFUN_114__(B.Pawn, none))
	{
		return true;
	}
	BestEnemy = B.Enemy;
	OldEnemy = B.Enemy;
	// End:0xCF
	if(__NFUN_119__(BestEnemy, none))
	{
		// End:0x8D
		if(__NFUN_132__(__NFUN_150__(BestEnemy.Health, 0), __NFUN_114__(BestEnemy.Controller, none)))
		{
			B.Enemy = none;
			BestEnemy = none;			
		}
		else
		{
			// End:0xB3
			if(__NFUN_177__(ModifyThreat(0.0000000, BestEnemy, bSeeEnemy, B), float(5)))
			{
				return false;
			}
			BestThreat = AssessThreat(B, BestEnemy, bSeeEnemy);
		}
	}
	i = 0;
	J0xD6:

	// End:0x287 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x270
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Enemies[i], none), __NFUN_151__(Enemies[i].Health, 0)), __NFUN_119__(Enemies[i].Controller, none)))
		{
			// End:0x184
			if(__NFUN_114__(BestEnemy, none))
			{
				BestEnemy = Enemies[i];
				bSeeEnemy = B.__NFUN_533__(Enemies[i]);
				BestThreat = AssessThreat(B, BestEnemy, bSeeEnemy);				
			}
			else
			{
				// End:0x26D
				if(__NFUN_119__(Enemies[i], BestEnemy))
				{
					// End:0x1F5
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Enemies[i].Location, B.Pawn.Location)), float(1500)))
					{
						bSeeNew = B.__NFUN_514__(Enemies[i]);						
					}
					else
					{
						bSeeNew = B.__NFUN_533__(Enemies[i]);
					}
					NewThreat = AssessThreat(B, Enemies[i], bSeeNew);
					// End:0x26D
					if(__NFUN_177__(NewThreat, BestThreat))
					{
						BestEnemy = Enemies[i];
						BestThreat = NewThreat;
						bSeeEnemy = bSeeNew;
					}
				}
			}
			// [Explicit Continue]
			goto J0x27D;
		}
		Enemies[i] = none;
		J0x27D:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xD6;
	}
	B.Enemy = BestEnemy;
	// End:0x2E0
	if(__NFUN_130__(__NFUN_119__(B.Enemy, OldEnemy), __NFUN_119__(B.Enemy, none)))
	{
		B.EnemyChanged(bSeeEnemy);
		return true;
	}
	return false;
	return;
}
