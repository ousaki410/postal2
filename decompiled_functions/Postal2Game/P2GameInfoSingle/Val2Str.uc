Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.Val2Str'
static function Val2Str()
{
	local int iVal;

	strVal = __NFUN_112__("", string(iVal));
	iCurDigitWeight = 1;
	J0x18:

	// End:0x57 [Loop If]
	if(__NFUN_151__(iWidth, 1))
	{
		__NFUN_159__(iCurDigitWeight, float(10));
		// End:0x4D
		if(__NFUN_150__(iVal, iCurDigitWeight))
		{
			strVal = __NFUN_112__("0", strVal);
		}
		__NFUN_166__(iWidth);
		// [Loop Continue]
		goto J0x18;
	}
	return strVal;
	return;
}
