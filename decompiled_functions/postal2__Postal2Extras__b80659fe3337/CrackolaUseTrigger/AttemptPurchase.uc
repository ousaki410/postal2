Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.CrackolaUseTrigger.AttemptPurchase'
function AttemptPurchase()
{
	local @NULL User;

	// End:0x0D
	if(__NFUN_114__(ItemClass, none))
	{
		return;
	}
	ItemPickup = __NFUN_278__(ItemClass,,, User.Location);
	// End:0x47
	if(__NFUN_119__(ItemPickup, none))
	{
		ItemPickup.__NFUN_3970__(2);		
	}
	else
	{
		return;
	}
	__NFUN_185__(UserMoney.Amount, float(ItemPrice));
	powerpick = P2PowerupPickup(ItemPickup);
	// End:0x9C
	if(__NFUN_119__(powerpick, none))
	{
		powerpick.__NFUN_113__('Pickup');
		powerpick.bOKToGrab = true;
	}
	ItemPickup.Touch(User);
	// End:0xC2
	if(__NFUN_155__(QuantityAvailable, 0))
	{
		__NFUN_166__(QuantityAvailable);
	}
	return;
}
