Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.SetOtherMessage'
function SetOtherMessage()
{
	local int messageIndex;

	// End:0x20
	if(__NFUN_155__(int(OtherDelayed[messageIndex]), 0))
	{
		__NFUN_280__(__NFUN_174__(3.0000000, __NFUN_195__()), false);
	}
	DelayedResponse = __NFUN_112__(DelayedResponse, otherstring[messageIndex]);
	MessageSound = OtherSound[messageIndex];
	return;
}
