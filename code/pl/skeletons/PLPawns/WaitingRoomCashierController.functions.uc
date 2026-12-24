// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.WaitingRoomCashierController.DudeHasNoTicket.AcceptItem

function AcceptItem()
{
	local @NULL Payer;

	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.HasProperTicket

function HasProperTicket()
{
	local @NULL CheckP;

	// End:0x2F
	if(__NFUN_119__(MyBoard, none))
	{
		return __NFUN_119__(CheckP.FindInventoryType(MyBoard.RequiredInventoryClass), none);		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "called HasProperTicket with no Waiting Room Board!"));
	}
	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.NotTheDudesTurn.AcceptItem

function AcceptItem()
{
	local @NULL Payer;

	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.PostBeginPlay

event PostBeginPlay()
{
	local @NULL UseBoard;

	usedist = 1000000.0000000;
	// End:0x77
	foreach __NFUN_313__(Class'PLBase.NowServingBoard', UseBoard)
	{
		// End:0x76
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location)), usedist))
		{
			usedist = __NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location));
			MyBoard = UseBoard;
		}		
	}	
	// End:0xE0
	if(__NFUN_114__(MyBoard, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "HAS NO WAITING ROOM BOARD!!!!!==================================================="));		
	}
	else
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "initialized using waiting room board"), string(MyBoard)));
	}
	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.TakePaymentFromDude.BeginState

event BeginState()
{
	super(TalkingWithSomeoneMaster).BeginState();
	// End:0x40
	if(__NFUN_119__(MyBoard, none))
	{
		CustomerPawn.DeleteInventory(CustomerPawn.FindInventoryType(MyBoard.RequiredInventoryClass));		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "tried to delete the dude's ticket without Waiting Board being set!!!"));
	}
	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.WaitForCustomers.Tick

event Tick()
{
	local float Delta;

	super(Actor).Tick(Delta);
	// End:0x28
	if(__NFUN_130__(__NFUN_129__(bAnnouncedNumber), YourTurn()))
	{
		__NFUN_113__('nowserving');
	}
	return;
}

// obj decompile PLPawns.WaitingRoomCashierController.YourTurn

function YourTurn()
{
	local bool ReturnValue;

	// End:0x2B
	if(__NFUN_119__(MyBoard, none))
	{
		return __NFUN_154__(MyBoard.GetValue(), MyBoard.DudeNumber);
	}
	return;
}
