Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.IsConstrained'
function IsConstrained()
{
	local @NULL Other;

	// End:0x46
	foreach __NFUN_313__(Class'Engine.KConstraint', KC)
	{
		// End:0x45
		if(__NFUN_132__(__NFUN_114__(KC.KConstraintActor1, Other), __NFUN_114__(KC.KConstraintActor2, Other)))
		{			
			return true;
		}		
	}	
	return false;
	return;
}
