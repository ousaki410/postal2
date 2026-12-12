Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.RestoreDefaultValues'
function RestoreDefaultValues()
{
	local int iIter;

	// End:0x7E
	if(__NFUN_242__(bDefaultsStored, true))
	{
		iIter = 0;
		J0x13:

		// End:0x7E [Loop If]
		if(__NFUN_150__(iIter, aDefaultPaths.Length))
		{
			__NFUN_231__(__NFUN_168__(__NFUN_168__("set", aDefaultPaths[iIter]), aDefaultValues[iIter]));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", aDefaultPaths[iIter]), aDefaultValues[iIter]));
			__NFUN_165__(iIter);
			// [Loop Continue]
			goto J0x13;
		}
	}
	return;
}
