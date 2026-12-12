Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteWeapon.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x36
	if(__NFUN_132__(__NFUN_132__(__NFUN_281__('BeforeCharging'), __NFUN_281__('Charging')), __NFUN_281__('ChargeWaitGrenade')))
	{
		ChargeTime = ChargeTimeMinAI;
		Notify_ThrowDynamite();
	}
	super.DropFrom(StartLocation);
	return;
}
