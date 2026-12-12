Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsWeapon.Active.BeginState'
function BeginState()
{
	local bool bEnhancedMode;

	bEnhancedMode = P2GameInfoSingle(Level.Game).VerifySeqTime();
	// End:0xC6
	if(__NFUN_130__(__NFUN_130__(bEnhancedMode, __NFUN_119__(P2MoCapPawn(Owner), none)), Pawn(Owner).Controller.bIsPlayer))
	{
		// End:0xAD
		if(P2GameInfoSingle(Level.Game).TheGameState.bSonicBoom)
		{
			P2MoCapPawn(Owner).GroundSpeedMult = __NFUN_171__(2.0000000, EnhancedSpeedMult);			
		}
		else
		{
			P2MoCapPawn(Owner).GroundSpeedMult = EnhancedSpeedMult;
		}
	}
	super.BeginState();
	return;
}
