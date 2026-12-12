Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.IsPawnAValidTarget'
function IsPawnAValidTarget()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Other.Health, 0), __NFUN_119__(Other.myHead, none)), __NFUN_129__(IsPawnMarked(Other))), __NFUN_153__(ExecutionLevel, ExecutionCost)), __NFUN_119__(AmmoType, none)), __NFUN_152__(__NFUN_146__(MarkedTargets.Length, 1), AmmoType.AmmoAmount));
	return;
}
