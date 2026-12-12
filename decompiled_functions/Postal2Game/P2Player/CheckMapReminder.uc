Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheckMapReminder'
function CheckMapReminder()
{
	local float TimePassed;

	// End:0xF7
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfo(Level.Game).AllowReminderHints()))
	{
		__NFUN_184__(TimeSinceErrandCheck, TimePassed);
		// End:0xF7
		if(__NFUN_179__(TimeSinceErrandCheck, TimeForMapReminder))
		{
			__NFUN_165__(MapReminderCount);
			// End:0x7C
			if(__NFUN_150__(MapReminderCount, 5))
			{
				SendHintText(CheckMapText1, 7.0000000);				
			}
			else
			{
				// End:0x9B
				if(__NFUN_150__(MapReminderCount, 10))
				{
					SendHintText(CheckMapText2, 7.0000000);					
				}
				else
				{
					// End:0xBA
					if(__NFUN_150__(MapReminderCount, 15))
					{
						SendHintText(CheckMapText3, 7.0000000);						
					}
					else
					{
						SendHintText(CheckMapText4, 7.0000000);
					}
				}
			}
			TimeSinceErrandCheck = __NFUN_175__(TimeForMapReminder, MapReminderRefresh);
			// End:0xF7
			if(__NFUN_177__(MapReminderRefresh, 9.0000000))
			{
				__NFUN_185__(MapReminderRefresh, 0.5000000);
			}
		}
	}
	return;
}
