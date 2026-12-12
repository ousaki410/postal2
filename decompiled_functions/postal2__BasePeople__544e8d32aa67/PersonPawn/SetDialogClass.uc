Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.SetDialogClass'
function SetDialogClass()
{
	// End:0x4C
	if(__NFUN_114__(DialogClass, none))
	{
		// End:0x2A
		if(__NFUN_114__(Skins[0], ColemansCrewSkin))
		{
			DialogClass = Class'BasePeople.DialogMaleBlack';			
		}
		else
		{
			// End:0x41
			if(bIsFemale)
			{
				DialogClass = Class'BasePeople.DialogFemale';				
			}
			else
			{
				DialogClass = Class'BasePeople.DialogMale';
			}
		}
	}
	return;
}
