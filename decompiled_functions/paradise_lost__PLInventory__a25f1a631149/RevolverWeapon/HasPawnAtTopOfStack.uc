Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.HasPawnAtTopOfStack'
function HasPawnAtTopOfStack()
{
	local bool ReturnValue;

	topPtr = __NFUN_147__(MarkedTargets.Length, 1);
	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_153__(topPtr, 0), __NFUN_150__(topPtr, MarkedTargets.Length)), __NFUN_119__(MarkedTargets[topPtr], none)), __NFUN_119__(MarkedTargets[topPtr].myHead, none));
	return;
}
