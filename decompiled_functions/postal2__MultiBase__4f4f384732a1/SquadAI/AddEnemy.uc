Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.AddEnemy'
function AddEnemy()
{
	local @NULL NewEnemy;

	i = 0;
	J0x07:

	// End:0x34 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x2A
		if(__NFUN_114__(Enemies[i], NewEnemy))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	i = 0;
	J0x3B:

	// End:0x75 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x6B
		if(__NFUN_114__(Enemies[i], none))
		{
			Enemies[i] = NewEnemy;
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3B;
	}
	i = 0;
	J0x7C:

	// End:0x10E [Loop If]
	if(__NFUN_150__(i, 8))
	{
		bCurrentEnemy = false;
		M = SquadMembers;
		J0x9B:

		// End:0xE6 [Loop If]
		if(__NFUN_119__(M, none))
		{
			// End:0xCF
			if(__NFUN_114__(M.Enemy, Enemies[i]))
			{
				bCurrentEnemy = true;
				// [Explicit Break]
				goto J0xE6;
			}
			M = M.NextSquadMember;
			// [Loop Continue]
			goto J0x9B;
		}
		J0xE6:

		// End:0x104
		if(__NFUN_129__(bCurrentEnemy))
		{
			Enemies[i] = NewEnemy;
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x7C;
	}
	__NFUN_231__("FAILED TO ADD ENEMY");
	return false;
	return;
}
