Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggerMapReminder.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xAE
	if(IsRelevant(Other))
	{
		// End:0xAE
		if(__NFUN_130__(__NFUN_119__(Other.Instigator, none), P2GameInfo(Level.Game).AllowReminderHints()))
		{
			p2p = P2Player(Pawn(Other).Controller);
			// End:0xAE
			if(__NFUN_119__(p2p, none))
			{
				// End:0x8F
				if(__NFUN_154__(int(ReminderFunction), int(0)))
				{
					p2p.ResetMapReminder();					
				}
				else
				{
					// End:0xAE
					if(__NFUN_154__(int(ReminderFunction), int(1)))
					{
						p2p.TriggerMapReminder();
					}
				}
			}
		}
	}
	super.Touch(Other);
	return;
}
