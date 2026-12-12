Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.CTFScoreboard.AddHints'
function AddHints()
{
	local int ReturnValue;

	existing = AllHints.Length;
	i = 0;
	J0x13:

	// End:0x5D [Loop If]
	if(__NFUN_150__(i, CTFHintMax))
	{
		AllHints.Insert(__NFUN_146__(existing, i), 1);
		AllHints[__NFUN_146__(existing, i)] = CTFHints[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x13;
	}
	i = AllHints.Length;
	super.AddHints();
	return i;
	return;
}
