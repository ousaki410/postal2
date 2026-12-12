Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.Dying.BeginState'
simulated function BeginState()
{
	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	super.BeginState();
	// End:0x32
	if(__NFUN_177__(TimeTillDissolve, float(0)))
	{
		__NFUN_280__(TimeTillDissolve, false);
	}
	return;
}
