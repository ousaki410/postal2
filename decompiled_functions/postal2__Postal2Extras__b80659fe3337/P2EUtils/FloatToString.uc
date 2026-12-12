Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.FloatToString'
static final function FloatToString()
{
	local float Value;

	Precision = __NFUN_251__(Precision, 1, 6);
	// End:0x34
	if(__NFUN_176__(Value, float(0)))
	{
		IntString = "-";
		__NFUN_182__(Value, float(-1));
	}
	IntPart = int(Value);
	FloatPart = __NFUN_175__(Value, float(IntPart));
	IntString = __NFUN_112__(IntString, string(IntPart));
	FloatString = string(int(__NFUN_171__(FloatPart, __NFUN_170__(float(10), float(Precision)))));
	J0x87:

	// End:0xAB [Loop If]
	if(__NFUN_150__(__NFUN_125__(FloatString), Precision))
	{
		FloatString = __NFUN_112__("0", FloatString);
		// [Loop Continue]
		goto J0x87;
	}
	return __NFUN_112__(__NFUN_112__(IntString, "."), FloatString);
	return;
}
