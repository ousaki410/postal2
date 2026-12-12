Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.UseSkin'
static function UseSkin()
{
	local @NULL P;

	TheSkin = Material(DynamicLoadObject(SkinName, Class'Engine.Material'));
	// End:0x228
	if(__NFUN_119__(TheSkin, none))
	{
		TheMesh = GetMesh(P, MeshName);
		// End:0x228
		if(__NFUN_119__(TheMesh, none))
		{
			P.SetMySkin(TheSkin);
			P.SetMyMesh(TheMesh);
			P.MyBody = Body;
			P.bIsFat = false;
			P.bIsTall = false;
			// End:0xC9
			if(__NFUN_154__(int(Body), int(2)))
			{
				P.bIsFat = true;				
			}
			else
			{
				// End:0xEA
				if(__NFUN_154__(int(Body), int(3)))
				{
					P.bIsTall = true;
				}
			}
			P.MyGender = Gender;
			P.bIsFemale = false;
			// End:0x130
			if(__NFUN_154__(int(Gender), int(2)))
			{
				P.bIsFemale = true;
			}
			P.MyRace = Race;
			P.bIsBlack = false;
			P.bIsMexican = false;
			P.bIsAsian = false;
			P.bIsHindu = false;
			P.bIsFanatic = false;
			switch(Race)
			{
				// End:0x1B9
				case 2:
					P.bIsBlack = true;
					// End:0x220
					break;
				// End:0x1D2
				case 3:
					P.bIsMexican = true;
					// End:0x220
					break;
				// End:0x1EB
				case 4:
					P.bIsAsian = true;
					// End:0x220
					break;
				// End:0x204
				case 5:
					P.bIsHindu = true;
					// End:0x220
					break;
				// End:0x21D
				case 6:
					P.bIsFanatic = true;
					// End:0x220
					break;
				// End:0xFFFF
				default:
					break;
			}
			bSuccess = true;
		}
	}
	return bSuccess;
	return;
}
