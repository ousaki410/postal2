Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.HeadIsDripping'
function HeadIsDripping()
{
	local bool ReturnValue;

	// End:0x41
	if(__NFUN_130__(__NFUN_119__(Head(myHead).HeadDrips, none), __NFUN_177__(Head(myHead).HeadDrips.LifeSpan, float(0))))
	{
		return true;
	}
	return false;
	return;
}
