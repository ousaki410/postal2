Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.SetupCatchProjectile'
function SetupCatchProjectile()
{
	local @NULL catchme;

	MyBone = __NFUN_278__(Class'FPSGame.AnimNotifyActor', MyPawn);
	// End:0x1DB
	if(__NFUN_119__(MyBone, none))
	{
		// End:0xEA
		if(__NFUN_119__(catchme.Mesh, none))
		{
			MyBone.SetDrawType(2);
			MyBone.LinkMesh(catchme.Mesh);
			// End:0xE7
			if(__NFUN_151__(catchme.Skins.Length, 0))
			{
				MyBone.Skins.Insert(0, catchme.Skins.Length);
				i = 0;
				J0x9B:

				// End:0xE7 [Loop If]
				if(__NFUN_150__(i, catchme.Skins.Length))
				{
					MyBone.Skins[i] = catchme.Skins[i];
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x9B;
				}
			}			
		}
		else
		{
			MyBone.SetStaticMesh(catchme.StaticMesh);
			// End:0x18E
			if(__NFUN_151__(catchme.Skins.Length, 0))
			{
				MyBone.Skins.Insert(0, catchme.Skins.Length);
				i = 0;
				J0x142:

				// End:0x18E [Loop If]
				if(__NFUN_150__(i, catchme.Skins.Length))
				{
					MyBone.Skins[i] = catchme.Skins[i];
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x142;
				}
			}
		}
		MyPawn.AttachToBone(MyBone, MouthBone);
		rel.Roll = 16000;
		rel.Yaw = 16000;
		MyBone.SetRelativeRotation(rel);
	}
	return;
}
