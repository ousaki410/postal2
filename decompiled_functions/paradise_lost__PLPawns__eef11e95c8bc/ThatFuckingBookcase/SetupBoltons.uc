Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ThatFuckingBookcase.SetupBoltons'
function SetupBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x11A [Loop If]
	if(__NFUN_150__(i, BookcaseBoltons.Length))
	{
		// End:0x110
		if(__NFUN_130__(__NFUN_130__(__NFUN_255__(BookcaseBoltons[i].BoneName, 'None'), __NFUN_255__(BookcaseBoltons[i].BoneName, 'None')), __NFUN_119__(BookcaseStaticMesh, none)))
		{
			bp = __NFUN_278__(Class'Postal2Game.BoltonPart');
			// End:0x110
			if(__NFUN_119__(bp, none))
			{
				AttachToBone(bp, BookcaseBoltons[i].BoneName);
				bp.SetDrawType(8);
				bp.SetStaticMesh(BookcaseStaticMesh);
				bp.SetDrawScale3D(BookcaseBoltons[i].Scale3D);
				bp.SetRelativeLocation(BookcaseBoltons[i].RelLoc);
				bp.SetRelativeRotation(BookcaseBoltons[i].RelRot);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	super(AWPerson).SetupBoltons();
	return;
}
