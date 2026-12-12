Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.AddOperator'
function AddOperator()
{
	local @NULL AddCashOp;

	bDoAdd = true;
	i = 0;
	J0x0F:

	// End:0x8F [Loop If]
	if(__NFUN_150__(i, MyOperators.Length))
	{
		// End:0x85
		if(__NFUN_114__(MyOperators[i], AddCashOp))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(" trying to duplicate operator ", string(AddCashOp)), " already at spot "), string(i)));
			bDoAdd = false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	// End:0xC4
	if(bDoAdd)
	{
		i = MyOperators.Length;
		MyOperators.Insert(i, 1);
		MyOperators[i] = AddCashOp;		
	}
	else
	{
		i = -1;
	}
	return i;
	return;
}
