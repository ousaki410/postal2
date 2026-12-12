Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.SetAlternatePath'
function SetAlternatePath()
{
	local @NULL List;

	AlternatePath = none;
	A = SquadObjective.AlternatePaths;
	J0x1B:

	// End:0xD1 [Loop If]
	if(__NFUN_119__(A, none))
	{
		// End:0xBA
		if(A.bEnabled)
		{
			// End:0x94
			if(__NFUN_132__(__NFUN_114__(List[0], none), __NFUN_154__(A.Position, List[0].Position)))
			{
				List[Num] = A;
				__NFUN_165__(Num);
				// End:0x91
				if(__NFUN_151__(Num, 15))
				{
					// [Explicit Break]
					goto J0xD1;
				}				
			}
			else
			{
				// End:0xBA
				if(__NFUN_151__(A.Position, List[0].Position))
				{
					// [Explicit Break]
					goto J0xD1;
				}
			}
		}
		A = A.NextPath;
		// [Loop Continue]
		goto J0x1B;
	}
	J0xD1:

	// End:0x19B
	if(__NFUN_151__(Num, 0))
	{
		i = 0;
		J0xE3:

		// End:0x117 [Loop If]
		if(__NFUN_150__(i, Num))
		{
			__NFUN_184__(sum, List[i].Priority);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xE3;
		}
		R = __NFUN_171__(__NFUN_195__(), sum);
		sum = 0.0000000;
		i = 0;
		J0x138:

		// End:0x18E [Loop If]
		if(__NFUN_150__(i, Num))
		{
			__NFUN_184__(sum, List[i].Priority);
			// End:0x184
			if(__NFUN_178__(R, sum))
			{
				AlternatePath = List[i];
				return;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x138;
		}
		AlternatePath = List[0];
	}
	return;
}
