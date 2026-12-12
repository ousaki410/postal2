Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.NewGame'
function NewGame()
{
	local string Out;

	Init();
	tab = __NFUN_112__("", __NFUN_236__(9));
	ngTitle = Level.Title;
	ngAuthor = Level.Author;
	ngGameGameName = Level.Game.GameName;
	ReplaceText(ngTitle, tab, "_");
	ReplaceText(ngAuthor, tab, "_");
	ReplaceText(ngGameGameName, tab, "_");
	GRI = Level.Game.GameReplicationInfo;
	Out = __NFUN_112__(__NFUN_112__(Header(), "NG"), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, FullTimeDate()), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, TimeZone()), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, MapName()), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, ngTitle), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, ngAuthor), __NFUN_236__(9));
	Out = __NFUN_112__(__NFUN_112__(Out, string(Level.Game.Class)), __NFUN_236__(9));
	Out = __NFUN_112__(Out, ngGameGameName);
	tmp = "";
	i = 0;
	// End:0x1F2
	foreach __NFUN_304__(Class'Engine.Mutator', MyMutie)
	{
		// End:0x1D0
		if(__NFUN_123__(tmp, ""))
		{
			tmp = __NFUN_112__(__NFUN_112__(tmp, "|"), string(MyMutie.Class));			
		}
		else
		{
			tmp = __NFUN_112__("", string(MyMutie.Class));
		}
		__NFUN_165__(i);		
	}	
	// End:0x256
	foreach __NFUN_304__(Class'Engine.GameRules', MyRules)
	{
		// End:0x234
		if(__NFUN_123__(tmp, ""))
		{
			tmp = __NFUN_112__(__NFUN_112__(tmp, "|"), string(MyRules.Class));			
		}
		else
		{
			tmp = __NFUN_112__("", string(MyRules.Class));
		}
		__NFUN_165__(i);		
	}	
	// End:0x29A
	if(__NFUN_151__(i, 0))
	{
		ReplaceText(tmp, tab, "_");
		Out = __NFUN_112__(__NFUN_112__(__NFUN_112__(Out, __NFUN_236__(9)), "Mutators="), tmp);
	}
	Logf(Out);
	return;
}
