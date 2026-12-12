Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.KillerMessagePlus.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x0E
	if(__NFUN_114__(RelatedPRI_1, none))
	{
		return "";
	}
	// End:0x1C
	if(__NFUN_114__(RelatedPRI_2, none))
	{
		return "";
	}
	// End:0x4E
	if(__NFUN_123__(RelatedPRI_2.PlayerName, ""))
	{
		return __NFUN_168__(__NFUN_168__(default.YouKilled, RelatedPRI_2.PlayerName), default.YouKilledTrailer);
	}
	return;
}
