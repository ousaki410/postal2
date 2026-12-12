Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.BloodWeapon.SendSwingAlert'
function SendSwingAlert()
{
	local float UseRadius;

	// End:0x3B
	if(__NFUN_119__(Owner, none))
	{
		endpt = __NFUN_215__(Owner.Location, __NFUN_213__(UseMeleeDist, Vector(Owner.Rotation)));		
	}
	else
	{
		endpt = Location;
	}
	// End:0xB1
	foreach __NFUN_312__(Class'BasePeople.PersonPawn', Victims, UseRadius, endpt)
	{
		// End:0xB0
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, none), __NFUN_129__(Victims.bDeleteMe)), __NFUN_151__(Victims.Health, 0)))
		{
			Victims.BigWeaponAlert(PersonPawn(Owner));
		}		
	}	
	return;
}
