Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.ServerInfo'
function ServerInfo()
{
	local string Out;

	tab = __NFUN_112__("", __NFUN_236__(9));
	siServerName = GRI.ServerName;
	siAdminName = GRI.AdminName;
	siAdminEmail = GRI.AdminEmail;
	ReplaceText(siServerName, tab, "_");
	ReplaceText(siAdminName, tab, "_");
	ReplaceText(siAdminEmail, tab, "_");
	Out = __NFUN_112__(__NFUN_112__(Header(), "SI"), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, siServerName), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, TimeZone()), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, siAdminName), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, siAdminEmail), __NFUN_236__(9));
	Out = __NFUN_112__(Out, __NFUN_236__(9));
	flags = "";
	ReplaceText(flags, tab, "_");
	Out = __NFUN_112__(Out, flags);
	Logf(Out);
	return;
}
