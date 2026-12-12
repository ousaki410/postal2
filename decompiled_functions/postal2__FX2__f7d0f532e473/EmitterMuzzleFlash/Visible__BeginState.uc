Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.EmitterMuzzleFlash.Visible.BeginState'
simulated function BeginState()
{
	local @NULL R;

	TickCount = 0;
	R = RelativeRotation;
	R.Roll = __NFUN_167__(65535);
	SetRelativeRotation(R);
	return;
}
