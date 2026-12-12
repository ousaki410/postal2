Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CopClothesInv.BoltonsCheck'
function BoltonsCheck()
{
	// End:0x87
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(P2GameInfoSingle(Level.Game).GetChameleon().UseExtendedBoltons())), __NFUN_119__(HeadMesh, ActualDefaultHeadMesh)))
	{
		default.xBoltons[1] = xBoltons[0];
		default.xBoltons[2] = xBoltons[0];
		default.xBoltons[3] = xBoltons[0];
	}
	return;
}
