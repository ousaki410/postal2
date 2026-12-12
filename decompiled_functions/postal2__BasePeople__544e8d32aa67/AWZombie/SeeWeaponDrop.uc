Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.SeeWeaponDrop'
function SeeWeaponDrop()
{
	local @NULL grabme;

	// End:0x76
	if(__NFUN_119__(LambController(Controller), none))
	{
		return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bFloating), __NFUN_129__(bMissingLegParts)), __NFUN_132__(__NFUN_114__(P2Weapon(Weapon), none), __NFUN_152__(int(P2Weapon(Weapon).ViolenceRank), 0))), LambController(Controller).SeeWeaponDrop(grabme));		
	}
	else
	{
		return false;
	}
	return;
}
