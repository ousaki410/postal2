Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ShakeView'
simulated function ShakeView()
{
	local @NULL shRotMag;

	// End:0x43
	if(__NFUN_177__(__NFUN_225__(shRotMag), __NFUN_225__(ShakeRotMax)))
	{
		ShakeRotMax = shRotMag;
		ShakeRotRate = shRotRate;
		ShakeRotTime = __NFUN_213__(shRotTime, vect(1.0000000, 1.0000000, 1.0000000));
	}
	// End:0x86
	if(__NFUN_177__(__NFUN_225__(shOffsetMag), __NFUN_225__(ShakeOffsetMax)))
	{
		ShakeOffsetMax = shOffsetMag;
		ShakeOffsetRate = shOffsetRate;
		ShakeOffsetTime = __NFUN_213__(shOffsetTime, vect(1.0000000, 1.0000000, 1.0000000));
	}
	return;
}
