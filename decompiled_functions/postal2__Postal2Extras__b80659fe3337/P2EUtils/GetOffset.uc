Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.GetOffset'
static function GetOffset()
{
	local @NULL Dir;

	__NFUN_229__(Dir, X, Y, Z);
	return __NFUN_215__(__NFUN_215__(__NFUN_212__(X, offset.X), __NFUN_212__(Y, offset.Y)), __NFUN_212__(Z, offset.Z));
	return;
}
