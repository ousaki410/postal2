Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.GetFiringMode'
simulated function GetFiringMode()
{
	local string ReturnValue;

	fPerc = __NFUN_172__(float(ExecutionLevel), float(MaxExecutionLevel));
	iPerc = int(__NFUN_171__(fPerc, float(100)));
	// End:0x69
	if(__NFUN_130__(__NFUN_154__(ExecutionDisplayMode, 2), __NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime())))
	{
		return __NFUN_112__(string(iPerc), "%");		
	}
	else
	{
		return "";
	}
	return;
}
