Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.HandleZStartEffect'
function HandleZStartEffect()
{
	local byte StateChange;

	// End:0x32
	if(__NFUN_119__(zfstart, none))
	{
		zfstart.Revive(StateChange);
		// End:0x32
		if(__NFUN_154__(int(StateChange), 0))
		{
			RemoveZStartEffect();
		}
	}
	// End:0xD1
	if(__NFUN_114__(zfstart, none))
	{
		// End:0xD1
		if(__NFUN_119__(zfstartclass, none))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(500));
			HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, Location, true);
			// End:0xB1
			if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
			{
				UseLoc = HitLocation;				
			}
			else
			{
				UseLoc = Location;
			}
			zfstart = __NFUN_278__(zfstartclass, self,, UseLoc);
		}
	}
	return;
}
