Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.RagdollAliveChecking.CheckToReanimate'
function CheckToReanimate()
{
	local @NULL endpt;

	endpt = Location;
	__NFUN_185__(endpt.Z, float(30));
	// End:0x34
	if(__NFUN_129__(__NFUN_548__(endpt, Location)))
	{
		ConvertToAnimAfterRagdoll(false);
	}
	return;
}
