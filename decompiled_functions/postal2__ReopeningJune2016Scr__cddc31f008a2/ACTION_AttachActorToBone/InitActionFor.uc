Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:56 Names Offset:64 Exports Count:26 Exports Offset:6520 Imports Count:29 Imports Offset:6317
GUID:DD5F8309486FAF36BA7E138B47DD2A07
Generations Count:1
Performing command: 'obj decompile ReopeningJune2016Scr.ACTION_AttachActorToBone.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x87
	if(__NFUN_255__(AttachmentTag, 'None'))
	{
		// End:0x86
		foreach C.__NFUN_304__(Class'Engine.Actor', A, AttachmentTag)
		{
			// End:0x85
			if(__NFUN_119__(A, none))
			{
				// End:0x68
				if(__NFUN_129__(Detach))
				{
					C.Pawn.AttachToBone(A, BoneName);
					// End:0x85
					continue;
				}
				C.Pawn.DetachFromBone(A);
			}			
		}		
	}
	return false;
	return;
}
