Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MuzzleFlashAttachment.Visible.BeginState'
simulated function BeginState()
{
	local @NULL R;

	TickCount = 0;
	R = RelativeRotation;
	R.Roll = __NFUN_167__(65535);
	SetRelativeRotation(R);
	V = default.DrawScale3D;
	__NFUN_184__(V.Z, __NFUN_175__(__NFUN_195__(), 0.5000000));
	__NFUN_184__(V.X, __NFUN_175__(__NFUN_195__(), 0.5000000));
	__NFUN_184__(V.Y, __NFUN_175__(__NFUN_195__(), 0.5000000));
	SetDrawScale3D(V);
	bHidden = false;
	// End:0x124
	if(__NFUN_119__(Pawn(Owner), none))
	{
		pweap = P2Weapon(Pawn(Owner).Weapon);
		// End:0x124
		if(__NFUN_119__(pweap, none))
		{
			pweap.PickLightValues();
			LightBrightness = pweap.LightBrightness;
			LightSaturation = pweap.LightSaturation;
			LightHue = pweap.LightHue;
			LightRadius = pweap.LightRadius;
		}
	}
	return;
}
