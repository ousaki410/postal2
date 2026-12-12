Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.GetMatchHint'
function GetMatchHint()
{
	// End:0xF0
	if(__NFUN_130__(__NFUN_119__(PlayerOwner, none), __NFUN_119__(PlayerOwner.PlayerReplicationInfo, none)))
	{
		// End:0xCB
		if(__NFUN_181__(float(OldDeathCount), PlayerOwner.PlayerReplicationInfo.Deaths))
		{
			OldDeathCount = int(PlayerOwner.PlayerReplicationInfo.Deaths);
			// End:0x9C
			if(__NFUN_176__(__NFUN_195__(), 0.6600000))
			{
				__NFUN_161__(CurrentGameHint, 2);
				// End:0x8E
				if(__NFUN_153__(CurrentGameHint, NumGameHints))
				{
					CurrentGameHint = 0;
				}
				CurrentHint = CurrentGameHint;				
			}
			else
			{
				__NFUN_161__(CurrentGenericHint, 2);
				// End:0xC0
				if(__NFUN_153__(CurrentGenericHint, AllHints.Length))
				{
					CurrentGenericHint = NumGameHints;
				}
				CurrentHint = CurrentGenericHint;
			}
		}
		MatchHintText1 = AllHints[CurrentHint];
		MatchHintText2 = AllHints[__NFUN_146__(CurrentHint, 1)];
	}
	return;
}
