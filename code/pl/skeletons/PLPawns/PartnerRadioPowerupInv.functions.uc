// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PartnerRadioPowerupInv.Activated.Activate

function Activate()
{
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.Activated.CommentOnIt

function CommentOnIt()
{
	// End:0x19
	if(__NFUN_154__(int(PartnerState), int(1)))
	{
		DudeComment_FollowMe();		
	}
	else
	{
		// End:0x2F
		if(__NFUN_154__(int(PartnerState), int(2)))
		{
			DudeComment_StayHere();
		}
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.Activated.ToggleCommand

function ToggleCommand()
{
	// End:0x23
	if(__NFUN_154__(int(PartnerState), int(1)))
	{
		MakeCommand(2);
		PartnerState = 2;		
	}
	else
	{
		// End:0x43
		if(__NFUN_154__(int(PartnerState), int(2)))
		{
			MakeCommand(1);
			PartnerState = 1;
		}
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.DudeComment_AllClear

function DudeComment_AllClear()
{
	// End:0x32
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Say(MyPawn.myDialog.lDude_UncleDaveRadio_AllClear, true);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.DudeComment_FollowMe

function DudeComment_FollowMe()
{
	// End:0x32
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Say(MyPawn.myDialog.lDude_UncleDaveRadio_FollowMe, true);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.DudeComment_Received

function DudeComment_Received()
{
	// End:0x32
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Say(MyPawn.myDialog.lDude_UncleDaveRadio_Received, true);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.DudeComment_StayHere

function DudeComment_StayHere()
{
	// End:0x32
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Say(MyPawn.myDialog.lDude_UncleDaveRadio_StayHere, true);
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.FindingPartner.Activate

function Activate()
{
	DudeComment_AllClear();
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.FindingPartner.BeginState

event BeginState()
{
	super(Object).BeginState();
	MyPawn = P2Pawn(Owner);
	DudeComment_Received();
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.GetHints

function GetHints()
{
	local @NULL PawnOwner;

	// End:0x58
	if(bAllowHints)
	{
		// End:0x27
		if(__NFUN_154__(int(PartnerState), int(1)))
		{
			str1 = Hint1;			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(int(PartnerState), int(2)))
			{
				str1 = Hint2;				
			}
			else
			{
				str1 = Hint3;
			}
		}
		InfiniteHintTime = 1;
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.HookPartner

function HookPartner()
{
	// End:0x14
	foreach __NFUN_313__(Class'PLPawns.PartnerPawn', OurPartner)
	{
		// End:0x14
		break;		
	}	
	// End:0x22
	if(__NFUN_114__(OurPartner, none))
	{
		return;
	}
	// End:0x3D
	if(__NFUN_114__(PartnerController(OurPartner.Controller), none))
	{
		return;
	}
	OurController = PartnerController(OurPartner.Controller);
	OurController.Player = Pawn(Owner);
	OurController.PlayerController = Pawn(Owner).Controller;
	OurPartner.CreateInventoryByClass(Class'Inventory.ShotGunWeapon');
	OurPartner.__NFUN_3970__(2);
	MakeCommand(7);
	MakeCommand(6);
	MakeCommand(4);
	MakeCommand(1);
	PartnerState = 1;
	P2Player(Instigator.Controller).UpdateHudInvHints();
	__NFUN_113__('None');
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.MakeCommand

function MakeCommand()
{
	local byte NewCommand;

	// End:0xD1
	if(__NFUN_119__(OurController, none))
	{
		// End:0x7D
		if(__NFUN_154__(int(NewCommand), int(2)))
		{
			// End:0x7C
			foreach __NFUN_321__(Class'Engine.NavigationPoint', N, 512.0000000, Owner.Location)
			{
				A = none;
				// End:0x6C
				foreach __NFUN_321__(Class'Engine.Actor', A, 128.0000000, N.Location)
				{
					// End:0x6C
					break;					
				}				
				// End:0x7B
				if(__NFUN_114__(A, none))
				{
					// End:0x7C
					break;
				}				
			}			
		}
		// End:0xAE
		if(__NFUN_119__(N, none))
		{
			OurController.ReceiveCommand(NewCommand, none, N.Location);			
		}
		else
		{
			OurController.ReceiveCommand(NewCommand, none, Owner.Location);
		}
	}
	return;
}

// obj decompile PLPawns.PartnerRadioPowerupInv.PickupFunction

function PickupFunction()
{
	local @NULL Other;

	super(P2PowerupInv).PickupFunction(Other);
	__NFUN_113__('FindingPartner');
	return;
}
