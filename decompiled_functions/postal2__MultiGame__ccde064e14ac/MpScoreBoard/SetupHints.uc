Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.SetupHints'
function SetupHints()
{
	local int i;

	NumGameHints = AddHints();
	existing = AllHints.Length;
	i = 0;
	J0x1F:

	// End:0x69 [Loop If]
	if(__NFUN_150__(i, MpHintMax))
	{
		AllHints.Insert(__NFUN_146__(existing, i), 1);
		AllHints[__NFUN_146__(existing, i)] = MpHints[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F;
	}
	// End:0x95
	if(__NFUN_132__(__NFUN_150__(CurrentGenericHint, NumGameHints), __NFUN_153__(CurrentGenericHint, AllHints.Length)))
	{
		CurrentGenericHint = NumGameHints;
	}
	// End:0xB8
	if(__NFUN_132__(__NFUN_150__(CurrentGameHint, 0), __NFUN_153__(CurrentGameHint, NumGameHints)))
	{
		CurrentGameHint = 0;
	}
	// End:0xDB
	if(__NFUN_132__(__NFUN_150__(CurrentUserHint, 0), __NFUN_153__(CurrentUserHint, NumGameHints)))
	{
		CurrentUserHint = 0;
	}
	return;
}
