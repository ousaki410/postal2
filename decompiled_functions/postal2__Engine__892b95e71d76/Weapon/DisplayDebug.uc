Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.DisplayDebug'
simulated function DisplayDebug()
{
	local @NULL Canvas;

	Canvas.SetDrawColor(0, 255, 0);
	Canvas.__NFUN_465__(__NFUN_112__("WEAPON ", GetItemName(string(self))));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	t = __NFUN_112__(__NFUN_112__(__NFUN_112__("     STATE: ", string(__NFUN_284__())), " Timer: "), string(TimerCounter));
	// End:0xBE
	if(__NFUN_151__(int(default.ReloadCount), 0))
	{
		t = __NFUN_112__(__NFUN_112__(t, " Reload Count: "), string(ReloadCount));
	}
	Canvas.__NFUN_465__(t, false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	// End:0x14B
	if(__NFUN_154__(int(DrawType), int(8)))
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     StaticMesh ", string(StaticMesh)), " AmbientSound "), string(AmbientSound)), false);		
	}
	else
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     Mesh ", string(Mesh)), " AmbientSound "), string(AmbientSound)), false);
	}
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	// End:0x275
	if(__NFUN_119__(Mesh, none))
	{
		GetAnimParams(0, Anim, frame, Rate);
		t = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     AnimSequence ", string(Anim)), " Frame "), string(frame)), " Rate "), string(Rate));
		// End:0x23E
		if(bAnimByOwner)
		{
			t = __NFUN_112__(t, " Anim by Owner");
		}
		Canvas.__NFUN_465__(t, false);
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);
	}
	// End:0x2CB
	if(__NFUN_114__(AmmoType, none))
	{
		Canvas.__NFUN_465__("ERROR - NO AMMUNITION");
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);		
	}
	else
	{
		AmmoType.DisplayDebug(Canvas, YL, YPos);
	}
	return;
}
