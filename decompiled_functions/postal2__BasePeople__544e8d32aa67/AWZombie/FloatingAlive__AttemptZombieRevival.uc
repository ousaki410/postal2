Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.FloatingAlive.AttemptZombieRevival'
function AttemptZombieRevival()
{
	local @NULL Other;

	// End:0x16
	if(__NFUN_119__(AWDude(Other), none))
	{
		IncreaseFloatTime();
	}
	// End:0x32
	if(__NFUN_176__(FloatTime, __NFUN_171__(0.9500000, StartingFloatTime)))
	{
		HandleZReviveEffect();
	}
	return;
}
