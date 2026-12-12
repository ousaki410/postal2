Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWHead.SetupAfterDetach'
function SetupAfterDetach()
{
	local bool ReturnValue;

	TimeAtCut = int(Level.TimeSeconds);
	bCollideWorld = true;
	__NFUN_262__(true, true, false);
	bBlockZeroExtentTraces = true;
	bBlockNonZeroExtentTraces = true;
	// End:0x44
	if(__NFUN_281__('Exploding'))
	{
		return false;		
	}
	else
	{
		return true;
	}
	return;
}
