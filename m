Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483831;
	b=x3C4k53hTY4kQFy/hN0AXGlZwe2RuHilfekDO9I+dA1hXtffql+/TFuZ3M9vq0U3RILL
	 CPTtnK7weQOIj6tdPLeOaSQf5SzldhA3OP+kdblCn2F6/QFSMzBxLSzNsruYCSEnptrki
	 phUt35EFsL361+vmYAonVnK4/C9cXLAjZjlljCvKHr8P/U5VrTeUlFa1RAGSmoq6DQHQY
	 N7YvXjPPpe3iDY/isNzJtiwBG6/O1wD9BXFGSILx8IxqOIFYdNg7Rbe6BZqcCy0FQoshM
	 bsWjpooY/6rmDkZFKuSoY8zwLVzT7t7kh90o9p4ao2/hmGOZg5NzPRBRoCqQsYIS16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xP/2tp8tNLH1mf1LnUG4zVBZrQXSeBZc1HMNM+8Sl7E=;
	b=LW/BlJs3S8o8sT42ilr5CK2YOdFEsKW/CZCK4E9A/6HHLiO85/6qQqp2wrre5p45lXuW
	 zTvSUYAZ+i1MDBmb1/k+RXsFYN3lLW9gBLTzXMwo+JFVwS7gTH4Kc2+pjn5dr0B9fcj7T
	 NbYleEd9EASA+/H3RyluUYF0xndjXG3VinP6U627HnBbgkN352IFkIzfCiyXDk2yZV/TE
	 3VoR6cggWLV7uzI62+5030yfC41I+nOZ1+3v9PKMqV+qTYZ/T/Ye/n2qxFWIdN0lUwL10
	 sZZ9J50uSDcGiIP/15vhZxTsFBP7ihfsmzCWr7+M1CurOJ3eqCUN28dvY/UWuyUfmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU70Rfj6;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA185606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 18:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA185606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU70Rfj6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798483831; x=1830019831;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=xP/2tp8tNLH1mf1LnUG4zVBZrQXSeBZc1HMNM+8Sl7E=;
  b=lU70Rfj6tDfrIReBkAEqlofBSQznkGSxM/l/5ZglF1+GntZ0+TLEV+os
   cw8UJ4mKJELSFPrWfyO2COu8rnffxXWedTG0PzMrG1dNNaCSC4E0cXLJ9
   i8gPn2u08CqJeJKn7+kAJA2Z9tfHdDZXdASeyIPsGhGsaNjTlggo2qgmZ
   ccPDFa2X7nviYxQp+Czi4LA7efG7roaSo2JxKzUv5MNzOZyavC75RjDbe
   SAbTYdjzXzvVoIxUBkcUSg0XOpfc6791l6IQQ1TyNETOMbqlbN6q6Be2P
   +QWz+3LVuIUrZDVgyCy+IJDAnh2ZcPuUPivQolIJJfOMdUTbp2a2KS4+a
   A==;
X-CSE-ConnectionGUID: x/pQfF/3R4eVePuHIvuJoA==
X-CSE-MsgGUID: cv/aQDiXRgal8zkFmuj8Ww==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7424806"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7424806"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 10:50:30 -0800
X-CSE-ConnectionGUID: uU6eIBcvRM2nNP0WGhmyLg==
X-CSE-MsgGUID: 9qD0GYeAQaq55s3nq86HBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20176285"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 28 Dec 2026 10:50:29 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiFne-000000003oX-3gy7;
	Mon, 28 Dec 2026 18:50:26 +0000
Date: Mon, 28 Dec 2026 19:50:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 7/56]
 kernel/time/timekeeping.c:3340:1-20: tk_aux_update_clocksource() asserts
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or
 __must_hold_shared(&tk_core_lock)
Message-ID: <20261228194532.6bxRysSo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh (Schneider Electric)" <thomas.weissschuh@linutro=
nix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/auxclock-nanosleep
head:   d5affc603ede669f9b92c093144b37805e8fd384
commit: 03ee480265573dfce15cc63db7ca3fe567e4b7e5 [7/56] timekeeping: Move t=
he timerkeeper lock out of per-timekeeper data
:::::: branch date: 10 hours ago
:::::: commit date: 13 hours ago
config: sparc64-randconfig-r2108-20261228 (https://download.01.org/0day-ci/=
archive/20261228/20261228194532.6bxRysSo-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228194532.6bxRysSo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   kernel/time/timekeeping.c:763:1-20: tk_update_leap_state_all() asserts &=
tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_sh=
ared(&tk_core_lock)
   kernel/time/timekeeping.c:842:1-20: timekeeping_restore_shadow() asserts=
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_=
shared(&tk_core_lock)
   kernel/time/timekeeping.c:850:1-20: timekeeping_update_from_shadow() ass=
erts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_h=
old_shared(&tk_core_lock)
>> kernel/time/timekeeping.c:3340:1-20: tk_aux_update_clocksource() asserts=
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_=
shared(&tk_core_lock)
>> kernel/time/timekeeping.c:3360:1-20: tk_aux_advance() asserts &tk_core_l=
ock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_=
core_lock)

vim +3340 kernel/time/timekeeping.c

05bc6e6290f91d2 Thomas Gleixner                       2025-06-25  3333 =20
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3334  /* =
Invoked from timekeeping after a clocksource change */
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3335  sta=
tic void tk_aux_update_clocksource(void)
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3336  {
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3337  	un=
signed long active =3D READ_ONCE(aux_timekeepers);
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3338  	un=
signed int id;
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3339 =20
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @3340=
) 	lockdep_assert_held(&tk_core_lock);
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  3341=
)=20
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3342  	fo=
r_each_set_bit(id, &active, BITS_PER_LONG) {
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3343  		s=
truct tk_data *tkd =3D &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3344  		s=
truct timekeeper *tks =3D &tkd->shadow_timekeeper;
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3345 =20
777ebc89fd29f44 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-11-30  3346=
) 		if (!timekeeper_is_clock_valid(tks))
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3347  			=
continue;
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3348 =20
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3349  		t=
imekeeping_forward_now(tks);
ba546d3d895c519 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-03-11  3350=
) 		tk_setup_internals(tks, tk_core.timekeeper.tkr_raw.clock);
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3351  		t=
imekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3352  	}
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3353  }
9f7729480a2c771 Thomas Gleixner                       2025-06-25  3354 =20
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3355  sta=
tic void tk_aux_advance(void)
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3356  {
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3357  	un=
signed long active =3D READ_ONCE(aux_timekeepers);
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3358  	un=
signed int id;
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3359 =20
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @3360=
) 	lockdep_assert_held(&tk_core_lock);
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  3361=
)=20
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3362  	/*=
 Lockless quick check to avoid extra cache lines */
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3363  	fo=
r_each_set_bit(id, &active, BITS_PER_LONG) {
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3364  		s=
truct tk_data *aux_tkd =3D &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3365 =20
777ebc89fd29f44 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-11-30  3366=
) 		if (timekeeper_is_clock_valid(&aux_tkd->shadow_timekeeper))
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3367  			=
__timekeeping_advance(aux_tkd, TK_ADV_TICK);
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3368  	}
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3369  }
e6d4c00719a6b1d Thomas Gleixner                       2025-06-25  3370 =20

:::::: The code at line 3340 was first introduced by commit
:::::: 1e087f246502e7c263b03f6c6e73e587173e761f timekeeping: Use the core t=
imekeeper lock for auxiliary clock timekeepers

:::::: TO: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@li=
nutronix.de>
:::::: CC: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@li=
nutronix.de>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
