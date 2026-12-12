Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.GetRules'
function GetRules()
{
	local string ReturnValue;

	ResultSet = "";
	EnabledMutators = "";
	M = BaseMutator.NextMutator;
	J0x24:

	// End:0x13C [Loop If]
	if(__NFUN_119__(M, none))
	{
		Num = 0;
		NextMutator = "";
		GetNextIntDesc("Engine.Mutator", 0, NextMutator, NextDesc);
		J0x5F:

		// End:0x125 [Loop If]
		if(__NFUN_130__(__NFUN_123__(NextMutator, ""), __NFUN_150__(Num, 50)))
		{
			// End:0xF6
			if(__NFUN_124__(NextMutator, string(M.Class)))
			{
				i = __NFUN_126__(NextDesc, ",");
				// End:0xC4
				if(__NFUN_155__(i, -1))
				{
					NextDesc = __NFUN_128__(NextDesc, i);
				}
				// End:0xE1
				if(__NFUN_123__(EnabledMutators, ""))
				{
					EnabledMutators = __NFUN_112__(EnabledMutators, ", ");
				}
				EnabledMutators = __NFUN_112__(EnabledMutators, NextDesc);
				// [Explicit Break]
				goto J0x125;
			}
			__NFUN_165__(Num);
			GetNextIntDesc("Engine.Mutator", Num, NextMutator, NextDesc);
			// [Loop Continue]
			goto J0x5F;
		}
		J0x125:

		M = M.NextMutator;
		// [Loop Continue]
		goto J0x24;
	}
	// End:0x168
	if(__NFUN_123__(EnabledMutators, ""))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\mutators\\"), EnabledMutators);
	}
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\listenserver\\"), string(__NFUN_154__(int(Level.NetMode), int(NM_ListenServer))));
	// End:0x1C6
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		ResultSet = __NFUN_112__(ResultSet, GameRulesModifiers.GetRules());
	}
	return ResultSet;
	return;
}
