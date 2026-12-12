Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.ImageServer.Query'
event Query()
{
	local @NULL Request;

	Image = __NFUN_127__(Request.URI, 1);
	// End:0x65
	if(__NFUN_132__(__NFUN_122__(__NFUN_234__(__NFUN_235__(Image), 4), ".JPG"), __NFUN_122__(__NFUN_234__(__NFUN_235__(Image), 5), ".JPEG")))
	{
		Response.SendStandardHeaders("image/jpeg", true);		
	}
	else
	{
		// End:0x99
		if(__NFUN_122__(__NFUN_234__(__NFUN_235__(Image), 4), ".GIF"))
		{
			Response.SendStandardHeaders("image/gif", true);			
		}
		else
		{
			// End:0xCD
			if(__NFUN_122__(__NFUN_234__(__NFUN_235__(Image), 4), ".BMP"))
			{
				Response.SendStandardHeaders("image/bmp", true);				
			}
			else
			{
				Response.HTTPError(404);
				return;
			}
		}
	}
	Response.IncludeBinaryFile(__NFUN_112__("images/", Image));
	return;
}
