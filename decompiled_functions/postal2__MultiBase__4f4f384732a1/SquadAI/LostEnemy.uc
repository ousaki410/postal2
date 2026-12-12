Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.LostEnemy'
function LostEnemy()
{
	local @NULL B;

	// End:0x6E
	if(__NFUN_132__(__NFUN_152__(B.Enemy.Health, 0), __NFUN_114__(B.Enemy.Controller, none)))
	{
		B.Enemy = none;
		RemoveEnemy(B.Enemy);
		FindNewEnemyFor(B, false);
		return true;
	}
	// End:0x87
	if(MustKeepEnemy(B.Enemy))
	{
		return false;
	}
	Lost = B.Enemy;
	B.Enemy = none;
	M = SquadMembers;
	J0xB6:

	// End:0x116 [Loop If]
	if(__NFUN_119__(M, none))
	{
		// End:0xFF
		if(__NFUN_130__(__NFUN_114__(M.Enemy, Lost), __NFUN_129__(M.LostContact(5.0000000))))
		{
			bFound = true;
			// [Explicit Break]
			goto J0x116;
		}
		M = M.NextSquadMember;
		// [Loop Continue]
		goto J0xB6;
	}
	J0x116:

	// End:0x136
	if(bFound)
	{
		B.Enemy = Lost;		
	}
	else
	{
		RemoveEnemy(Lost);
		FindNewEnemyFor(B, false);
	}
	return __NFUN_119__(B.Enemy, Lost);
	return;
}
