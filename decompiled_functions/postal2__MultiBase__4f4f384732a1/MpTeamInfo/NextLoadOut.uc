Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.NextLoadOut'
simulated function NextLoadOut()
{
	local Class CurrentLoadout;

	Result = AllowedTeamMembers[0];
	i = 0;
	J0x14:

	// End:0x84 [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(32, 1)))
	{
		// End:0x66
		if(__NFUN_114__(AllowedTeamMembers[i], CurrentLoadout))
		{
			// End:0x60
			if(__NFUN_119__(AllowedTeamMembers[__NFUN_146__(i, 1)], none))
			{
				Result = AllowedTeamMembers[__NFUN_146__(i, 1)];
			}
			// [Explicit Break]
			goto J0x84;
			// [Explicit Continue]
			goto J0x7A;
		}
		// End:0x7A
		if(__NFUN_114__(AllowedTeamMembers[i], none))
		{
			// [Explicit Break]
			goto J0x84;
		}
		J0x7A:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	J0x84:

	return Result;
	return;
}
