Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Powerups.UsedUp'
function UsedUp()
{
	// End:0xA8
	if(__NFUN_119__(Pawn(Owner), none))
	{
		bActivatable = false;
		Pawn(Owner).NextItem();
		// End:0x87
		if(__NFUN_114__(Pawn(Owner).SelectedItem, self))
		{
			Pawn(Owner).NextItem();
			// End:0x87
			if(__NFUN_114__(Pawn(Owner).SelectedItem, self))
			{
				Pawn(Owner).SelectedItem = none;
			}
		}
		Instigator.ReceiveLocalizedMessage(MessageClass, 0, none, none, self.Class);
	}
	Owner.__NFUN_264__(DeActivateSound);
	__NFUN_279__();
	return;
}
