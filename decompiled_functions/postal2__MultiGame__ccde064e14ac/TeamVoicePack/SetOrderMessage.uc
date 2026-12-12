Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.SetOrderMessage'
function SetOrderMessage()
{
	local int messageIndex;

	// End:0x34
	if(__NFUN_154__(messageIndex, 2))
	{
		// End:0x31
		if(Level.Game.__NFUN_303__('CTFGame'))
		{
			messageIndex = 10;
		}		
	}
	else
	{
		// End:0x54
		if(__NFUN_154__(messageIndex, 4))
		{
			// End:0x54
			if(__NFUN_176__(__NFUN_195__(), 0.4000000))
			{
				messageIndex = 11;
			}
		}
	}
	DelayedResponse = __NFUN_112__(DelayedResponse, OrderString[messageIndex]);
	MessageSound = OrderSound[messageIndex];
	return;
}
