Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.ShouldRunOutOfAmmo'
function ShouldRunOutOfAmmo()
{
	local bool ReturnValue;

	// End:0x31
	if(__NFUN_151__(__NFUN_126__(__NFUN_235__(Level.GetLocalURL()), __NFUN_235__("PL-Compound")), -1))
	{
		return false;		
	}
	else
	{
		return true;
	}
	return;
}
