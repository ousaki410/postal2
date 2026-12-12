Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.UsedUp'
function UsedUp()
{
	local @NULL p2p;

	// End:0x156
	if(__NFUN_119__(Pawn(Owner), none))
	{
		bActivatable = false;
		// End:0xA0
		if(__NFUN_114__(Pawn(Owner).SelectedItem, self))
		{
			Pawn(Owner).NextItem();
			// End:0xA0
			if(__NFUN_114__(Pawn(Owner).SelectedItem, self))
			{
				Pawn(Owner).NextItem();
				// End:0xA0
				if(__NFUN_114__(Pawn(Owner).SelectedItem, self))
				{
					Pawn(Owner).SelectedItem = none;
				}
			}
		}
		// End:0xCC
		if(__NFUN_119__(Instigator, none))
		{
			Instigator.ReceiveLocalizedMessage(MessageClass, 0, none, none, self.Class);
		}
		Owner.__NFUN_264__(DeActivateSound);
		// End:0x156
		if(__NFUN_154__(UseForErrands, 1))
		{
			p2p = P2Player(Pawn(Owner).Controller);
			// End:0x156
			if(__NFUN_119__(p2p, none))
			{
				checkg = P2GameInfoSingle(Level.Game);
				// End:0x156
				if(__NFUN_119__(checkg, none))
				{
					checkg.CheckForErrandCompletion(self, none, Pawn(Owner), p2p, false);
				}
			}
		}
	}
	__NFUN_279__();
	return;
}
