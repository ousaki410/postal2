// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.CashierDialogController.DudeHasInsufficientFunds.EndState

function EndState()
{
	super(TalkingToDudeMaster).EndState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseLevel(DialogPawn.DudeHasInsufficientFundsResponses, bCompletedDialogScript);
	bCompletedDialogScript = true;
	return;
}

// obj decompile PLPawns.CashierDialogController.DudeHasNoFunds.EndState

function EndState()
{
	super(TalkingToDudeMaster).EndState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseLevel(DialogPawn.DudeHasNoMoneyPreCostResponses, bCompletedDialogScript);
	UpdateResponseLevel(DialogPawn.DudeHasNoMoneyPostCostResponses, bCompletedDialogScript);
	bCompletedDialogScript = true;
	return;
}

// obj decompile PLPawns.CashierDialogController.DudeHasNoItem.EndState

function EndState()
{
	super(TalkingToDudeMaster).EndState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseLevel(DialogPawn.DudeHasNoItemsResponses, bCompletedDialogScript);
	bCompletedDialogScript = true;
	return;
}

// obj decompile PLPawns.CashierDialogController.GetDialogScript

function GetDialogScript()
{
	local @NULL Responses;

	// End:0x2A
	if(Responses.bRandomizeResponses)
	{
		return Responses.DialogScripts[__NFUN_167__(Responses.DialogScripts.Length)];		
	}
	else
	{
		return Responses.DialogScripts[Responses.ResponseLevel];
	}
	return;
}

// obj decompile PLPawns.CashierDialogController.GetRandomAnim

function GetRandomAnim()
{
	local array<@NULL> Anims;

	// End:0x12
	if(__NFUN_154__(Anims.Length, 0))
	{
		return 'None';
	}
	return Anims[__NFUN_167__(Anims.Length)];
	return;
}

// obj decompile PLPawns.CashierDialogController.GetRandomSound

function GetRandomSound()
{
	local array<@NULL> Sounds;

	// End:0x0E
	if(__NFUN_154__(Sounds.Length, 0))
	{
		return none;
	}
	return Sounds[__NFUN_167__(Sounds.Length)];
	return;
}

// obj decompile PLPawns.CashierDialogController.Possess

function Possess()
{
	local @NULL aPawn;

	DialogPawn = CashierDialogPawn(aPawn);
	// End:0x5C
	if(__NFUN_119__(DialogPawn, none))
	{
		HowAreYouFreq = DialogPawn.NicetiesChance;
		CustomerDoesntBuy = DialogPawn.DoesntBuyChance;
		DialogHead = Head(DialogPawn.myHead);
	}
	super(CashierController).Possess(aPawn);
	return;
}

// obj decompile PLPawns.CashierDialogController.SayDialogLine

function SayDialogLine()
{
	local @NULL DialogLine;

	// End:0x31
	if(__NFUN_132__(__NFUN_132__(__NFUN_154__(DialogLine.Sounds.Length, 0), __NFUN_114__(MyPawn, none)), __NFUN_114__(CustomerPawn, none)))
	{
		return 0.1000000;
	}
	Line = GetRandomSound(DialogLine.Sounds);
	// End:0x58
	if(__NFUN_114__(Line, none))
	{
		return 0.1000000;
	}
	SayTime = GetSoundDuration(Line);
	// End:0x94
	if(__NFUN_178__(SayTime, 1.0000000))
	{
		AnimRate = __NFUN_174__(1.0000000, __NFUN_175__(1.0000000, SayTime));		
	}
	else
	{
		// End:0xC5
		if(__NFUN_176__(SayTime, 10.0000000))
		{
			AnimRate = __NFUN_175__(1.0000000, __NFUN_172__(SayTime, __NFUN_171__(float(2), 10.0000000)));			
		}
		else
		{
			AnimRate = 0.5000000;
		}
	}
	GestureAnim = GetRandomAnim(DialogLine.GestureAnims);
	// End:0x121
	if(__NFUN_130__(__NFUN_255__(GestureAnim, 'None'), __NFUN_255__(GestureAnim, 'None')))
	{
		MyPawn.__NFUN_259__(GestureAnim, AnimRate, 0.1500000);
	}
	switch(DialogLine.Speaker)
	{
		// End:0x153
		case 0:
			MyPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0x179
		case 1:
			CustomerPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0x19F
		case 2:
			CustomerPawn.__NFUN_264__(Line, 5, 1.0000000, false, 300.0000000);
			// End:0x1A2
			break;
		// End:0xFFFF
		default:
			break;
	}
	return SayTime;
	return;
}

// obj decompile PLPawns.CashierDialogController.SetCoreyEffect

function SetCoreyEffect()
{
	local bool bShowEffect;

	// End:0x3B
	if(__NFUN_132__(__NFUN_114__(AWDude(CustomerPawn), none), __NFUN_114__(P2HUD(PlayerController(CustomerPawn.Controller).myHUD), none)))
	{
		return;
	}
	// End:0x87
	if(bShowEffect)
	{
		AWDude(CustomerPawn).HasHeadInjury = 1;
		P2HUD(PlayerController(CustomerPawn.Controller).myHUD).DoWalkHeadInjury();		
	}
	else
	{
		AWDude(CustomerPawn).HasHeadInjury = 0;
		P2HUD(PlayerController(CustomerPawn.Controller).myHUD).StopHeadInjury();
	}
	return;
}

// obj decompile PLPawns.CashierDialogController.SetHeadTalking

function SetHeadTalking()
{
	local bool bLoopAnim;

	// End:0x0D
	if(__NFUN_114__(DialogHead, none))
	{
		return;
	}
	// End:0x4C
	if(bLoopAnim)
	{
		DialogHead.AnimBlendParams(2, 1.0000000);
		DialogHead.__NFUN_260__('Talk', 1.0000000, 0.1000000, 2);		
	}
	else
	{
		DialogHead.AnimBlendParams(2, 0.0000000, 0.1000000);
	}
	return;
}

// obj decompile PLPawns.CashierDialogController.TakePaymentFromDude.BeginState

function BeginState()
{
	super(TalkingWithSomeoneMaster).BeginState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoItemsResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeOrdersResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasInsufficientFundsResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoMoneyPreCostResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoMoneyPostCostResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeBuysResponses);
	return;
}

// obj decompile PLPawns.CashierDialogController.TakePaymentFromDude.EndState

function EndState()
{
	super.EndState();
	UpdateResponseLevel(DialogPawn.DudeBuysResponses, bCompletedDialogScript);
	bCompletedDialogScript = true;
	return;
}

// obj decompile PLPawns.CashierDialogController.UpdateResponseAfterBuy

function UpdateResponseAfterBuy()
{
	local @NULL Response;

	// End:0x36
	if(Response.bIncrOnComplete)
	{
		Response.ResponseLevel = __NFUN_249__(__NFUN_146__(Response.ResponseLevel, 1), __NFUN_147__(Response.DialogScripts.Length, 1));
	}
	// End:0x5F
	if(Response.bDecrOnComplete)
	{
		Response.ResponseLevel = __NFUN_250__(__NFUN_147__(Response.ResponseLevel, 1), 0);
	}
	return;
}

// obj decompile PLPawns.CashierDialogController.UpdateResponseLevel

function UpdateResponseLevel()
{
	local @NULL Response;

	// End:0x6B
	if(bCompletedScript)
	{
		// End:0x3F
		if(Response.bIncrOnComplete)
		{
			Response.ResponseLevel = __NFUN_249__(__NFUN_146__(Response.ResponseLevel, 1), __NFUN_147__(Response.DialogScripts.Length, 1));
		}
		// End:0x68
		if(Response.bDecrOnComplete)
		{
			Response.ResponseLevel = __NFUN_250__(__NFUN_147__(Response.ResponseLevel, 1), 0);
		}		
	}
	else
	{
		// End:0xA1
		if(Response.bIncrOnLeave)
		{
			Response.ResponseLevel = __NFUN_249__(__NFUN_146__(Response.ResponseLevel, 1), __NFUN_147__(Response.DialogScripts.Length, 1));
		}
		// End:0xCA
		if(Response.bDecrOnLeave)
		{
			Response.ResponseLevel = __NFUN_250__(__NFUN_147__(Response.ResponseLevel, 1), 0);
		}
	}
	return;
}

// obj decompile PLPawns.CashierDialogController.WaitOnDudeToPay.EndState

function EndState()
{
	super.EndState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseLevel(DialogPawn.DudeOrdersResponses, bCompletedDialogScript);
	bCompletedDialogScript = true;
	return;
}
