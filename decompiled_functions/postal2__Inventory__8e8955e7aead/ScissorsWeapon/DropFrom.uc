Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsWeapon.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	bEnhancedMode = P2GameInfoSingle(Level.Game).VerifySeqTime();
	// End:0xBF
	if(__NFUN_130__(__NFUN_130__(bEnhancedMode, __NFUN_119__(P2MoCapPawn(Owner), none)), Pawn(Owner).Controller.bIsPlayer))
	{
		// End:0xA6
		if(P2GameInfoSingle(Level.Game).TheGameState.bSonicBoom)
		{
			P2MoCapPawn(Owner).GroundSpeedMult = 2.0000000;			
		}
		else
		{
			P2MoCapPawn(Owner).GroundSpeedMult = 1.0000000;
		}
	}
	super(P2Weapon).DropFrom(StartLocation);
	return;
}
