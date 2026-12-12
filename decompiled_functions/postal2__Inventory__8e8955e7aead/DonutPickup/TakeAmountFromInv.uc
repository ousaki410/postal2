Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DonutPickup.TakeAmountFromInv'
function TakeAmountFromInv()
{
	local @NULL p2inv;

	p2inv.ReduceAmount(amounttoremove,, NewMesh, IsTainted, true);
	// End:0x31
	if(__NFUN_154__(IsTainted, 1))
	{
		Taint();
	}
	SetStaticMesh(NewMesh);
	return;
}
