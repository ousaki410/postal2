Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.LogUsage'
function LogUsage()
{
	local int i;

	__NFUN_231__("=========================================================");
	__NFUN_231__("ChamelHead Usage Statistics");
	__NFUN_231__("=========================================================");
	__NFUN_231__("Skin usage");
	i = 0;
	J0xAE:

	// End:0xF5 [Loop If]
	if(__NFUN_150__(i, 500))
	{
		// End:0xEB
		if(__NFUN_151__(SkinRefCounts[i], 0))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__("   ", string(SkinRefCounts[i])), "   "));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAE;
	}
	return;
}
