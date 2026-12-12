Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BoltonEditor.GetPropertyMode'
function GetPropertyMode()
{
	local string ReturnValue;

	switch(CurrentProperty)
	{
		// End:0x1F
		case 0:
			return "PROP_DRAWSCALE_X";
		// End:0x37
		case 1:
			return "PROP_DRAWSCALE_Y";
		// End:0x4F
		case 2:
			return "PROP_DRAWSCALE_Z";
		// End:0x6F
		case 3:
			return "PROP_RELATIVE_LOCATION_X";
		// End:0x8F
		case 4:
			return "PROP_RELATIVE_LOCATION_Y";
		// End:0xAF
		case 5:
			return "PROP_RELATIVE_LOCATION_Z";
		// End:0xD3
		case 6:
			return "PROP_RELATIVE_ROTATION_PITCH";
		// End:0xF5
		case 7:
			return "PROP_RELATIVE_ROTATION_YAW";
		// End:0x118
		case 8:
			return "PROP_RELATIVE_ROTATION_ROLL";
		// End:0xFFFF
		default:
			return;
			break;
	}
}
