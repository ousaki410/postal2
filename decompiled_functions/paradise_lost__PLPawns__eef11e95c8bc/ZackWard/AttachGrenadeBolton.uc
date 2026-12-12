Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWard.AttachGrenadeBolton'
function AttachGrenadeBolton()
{
	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(__NFUN_255__(GrenadeBoltonBone, 'None'), __NFUN_255__(GrenadeBoltonBone, 'None')), __NFUN_119__(GrenadeStaticMesh, none)))
	{
		GrenadeBolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
		// End:0xA3
		if(__NFUN_119__(GrenadeBolton, none))
		{
			GrenadeBolton.SetDrawType(8);
			GrenadeBolton.SetStaticMesh(GrenadeStaticMesh);
			GrenadeBolton.SetRelativeRotation(GrenadeRelativeRotation);
			GrenadeBolton.SetRelativeLocation(GrenadeRelativeLocation);
			AttachToBone(GrenadeBolton, GrenadeBoltonBone);
		}
	}
	return;
}
