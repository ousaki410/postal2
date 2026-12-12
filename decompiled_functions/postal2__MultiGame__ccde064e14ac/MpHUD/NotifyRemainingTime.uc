Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.NotifyRemainingTime'
simulated function NotifyRemainingTime()
{
	// End:0x194
	if(__NFUN_130__(__NFUN_119__(PlayerOwner.GameReplicationInfo, none), __NFUN_151__(PlayerOwner.GameReplicationInfo.RemainingTime, 0)))
	{
		// End:0x194
		if(__NFUN_130__(__NFUN_152__(PlayerOwner.GameReplicationInfo.RemainingTime, 300), __NFUN_155__(PlayerOwner.GameReplicationInfo.RemainingTime, LastReportedTime)))
		{
			LastReportedTime = PlayerOwner.GameReplicationInfo.RemainingTime;
			// End:0x150
			if(__NFUN_152__(PlayerOwner.GameReplicationInfo.RemainingTime, 30))
			{
				bTimeValid = __NFUN_132__(bTimeValid, __NFUN_151__(PlayerOwner.GameReplicationInfo.RemainingTime, 0));
				// End:0x107
				if(__NFUN_154__(PlayerOwner.GameReplicationInfo.RemainingTime, 30))
				{
					TellTime(30);					
				}
				else
				{
					// End:0x14D
					if(__NFUN_130__(bTimeValid, __NFUN_152__(PlayerOwner.GameReplicationInfo.RemainingTime, 10)))
					{
						TellTime(PlayerOwner.GameReplicationInfo.RemainingTime);
					}
				}				
			}
			else
			{
				// End:0x194
				if(__NFUN_180__(__NFUN_173__(float(PlayerOwner.GameReplicationInfo.RemainingTime), float(60)), float(0)))
				{
					TellTime(PlayerOwner.GameReplicationInfo.RemainingTime);
				}
			}
		}
	}
	return;
}
