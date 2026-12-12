Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeWeapon.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x29
	if(__NFUN_119__(Krotch, none))
	{
		DetachFromBone(Krotch);
		Krotch.__NFUN_279__();
		Krotch = none;
	}
	// End:0x5F
	if(__NFUN_132__(__NFUN_132__(__NFUN_281__('BeforeCharging'), __NFUN_281__('Charging')), __NFUN_281__('ChargeWaitGrenade')))
	{
		ChargeTime = ChargeTimeMinAI;
		Notify_ThrowGrenade();
	}
	super.DropFrom(StartLocation);
	return;
}
