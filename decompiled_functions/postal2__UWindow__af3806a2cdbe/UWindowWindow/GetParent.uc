Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.GetParent'
final function GetParent()
{
	local Class ParentClass;

	P = ParentWindow;
	J0x0B:

	// End:0x7A [Loop If]
	if(__NFUN_119__(P, Root))
	{
		// End:0x44
		if(bExactClass)
		{
			// End:0x41
			if(__NFUN_114__(P.Class, ParentClass))
			{
				return P;
			}			
		}
		else
		{
			// End:0x63
			if(__NFUN_258__(P.Class, ParentClass))
			{
				return P;
			}
		}
		P = P.ParentWindow;
		// [Loop Continue]
		goto J0x0B;
	}
	return none;
	return;
}
