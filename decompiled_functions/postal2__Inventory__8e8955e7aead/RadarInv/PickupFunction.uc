Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.PickupFunction'
function PickupFunction()
{
	local @NULL Other;

	super(P2PowerupInv).PickupFunction(Other);
	// End:0x35
	if(__NFUN_119__(GrabBagGame(Level.Game), none))
	{
		Amount = 1.0000000;
		Activate();
	}
	// End:0x81
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).InNightmareMode(), __NFUN_129__(P2GameInfoSingle(Level.Game).InVeteranMode())))
	{
		bDisplayAmount = false;
	}
	return;
}
