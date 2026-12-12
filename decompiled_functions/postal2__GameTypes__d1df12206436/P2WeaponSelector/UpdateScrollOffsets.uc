Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.UpdateScrollOffsets'
function UpdateScrollOffsets()
{
	local float Delta;

	CurGroupRowPos = GetP2EUtils().VectorSpringInterp(DesGroupRowPos, CurGroupRowPos, Delta, 1024.0000000);
	CurCarouselPos = GetP2EUtils().VectorSpringInterp(DesCarouselPos, CurCarouselPos, Delta, 1024.0000000);
	CarouselAngle = GetP2EUtils().FloatSpringInterp(DesCarouselAngle, CarouselAngle, Delta, 1024.0000000);
	CurCarouselWLOffset = GetP2EUtils().FloatSpringInterp(DesCarouselWLOffset, CurCarouselWLOffset, Delta, 2048.0000000);
	CurGroupWLPos = GetP2EUtils().FloatSpringInterp(DesGroupWLPos, CurGroupWLPos, Delta, 1024.0000000);
	return;
}
