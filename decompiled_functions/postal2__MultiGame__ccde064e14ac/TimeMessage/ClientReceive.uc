Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TimeMessage.ClientReceive'
static simulated function ClientReceive()
{
	local @NULL P;

	N = TranslateSwitch(N);
	// End:0x3E
	if(__NFUN_151__(N, 0))
	{
		MpPlayer(P).PlayAnnouncement(default.TimeSound[N], 1, true);
	}
	return;
}
