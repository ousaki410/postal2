Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ZFloatBlast.RecreateZombie'
function RecreateZombie()
{
	// End:0x76
	if(__NFUN_119__(OrigZClass, none))
	{
		newguy = __NFUN_278__(OrigZClass,,, OrigZLocation);
		// End:0x53
		if(__NFUN_119__(newguy, none))
		{
			newguy.Skins[0] = OrigZSkin;
			newguy.SetToFloating();			
		}
		else
		{
			__NFUN_165__(trycount);
			OrigZLocation.Z = __NFUN_174__(OrigZLocation.Z, 30.0000000);
		}
	}
	return;
}
