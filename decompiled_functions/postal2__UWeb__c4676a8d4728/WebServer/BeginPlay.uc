Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.WebServer.BeginPlay'
function BeginPlay()
{
	local int i;

	// End:0x58
	if(__NFUN_129__(bEnabled))
	{
		__NFUN_231__("Webserver is not enabled.  Set bEnabled to True in Advanced Options.");
		__NFUN_279__();
		return;
	}
	super(Actor).BeginPlay();
	i = 0;
	J0x65:

	// End:0x136 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x86
		if(__NFUN_122__(Applications[i], ""))
		{
			// [Explicit Break]
			goto J0x136;
		}
		ApplicationClass = Class<WebApplication>(DynamicLoadObject(Applications[i], Class'Core.Class'));
		// End:0x12C
		if(__NFUN_119__(ApplicationClass, none))
		{
			ApplicationObjects[i] = new (none) ApplicationClass;
			ApplicationObjects[i].Level = Level;
			ApplicationObjects[i].WebServer = self;
			ApplicationObjects[i].Path = ApplicationPaths[i];
			ApplicationObjects[i].Init();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x65;
	}
	J0x136:

	// End:0x1A8
	if(__NFUN_122__(ServerName, ""))
	{
		GetLocalIP(L);
		S = IpAddrToString(L);
		i = __NFUN_126__(S, ":");
		// End:0x18F
		if(__NFUN_155__(i, -1))
		{
			S = __NFUN_128__(S, i);
		}
		ServerURL = __NFUN_112__("http://", S);		
	}
	else
	{
		ServerURL = __NFUN_112__("http://", ServerName);
	}
	// End:0x1E3
	if(__NFUN_155__(ListenPort, 80))
	{
		ServerURL = __NFUN_112__(__NFUN_112__(ServerURL, ":"), string(ListenPort));
	}
	BindPort(ListenPort);
	Listen();
	return;
}
