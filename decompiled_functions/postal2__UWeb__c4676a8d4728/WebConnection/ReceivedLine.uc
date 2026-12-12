Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebConnection.ReceivedLine'
function ReceivedLine()
{
	local string S;

	// End:0x15
	if(__NFUN_122__(S, ""))
	{
		EndOfHeaders();		
	}
	else
	{
		// End:0x37
		if(__NFUN_124__(__NFUN_128__(S, 4), "GET "))
		{
			ProcessGet(S);			
		}
		else
		{
			// End:0x5A
			if(__NFUN_124__(__NFUN_128__(S, 5), "POST "))
			{
				ProcessPost(S);				
			}
			else
			{
				// End:0x7D
				if(__NFUN_124__(__NFUN_128__(S, 5), "HEAD "))
				{
					ProcessHead(S);					
				}
				else
				{
					// End:0x9C
					if(__NFUN_119__(Request, none))
					{
						Request.ProcessHeaderString(S);
					}
				}
			}
		}
	}
	return;
}
