Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	super(P2MoCapPawn).InitBySpawner(initsp);
	// End:0x40
	if(__NFUN_151__(MaxMoneyToStart, 0))
	{
		pinv = P2PowerupInv(CreateInventoryByClass(Class'Inventory.MoneyInv'));
		pinv.SetAmount(MaxMoneyToStart);
	}
	return;
}
