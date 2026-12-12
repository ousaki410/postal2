Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.SitAssist.SetupFor'
function SetupFor()
{
	local name DisableTag;

	// End:0x14
	if(__NFUN_254__(DisableTag, 'None'))
	{
		__NFUN_279__();
		return;
	}
	// End:0x4E
	foreach __NFUN_304__(Class'Engine.Actor', CheckA, DisableTag)
	{
		DisabledMeshes.Insert(0, 1);
		DisabledMeshes[0] = CheckA;
		CheckA.__NFUN_262__(false, false, false);		
	}	
	Tag = DisableTag;
	CheckRadius = Rad;
	return;
}
