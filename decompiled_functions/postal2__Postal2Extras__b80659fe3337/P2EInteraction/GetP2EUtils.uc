Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.GetP2EUtils'
final function GetP2EUtils()
{
	local @NULL ReturnValue;

	// End:0x1A
	if(__NFUN_114__(_P2EUtils, none))
	{
		_P2EUtils = new (none) Class'Postal2Extras.P2EUtils';
	}
	return _P2EUtils;
	return;
}
