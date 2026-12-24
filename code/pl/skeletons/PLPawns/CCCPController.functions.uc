// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.CCCPController.SetupDudeCustomer

function SetupDudeCustomer()
{
	local @NULL aPlayer;

	aPlayer = P2Player(InterestPawn.Controller);
	// End:0x59
	if(__NFUN_119__(aPlayer, none))
	{
		CustomerPawn = P2MoCapPawn(InterestPawn);
		aPlayer.InterestPawn = MyPawn;
		aPlayer.bDealingWithCashier = true;
	}
	return;
}

// obj decompile PLPawns.CCCPController.TakePaymentFromDude.FinishTransaction

function FinishTransaction()
{
	return;
}
