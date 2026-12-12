Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x8B
	if(__NFUN_130__(__NFUN_114__(GrabBagGame(Level.Game), none), __NFUN_151__(Instigator.Health, 0)))
	{
		ClientDropFrom();
		bOperating = false;
		// End:0x80
		if(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(P2Player(Instigator.Controller), none)))
		{
			P2Player(Instigator.Controller).ShutoffRadar();
		}
		super(P2PowerupInv).DropFrom(StartLocation);
	}
	return;
}
