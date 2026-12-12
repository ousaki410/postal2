Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_ChangeLoggingStatus.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x30
	foreach C.__NFUN_304__(Class'FPSGame.ScriptedSequence', S)
	{
		S.bLoggingEnabled = bAllowLogging;		
	}	
	return false;
	return;
}
