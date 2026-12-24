// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.GaryDummy.PostBeginPlay

event PostBeginPlay()
{
	__NFUN_259__('g_idle_1');
	myHead = __NFUN_278__(Class'PLPawns.PLGary'.default.HeadClass, self,, Location,, Class'PLPawns.PLGary'.default.HeadSkin);
	myHead.LinkMesh(Class'PLPawns.PLGary'.default.HeadMesh);
	myHead.AmbientGlow = AmbientGlow;
	AttachToBone(myHead, 'MALE01 head');
	myHead.SetRelativeRotation(rot(0, -16384, 16384));
	myHead.SetRelativeLocation(vect(-0.8000000, 0.0000000, 0.0000000));
	return;
}
