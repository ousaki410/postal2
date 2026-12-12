Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.FindRandomNode'
function FindRandomNode()
{
	local @NULL cur;

	// End:0x1D
	if(bUseFullList)
	{
		// End:0x1D
		if(__NFUN_151__(Max, 32))
		{
			Max = 32;
		}
	}
	i = __NFUN_167__(Max);
	J0x2A:

	// End:0x53 [Loop If]
	if(__NFUN_151__(i, 0))
	{
		cur = cur.NextNode;
		__NFUN_166__(i);
		// [Loop Continue]
		goto J0x2A;
	}
	return cur;
	return;
}
