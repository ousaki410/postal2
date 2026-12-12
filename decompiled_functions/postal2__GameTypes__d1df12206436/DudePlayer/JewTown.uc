Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.JewTown'
function JewTown()
{
	local @NULL checkpawn;

	// End:0xD2
	foreach __NFUN_313__(Class'Postal2Game.P2MoCapPawn', checkpawn)
	{
		// End:0xD1
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(checkpawn.bPlayer), __NFUN_119__(checkpawn.myHead, none)), __NFUN_119__(checkpawn.Controller, none)))
		{
			checkpawn.myHead.Setup(MikeJHeadMesh, MikeJHeadSkin, checkpawn.myHead.DrawScale3D, checkpawn.myHead.AmbientGlow);
			checkpawn.myDialog = P2GameInfo(Level.Game).GetDialogObj(MikeJDialog);
		}		
	}	
	return;
}
