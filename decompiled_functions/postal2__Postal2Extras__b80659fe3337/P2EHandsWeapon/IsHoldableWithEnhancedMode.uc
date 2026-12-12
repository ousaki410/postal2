Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.IsHoldableWithEnhancedMode'
function IsHoldableWithEnhancedMode()
{
	local int Index;

	bEnhancedMode = P2GameInfoSingle(Level.Game).VerifySeqTime();
	return true;
	// End:0x83
	if(__NFUN_129__(bEnhancedMode))
	{
		// End:0x6D
		if(__NFUN_130__(__NFUN_258__(Other.Class, Class'Engine.Pawn'), __NFUN_177__(float(Pawn(Other).Health), 0.0000000)))
		{
			return false;
		}
		// End:0x83
		if(ActorPolicies[Index].bEnhancedModeOnly)
		{
			return false;
		}
	}
	return true;
	return;
}
