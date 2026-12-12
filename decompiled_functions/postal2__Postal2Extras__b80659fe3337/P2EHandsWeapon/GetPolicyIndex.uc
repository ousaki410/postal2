Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.GetPolicyIndex'
function GetPolicyIndex()
{
	local @NULL Other;

	// End:0x11
	if(__NFUN_114__(Other, none))
	{
		return -1;
	}
	i = 0;
	J0x18:

	// End:0x5C [Loop If]
	if(__NFUN_150__(i, ActorPolicies.Length))
	{
		// End:0x52
		if(__NFUN_258__(Other.Class, ActorPolicies[i].ActorClass))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x18;
	}
	return -1;
	return;
}
