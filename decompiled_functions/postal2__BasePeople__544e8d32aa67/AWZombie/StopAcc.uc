Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.StopAcc'
function StopAcc()
{
	// End:0x32
	if(bFloating)
	{
		Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);		
	}
	else
	{
		// End:0x68
		if(__NFUN_154__(int(Physics), int(1)))
		{
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		}
	}
	return;
}
