Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.DetectStuckPlayer'
function DetectStuckPlayer()
{
	local float DeltaTime;

	// End:0x65
	if(__NFUN_130__(__NFUN_154__(int(Physics), int(2)), __NFUN_129__(bIsCrouched)))
	{
		// End:0x5A
		if(__NFUN_180__(Velocity.Z, float(0)))
		{
			__NFUN_184__(StuckTime, DeltaTime);
			// End:0x57
			if(__NFUN_177__(StuckTime, 2.0000000))
			{
				StuckTime = 0.0000000;
				return true;
			}			
		}
		else
		{
			StuckTime = 0.0000000;
		}
	}
	return false;
	return;
}
