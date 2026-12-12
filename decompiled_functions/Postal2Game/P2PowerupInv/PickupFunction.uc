Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.PickupFunction'
function PickupFunction()
{
	local @NULL Other;

	// End:0x83
	if(bAutoActivate)
	{
		// End:0x83
		if(__NFUN_151__(Other.Health, 0))
		{
			// End:0x45
			if(__NFUN_119__(self, Other.SelectedItem))
			{
				LastSelected = Other.SelectedItem;
			}
			Activate();
			// End:0x83
			if(bUseUpAutoActivate)
			{
				bAllDone = true;
				// End:0x7B
				if(__NFUN_119__(LastSelected, none))
				{
					Other.SelectedItem = LastSelected;
				}
				UsedUp();
				return;
			}
		}
	}
	// End:0x22F
	if(__NFUN_129__(bAllDone))
	{
		super.PickupFunction(Other);
		// End:0x14E
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other.SelectedItem, none), __NFUN_114__(PlayerController(Other.Controller), none)), __NFUN_129__(PlayerController(Other.Controller).bNeverSwitchItemOnPickup)))
		{
			Other.SelectedItem = self;
			// End:0x14E
			if(__NFUN_130__(__NFUN_119__(Pawn(Owner), none), __NFUN_119__(P2Player(Pawn(Owner).Controller), none)))
			{
				P2Player(Pawn(Owner).Controller).InvChanged();
			}
		}
		// End:0x1C4
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), P2GameInfoSingle(Level.Game).TheGameState.FoundInvHintInactive(GetRank())))
		{
			bAllowHints = false;
		}
		// End:0x22F
		if(__NFUN_154__(UseForErrands, 1))
		{
			p2p = P2Player(Instigator.Controller);
			// End:0x22F
			if(__NFUN_119__(p2p, none))
			{
				checkg = P2GameInfoSingle(Level.Game);
				// End:0x22F
				if(__NFUN_119__(checkg, none))
				{
					checkg.CheckForErrandCompletion(self, none, none, p2p, false);
				}
			}
		}
	}
	return;
}
