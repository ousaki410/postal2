Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Stump.ConvertToLeftLeg'
function ConvertToLeftLeg()
{
	stumpindex = LeftLegI;
	// End:0x2A
	if(bSkirt)
	{
		SetStaticMesh(SkirtMeshes[int(LeftLegI)]);		
	}
	else
	{
		// End:0x49
		if(bFemale)
		{
			SetStaticMesh(FemaleMeshes[int(LeftLegI)]);			
		}
		else
		{
			SetStaticMesh(Meshes[int(LeftLegI)]);
		}
	}
	return;
}
