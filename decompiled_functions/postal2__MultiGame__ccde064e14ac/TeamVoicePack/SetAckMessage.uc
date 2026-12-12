Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.SetAckMessage'
function SetAckMessage()
{
	local int messageIndex;

	DelayedResponse = __NFUN_112__(__NFUN_112__(AckString[messageIndex], CommaText), GetCallSign(Recipient));
	__NFUN_280__(__NFUN_174__(2.0000000, __NFUN_195__()), false);
	Phrase[0] = AckSound[messageIndex];
	// End:0xBB
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(Recipient.TeamID, 0)), PlayerController(Owner).GameReplicationInfo.bTeamGame))
	{
		Phrase[1] = NameSound[Recipient.Team.TeamIndex];
	}
	return;
}
