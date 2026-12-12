Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.Pickup.ValidTouch'
function ValidTouch()
{
	local @NULL Other;

	// End:0x94
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(Pawn(Other), none), __NFUN_129__(Pawn(Other).bCanPickupInventory)), __NFUN_152__(Pawn(Other).Health, 0)), __NFUN_114__(Pawn(Other).Controller, none)), __NFUN_130__(__NFUN_114__(Pawn(Other).Controller, DropperController), __NFUN_154__(int(Physics), int(2)))))
	{
		return false;
	}
	// End:0xF4
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)), __NFUN_114__(P2Player(Pawn(Other).Controller), none)), bNoBotPickup))
	{
		return false;
	}
	Top = Location;
	__NFUN_184__(Top.Z, CollisionRadius);
	Bottom = Location;
	__NFUN_185__(Bottom.Z, CollisionRadius);
	OtherTop = Other.Location;
	__NFUN_184__(OtherTop.Z, Other.CollisionRadius);
	OtherBottom = Other.Location;
	__NFUN_185__(OtherBottom.Z, Other.CollisionRadius);
	// End:0x1CD
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_548__(Other.Location, Location)), __NFUN_129__(__NFUN_548__(OtherTop, Top))), __NFUN_129__(__NFUN_548__(OtherBottom, Bottom))))
	{
		return false;
	}
	// End:0x25F
	if(P2GameInfo(Level.Game).InHardLiebermode())
	{
		// End:0x25F
		if(__NFUN_129__(Class<P2Weapon>(InventoryType).default.bMeleeWeapon))
		{
			// End:0x25D
			if(__NFUN_119__(P2Player(Pawn(Other).Controller), none))
			{
				P2Player(Pawn(Other).Controller).myHUD.LocalizedMessage(MessageClass,,,,, MeleeModeMessage);
			}
			return false;
		}
	}
	// End:0x36E
	if(__NFUN_130__(__NFUN_119__(P2Player(Pawn(Other).Controller), none), P2Player(Pawn(Other).Controller).GetWeaponGroupFull(InventoryType, MaxInGr)))
	{
		// End:0x31C
		if(__NFUN_151__(MaxInGr, 1))
		{
			P2Player(Pawn(Other).Controller).myHUD.LocalizedMessage(MessageClass,,,,, __NFUN_112__(__NFUN_168__(__NFUN_168__(__NFUN_168__(GroupFullMessage2A, string(MaxInGr)), GroupFullMessage2B), string(InventoryType.default.InventoryGroup)), "."));			
		}
		else
		{
			P2Player(Pawn(Other).Controller).myHUD.LocalizedMessage(MessageClass,,,,, __NFUN_112__(__NFUN_168__(GroupFullMessage, string(InventoryType.default.InventoryGroup)), "."));
		}
		return false;
	}
	// End:0x3AC
	if(Level.Game.PickupQuery(Pawn(Other), self))
	{
		TriggerEvent(Event, self, Pawn(Other));
		return true;
	}
	return false;
	return;
}
