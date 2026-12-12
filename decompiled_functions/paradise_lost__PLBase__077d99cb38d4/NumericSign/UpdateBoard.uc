Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NumericSign.UpdateBoard'
function UpdateBoard()
{
	local string StrPrice;

	i = 0;
	J0x07:

	// End:0x3A [Loop If]
	if(__NFUN_150__(i, DigitSkinIndex.Length))
	{
		Skins[DigitSkinIndex[i]] = DigitMaterials[0];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	StrPrice = string(CurrentValue);
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "updating value to"), StrPrice));
	i = 0;
	J0x6F:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(StrPrice)))
	{
		// End:0xCC
		if(__NFUN_152__(__NFUN_147__(__NFUN_125__(StrPrice), i), DigitSkinIndex.Length))
		{
			Skins[DigitSkinIndex[__NFUN_147__(__NFUN_147__(__NFUN_125__(StrPrice), i), 1)]] = DigitMaterials[int(__NFUN_127__(StrPrice, i, 1))];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x6F;
	}
	return;
}
