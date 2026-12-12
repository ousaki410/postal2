Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.SetClientAckMessage'
function SetClientAckMessage()
{
	local int messageIndex;

	messageIndex = __NFUN_251__(messageIndex, 0, __NFUN_147__(numAcks, 1));
	// End:0x49
	if(__NFUN_119__(Recipient, none))
	{
		DelayedResponse = __NFUN_112__(__NFUN_112__(AckString[messageIndex], CommaText), GetCallSign(Recipient));		
	}
	else
	{
		DelayedResponse = AckString[messageIndex];
	}
	MessageSound = AckSound[messageIndex];
	// End:0xEE
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Recipient, none), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_154__(Recipient.TeamID, 0)), PlayerController(Owner).GameReplicationInfo.bTeamGame))
	{
		Phrase[1] = NameSound[Recipient.Team.TeamIndex];
	}
	return;
}
