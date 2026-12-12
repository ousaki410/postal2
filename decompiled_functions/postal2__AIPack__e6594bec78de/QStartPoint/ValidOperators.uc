Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.ValidOperators'
function ValidOperators()
{
	local bool ReturnValue;

	J0x00:
	// End:0x3F [Loop If]
	if(__NFUN_150__(i, MyOperators.Length))
	{
		// End:0x35
		if(MyOperators[i].__NFUN_281__('WaitForCustomers'))
		{
			bValid = true;
			// [Explicit Break]
			goto J0x3F;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x00;
	}
	J0x3F:

	return bValid;
	return;
}
