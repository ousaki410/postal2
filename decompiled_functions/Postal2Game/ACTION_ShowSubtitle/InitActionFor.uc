Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ACTION_ShowSubtitle.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x39
	foreach C.__NFUN_304__(Class'Engine.SubtitleManager', S)
	{
		// End:0x38
		if(__NFUN_119__(S, none))
		{
			S.ShowSubtitle(SubtitleTag);
		}		
	}	
	return false;
	return;
}
