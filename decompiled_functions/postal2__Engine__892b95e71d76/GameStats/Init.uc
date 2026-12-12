Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.Init'
function Init()
{
	TempLog = __NFUN_278__(Class'Engine.FileLog');
	// End:0x66
	if(__NFUN_119__(TempLog, none))
	{
		LogFileName = __NFUN_112__("Stats", FullTimeDateNoSpace());
		__NFUN_231__(__NFUN_112__("Output Game stats to: ", LogFileName));
		TempLog.OpenLog(LogFileName);		
	}
	else
	{
		__NFUN_231__("Could not spawn Temporary Stats log");
		__NFUN_279__();
	}
	return;
}
