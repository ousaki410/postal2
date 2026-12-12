Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFBase.BeginPlay'
function BeginPlay()
{
	super(Actor).BeginPlay();
	bHidden = false;
	myFlag = __NFUN_278__(FlagType, self);
	// End:0x70
	if(__NFUN_114__(myFlag, none))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " could not spawn flag of type '"), string(FlagType)), "' at "), string(Location)));
		return;		
	}
	else
	{
		myFlag.HomeBase = self;
		myFlag.TeamNum = DefenderTeamIndex;
	}
	return;
}
