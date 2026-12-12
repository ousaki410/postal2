Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:56 Names Offset:64 Exports Count:26 Exports Offset:6520 Imports Count:29 Imports Offset:6317
GUID:DD5F8309486FAF36BA7E138B47DD2A07
Generations Count:1
Performing command: 'obj decompile ReopeningJune2016Scr.ACTION_SetActorHidden.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x50
	if(__NFUN_255__(ActorTag, 'None'))
	{
		// End:0x4F
		foreach C.__NFUN_304__(Class'Engine.Actor', A, ActorTag)
		{
			// End:0x4E
			if(__NFUN_119__(A, none))
			{
				A.bHidden = bHidden;
			}			
		}		
	}
	return false;
	return;
}
