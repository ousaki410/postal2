Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.BringUp'
function BringUp()
{
	super(P2Weapon).BringUp();
	// End:0x60
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Instigator), none), __NFUN_129__(PersonPawn(Instigator).bPlayer)), PersonPawn(Instigator).bAdvancedFiring))
	{
		NPCMeleeDist = 1024.0000000;
		MaxRange = 1024.0000000;
	}
	return;
}
