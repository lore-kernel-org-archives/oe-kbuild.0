Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485693;
	b=HXoDQQN7NLwx5SJYfZKFtzQ5dim8K6Rn7+TAYk8KJFNGU5XyRxl/tiQHRqikeJkcDykK
	 k5VgmKK28GVNO9Etu5lGNjWWbWS90lvrr4HEaomG0aC0Lpk7Lbxt3goTpDbpk8iGgA4c8
	 A4prl/OpXRXHxT2wiIADktT0I8Iuq34Eyty2JtX8utDIrMfm3r/N5H8EAPi9So9Amf4fC
	 r+NtEnUmuZRaiKqdK1gMR1p4gvYP+TX3v8xdUGiQRkQtGufhyXvSIpPH86XpB3pLs6maH
	 XNqTtt/uRpp4fGkVdM/IMxk7FocT/+PTd9+TecbuHArb7KRfIKAcmfMdrCHnae2H3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1E0OgFZn5y371LojZ8CmVfEs2bmWuo8U8C3pRUHbPW8=;
	b=AFwp0ouEoV9AytxWg2Q9vvzYOGdbX9BQ5UzHsBugs1Zg74b8r1uVCO7BFKBaoajA32lM
	 pYwcdyV8S4ll1AB5A2dWOo19zHxbdXfAnSrzFXrp6JV4nthtH6EAqkF0QmuRNAC67y6k8
	 whIwrPEkFTvEvxWHd1+Imh2dX8WWWYx/RuVkLgbhvcajDE6wNRMcoaNGEguGRr2/kLHz7
	 QXHgOc1jBucz/3gjatCxPKf++JeNKRGt1QOnU8kRJHFszK312Xyxjl1KUq/JtcXJviQ6j
	 B4DgZI7meI+0jbgcpauOLdKab5YrLd1B6JZ4ceuIGyPbEsCaVGp6DUc+hoDGW5VxhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FklbR6Al;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BA2606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 19:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FklbR6Al
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798485692; x=1830021692;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=1E0OgFZn5y371LojZ8CmVfEs2bmWuo8U8C3pRUHbPW8=;
  b=FklbR6Alc9kk0KsMrbakiE38AWCpqMWTBAJVCZmUrqwAfKoBMs8cIWXO
   J9YVtBil8c07owKRZpIz79zMZzI2/9Rw56XJ6sI0+PhZFE4YdMtMTDWto
   O2PIkkHw+S+brBJlnuRo//7BvrIjscYLNFyIA2GlxZ8bqXryNC+NzSgEh
   rmMAzdo7RV6gL+j+wp2KATx2kglhfs6/j5O5DTXqPDxGw+EHTPc1XnGK4
   3sAY6lEq7+2xAkD2kpf++CMRebFA28UOuvFyQ/FL54aMczSWoH035Jdi/
   B7BXtAX+h7VI6sb+RTOGa0NJ1T6wIk/Y4QgKP/0W1jAvwwua4hF/zN3gm
   g==;
X-CSE-ConnectionGUID: khttVuMSReSlFQbcyg3prw==
X-CSE-MsgGUID: nlzFCEXFShaQKc3FeUoE1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7336984"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7336984"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 11:21:31 -0800
X-CSE-ConnectionGUID: 1xVEDC+RQUevKFzW7U0Asw==
X-CSE-MsgGUID: mD1cA0T4RIekJasY19LzPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22016774"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 28 Dec 2026 11:21:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiGHf-000000003ot-0tHK;
	Mon, 28 Dec 2026 19:21:27 +0000
Date: Mon, 28 Dec 2026 20:20:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 19/56]
 kernel/time/timekeeping.c:282:1-20: tk_aux_update_core_mono_conv() asserts
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or
 __must_hold_shared(&tk_core_lock)
Message-ID: <20261228201854.JgNwC3mr-lkp@intel.com>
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
commit: ab656ac688bc336a16d03a883b91e3176487febc [19/56] timekeeping: Maint=
ain conversion parameters between auxiliary and the system monotonic clock
:::::: branch date: 11 hours ago
:::::: commit date: 13 hours ago
config: sparc64-randconfig-r2108-20261228 (https://download.01.org/0day-ci/=
archive/20261228/20261228201854.JgNwC3mr-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228201854.JgNwC3mr-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:282:1-20: tk_aux_update_core_mono_conv() asser=
ts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hol=
d_shared(&tk_core_lock)
   kernel/time/timekeeping.c:1042:1-20: tk_update_leap_state_all() asserts =
&tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_s=
hared(&tk_core_lock)
   kernel/time/timekeeping.c:1121:1-20: timekeeping_restore_shadow() assert=
s &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold=
_shared(&tk_core_lock)
   kernel/time/timekeeping.c:1129:1-20: timekeeping_update_from_shadow() as=
serts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_=
hold_shared(&tk_core_lock)
   kernel/time/timekeeping.c:3620:1-20: tk_aux_update_clocksource() asserts=
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_=
shared(&tk_core_lock)
   kernel/time/timekeeping.c:3640:1-20: tk_aux_advance() asserts &tk_core_l=
ock is held but lacks __must_hold(&tk_core_lock) or __must_hold_shared(&tk_=
core_lock)

vim +282 kernel/time/timekeeping.c

ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  269)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  270)=
 static void tk_aux_update_core_mono_conv(struct timekeeper *aux_tk, bool c=
lock_was_set)
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  271)=
 {
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  272)=
 	struct tk_aux_mono_conv *mono_conv, updated_mono_conv;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  273)=
 	const struct timekeeper *core_tk;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  274)=
 	bool clock_valid, do_update;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  275)=
 	ktime_t mono_base, aux_base;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  276)=
 	ktime_t mono_now, aux_now;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  277)=
 	u64 mono_nsecs, aux_nsecs;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  278)=
 	u32 mono_mult, aux_mult;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  279)=
 	ktime_t deviation;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  280)=
 	u64 cycles;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  281)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @282)=
 	lockdep_assert_held(&tk_core_lock);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  283)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  284)=
 	core_tk =3D &tk_core.shadow_timekeeper;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  285)=
 	mono_conv =3D &tk_offsets.conv_aux[aux_tk->id - TIMEKEEPER_AUX_FIRST];
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  286)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  287)=
 	/* Both timekeepers are guaranteed to use the same clocksource. */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  288)=
 	cycles =3D tk_clock_read(&core_tk->tkr_mono);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  289)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  290)=
 	/* Take synchronized current monotonic and auxiliary timestamps. */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  291)=
 	mono_base =3D core_tk->tkr_mono.base;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  292)=
 	mono_nsecs =3D timekeeping_cycles_to_ns(&core_tk->tkr_mono, cycles);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  293)=
 	mono_now =3D ktime_add_ns(mono_base, mono_nsecs);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  294)=
 	mono_mult =3D core_tk->tkr_mono.mult;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  295)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  296)=
 	aux_base =3D ktime_add(aux_tk->tkr_mono.base, aux_tk->offs_aux);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  297)=
 	aux_nsecs =3D timekeeping_cycles_to_ns(&aux_tk->tkr_mono, cycles);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  298)=
 	aux_now =3D ktime_add_ns(aux_base, aux_nsecs);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  299)=
 	aux_mult =3D aux_tk->tkr_mono.mult;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  300)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  301)=
 	if (clock_was_set) {
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  302)=
 		/* When the clock was set or enabled, the existing parameters are wrong.=
 */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  303)=
 		do_update =3D true;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  304)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  305)=
 	} else if (ktime_sub(mono_now, mono_conv->mono_base) > TK_AUX_MONO_CONV_R=
EFRESH_PERIOD_NS) {
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  306)=
 		/*
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  307)=
 		 * The conversions are only accurate in a limited range around mono_base.
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  308)=
 		 * Make sure the base time is not too old for this to become an issue.
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  309)=
 		 * Checking this for the monotonic clock delta is sufficient,
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  310)=
 		 * as the auxiliary clock delta can not be much larger.
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  311)=
 		 */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  312)=
 		do_update =3D true;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  313)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  314)=
 	} else {
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  315)=
 		/*
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  316)=
 		 * The scaled math used in the conversion of the timestamp deltas is imp=
recise.
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  317)=
 		 * For larger deltas the error also becomes larger. To avoid the errors =
becoming
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  318)=
 		 * observable for the user, update the conversion parameters when the de=
viation
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  319)=
 		 * becomes too big.
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  320)=
 		 */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  321)=
 		deviation =3D ktime_sub(ktime_mono_to_aux(mono_conv, mono_now), aux_now);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  322)=
 		do_update =3D abs(deviation) >=3D TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  323)=
 	}
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  324)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  325)=
 	if (!do_update)
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  326)=
 		return;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  327)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  328)=
 	clock_valid =3D aux_tk->clock_valid;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  329)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  330)=
 	if (clock_valid) {
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  331)=
 		updated_mono_conv =3D *mono_conv;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  332)=
 		/* Perform the divisions outside of the tk_core.seq critical section. */
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  333)=
 		tk_aux_capture_mono_conv(&updated_mono_conv,
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  334)=
 					 mono_now, mono_mult, aux_now, aux_mult);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  335)=
 	}
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  336)=
=20
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  337)=
 	write_seqcount_begin(&tk_core.seq);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  338)=
 	tk_offsets.seq++;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  339)=
 	__assign_bit(aux_tk->id - TIMEKEEPER_AUX_FIRST, tk_offsets.conv_aux_valid=
, clock_valid);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  340)=
 	if (clock_valid)
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  341)=
 		*mono_conv =3D updated_mono_conv;
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  342)=
 	write_seqcount_end(&tk_core.seq);
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  343)=
 }
ab656ac688bc336 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26  344)=
=20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
