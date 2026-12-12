Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x6A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_132__(Instigator.__NFUN_303__('Dude'), Instigator.__NFUN_303__('AWDude')), __NFUN_152__(Instigator.Health, 0)), __NFUN_129__(self.__NFUN_303__('MoneyInv'))), __NFUN_129__(self.__NFUN_303__('catinv'))))
	{
		return;
	}
	P = __NFUN_278__(PickupClass, Instigator,, StartLocation);
	// End:0xB0
	if(__NFUN_114__(P, none))
	{
		P = __NFUN_278__(PickupClass, Instigator,, Instigator.Location);
	}
	// End:0x22D
	if(__NFUN_119__(P, none))
	{
		P.Instigator = Instigator;
		// End:0x13A
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(UseForErrands, 1), __NFUN_119__(Instigator, none)), __NFUN_151__(P2Pawn(Instigator).Health, 0)), __NFUN_119__(P2Player(Instigator.Controller), none)))
		{
			P2Player(Instigator.Controller).NeedThatForAnErrand();
		}
		// End:0x199
		if(__NFUN_130__(bThrowIndividually, __NFUN_177__(Amount, float(1))))
		{
			// End:0x15F
			if(__NFUN_114__(P, none))
			{
				return;
			}
			P.InitDroppedPickupFor(self);
			P.Velocity = Velocity;
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
			// End:0x1BF
			if(__NFUN_119__(Instigator, none))
			{
				DetachFromPawn(Instigator);
				Instigator.DeleteInventory(self);
			}
			SetDefaultDisplayProperties();
			Inventory = none;
			Instigator = none;
			StopAnimating();
			// End:0x1E6
			if(__NFUN_114__(P, none))
			{
				return;
			}
			P.InitDroppedPickupFor(self);
			P.Velocity = Velocity;
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			ReduceAmount(int(Amount));
		}		
	}
	else
	{
		DropFailed();
	}
	return;
}
