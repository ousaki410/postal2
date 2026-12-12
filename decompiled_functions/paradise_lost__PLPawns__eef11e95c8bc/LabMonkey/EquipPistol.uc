Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.EquipPistol'
function EquipPistol()
{
	PistolBolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
	// End:0x67
	if(__NFUN_119__(PistolBolton, none))
	{
		PistolBolton.SetStaticMesh(PistolStaticMesh);
		PistolBolton.SetDrawType(8);
		AttachToBone(PistolBolton, PistolBone);
		// End:0x67
		if(__NFUN_119__(PistolMuzzleFlashClass, none))
		{
			PistolMuzzleFlash = __NFUN_278__(PistolMuzzleFlashClass);
		}
	}
	bMonkeyHasPistol = true;
	return;
}
