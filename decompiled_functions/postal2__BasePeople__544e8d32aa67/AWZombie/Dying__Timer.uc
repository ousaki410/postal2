Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.Dying.Timer'
function Timer()
{
	// End:0x58
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).bForbidRagdolls))
	{
		TryToRemoveDeadBody();
		// End:0x55
		if(__NFUN_129__(bDeleteMe))
		{
			__NFUN_280__(5.0000000, false);
		}		
	}
	else
	{
		__NFUN_113__('PrepForDissolving');
	}
	return;
}
