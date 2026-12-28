Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481971;
	b=42TmQv2YwTfbAE6iAl6BtBAse5BhEeVYnnVtwnhr+J1ECralqAvVi9xTz+dS5RcAq5JZ
	 JMhvhJlzrBje6sV39kqqeOkb0XeF7Yd7FZ8UgA97mZ0TqC4EWpCdlRbRi8kImB6nuRaHd
	 lw9Egd/D6lPAg9Cd2i5e5NLMKIdpI0II+sdqrSFK7VbBWrQZUftKqGiVJb0dyZK8+YzSt
	 ZUS1Hxb1AvdTfPyUPeBcH2F66Szof/9V+DvS5wT4yNlL7M/uOXQctcyGUj7X3vYX91LLT
	 f67In0yAkgxCAbKZGi2PTns/FVTPRlnggKjBbLD4rNuXMVV9FDPND0kXFx/P9MprKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481971;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ObY+lIkRN/mxdjIqiy0ne+aMKe5Sae/UVpVD5IK4NoE=;
	b=XC8dSwPEKR+X26D8oeEdYEp9GIK9w+lepCTVdsemTysyLyoVRNny0AJK1qId2TF48zIi
	 60GYAg0aU1AmbsxyUqW47KwAmBaaDDnKR4d+dmrDTpCxCHMjhtUpcv5vtR/+BKCpMG+iZ
	 1lm/gZcYrO8U+1ukUIPSokIKdg+X+94/3KiDsFXiCk38BSzSM46LR1pomnkUH/Egrh9ue
	 Y43al7iPDzD/d+h7vVYzFGVTA5I8pA56Ds0+n3xzMGL5ecFBi7yZDHwyDORJwbyiFi4Fn
	 uRl95KaSrI1i6Ga7oF5tRU24A7jQ6RmyNcJUOTSHcYoVsISQR2v529os/arcZQfVt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kJcCGnnU;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E518F606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 18:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E518F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kJcCGnnU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798481970; x=1830017970;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ObY+lIkRN/mxdjIqiy0ne+aMKe5Sae/UVpVD5IK4NoE=;
  b=kJcCGnnUWjkrIkGjncJqBuRhZJqPv0v4/PcFqcRxyGGDjBfErQSzjpQg
   VQ07Cgn/SwjvAv3U9Hg7Vre22zVFg4lvT+C+vkGTO5HAMy4fgW9FvdonQ
   SpsZhDhryg+9qP+PVFjp1Z0R3YM5dmitu46YFnK4A+ArkSijdhl8aUav7
   pwWng9KiG7Pk1V2ALxPw6MznDmSkHHJ8C7sXhsD6NvZ0c2N9vn9hiMeR7
   rsuFkB+/mB93g+tn9rLiEKOW4aSYO5ioP8JwfC7L8ls8ZSpB6OPmuVTSX
   +tLu/jacLe2962LzPsni9poren43tD5f8lgZVM2gq7AEw3VwQ+d/F/AEx
   g==;
X-CSE-ConnectionGUID: TKCKWH0uRci5TbLU6765oQ==
X-CSE-MsgGUID: ERBzbQ17TJm5IZg59d9Faw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7429951"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7429951"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 10:19:29 -0800
X-CSE-ConnectionGUID: FNXjTTLGRbyZ46eA8GdTLw==
X-CSE-MsgGUID: b3qGZi9gSayV/dPbgJ8yIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20157480"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 28 Dec 2026 10:19:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiFJd-000000003nr-30xg;
	Mon, 28 Dec 2026 18:19:25 +0000
Date: Mon, 28 Dec 2026 19:18:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 6/56]
 kernel/time/timekeeping.c:764:1-20: tk_update_leap_state_all() asserts
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or
 __must_hold_shared(&tk_core_lock)
Message-ID: <20261228191122.HAwFiHa8-lkp@intel.com>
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
commit: 1e087f246502e7c263b03f6c6e73e587173e761f [6/56] timekeeping: Use th=
e core timekeeper lock for auxiliary clock timekeepers
:::::: branch date: 9 hours ago
:::::: commit date: 12 hours ago
config: sparc64-randconfig-r2108-20261228 (https://download.01.org/0day-ci/=
archive/20261228/20261228191122.HAwFiHa8-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228191122.HAwFiHa8-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:764:1-20: tk_update_leap_state_all() asserts &=
tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_sh=
ared(&tk_core_lock)
>> kernel/time/timekeeping.c:843:1-20: timekeeping_restore_shadow() asserts=
 &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_hold_=
shared(&tk_core_lock)
>> kernel/time/timekeeping.c:851:1-20: timekeeping_update_from_shadow() ass=
erts &tk_core_lock is held but lacks __must_hold(&tk_core_lock) or __must_h=
old_shared(&tk_core_lock)

vim +764 kernel/time/timekeeping.c

833f32d763028c1 John Stultz                           2015-06-11  755 =20
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  756  /*
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  757   * L=
eap state update for both shadow and the real timekeeper
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  758   * S=
eparate to spare a full memcpy() of the timekeeper.
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  759   */
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  760  stat=
ic void tk_update_leap_state_all(struct tk_data *tkd)
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  761  {
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  762  	str=
uct timekeeper *tks =3D &tkd->shadow_timekeeper;
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  763 =20
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @764)=
 	lockdep_assert_held(&tk_core_lock);
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  765 =20
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  766  	tk_=
update_leap_state(tks);
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  767  	if =
(tkd->timekeeper.next_leap_ktime =3D=3D tks->next_leap_ktime)
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  768  		re=
turn;
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  769 =20
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  770  	wri=
te_seqcount_begin(&tkd->seq);
b272821c7fe55bd Hagen Paul Pfeifer                    2026-11-24  771  	tkd=
->timekeeper.next_leap_ktime =3D tks->next_leap_ktime;
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  772  	wri=
te_seqcount_end(&tkd->seq);
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  773  }
ae455cb7b8ad2c1 Anna-Maria Behnsen                    2024-10-09  774 =20
7c032df55703880 Thomas Gleixner                       2014-07-16  775  /*
7c032df55703880 Thomas Gleixner                       2014-07-16  776   * U=
pdate the ktime_t based scalar nsec members of the timekeeper
7c032df55703880 Thomas Gleixner                       2014-07-16  777   */
7c032df55703880 Thomas Gleixner                       2014-07-16  778  stat=
ic inline void tk_update_ktime_data(struct timekeeper *tk)
7c032df55703880 Thomas Gleixner                       2014-07-16  779  {
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  780  	u64=
 seconds;
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  781  	u32=
 nsec;
7c032df55703880 Thomas Gleixner                       2014-07-16  782 =20
7c032df55703880 Thomas Gleixner                       2014-07-16  783  	/*
7c032df55703880 Thomas Gleixner                       2014-07-16  784  	 * =
The xtime based monotonic readout is:
7c032df55703880 Thomas Gleixner                       2014-07-16  785  	 *	=
nsec =3D (xtime_sec + wtm_sec) * 1e9 + wtm_nsec + now();
7c032df55703880 Thomas Gleixner                       2014-07-16  786  	 * =
The ktime based monotonic readout is:
7c032df55703880 Thomas Gleixner                       2014-07-16  787  	 *	=
nsec =3D base_mono + now();
7c032df55703880 Thomas Gleixner                       2014-07-16  788  	 * =
=3D=3D> base_mono =3D (xtime_sec + wtm_sec) * 1e9 + wtm_nsec
7c032df55703880 Thomas Gleixner                       2014-07-16  789  	 */
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  790  	sec=
onds =3D (u64)(tk->xtime_sec + tk->wall_to_monotonic.tv_sec);
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  791  	nse=
c =3D (u32) tk->wall_to_monotonic.tv_nsec;
876e78818def298 Peter Zijlstra                        2015-03-19  792  	tk-=
>tkr_mono.base =3D ns_to_ktime(seconds * NSEC_PER_SEC + nsec);
f519b1a2e08c913 Thomas Gleixner                       2014-07-16  793 =20
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  794  	/*
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  795  	 * =
The sum of the nanoseconds portions of xtime and
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  796  	 * =
wall_to_monotonic can be greater/equal one second. Take
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  797  	 * =
this into account before updating tk->ktime_sec.
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  798  	 */
876e78818def298 Peter Zijlstra                        2015-03-19  799  	nse=
c +=3D (u32)(tk->tkr_mono.xtime_nsec >> tk->tkr_mono.shift);
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  800  	if =
(nsec >=3D NSEC_PER_SEC)
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  801  		se=
conds++;
9e3680b1750b9a6 Heena Sirwani                         2014-10-29  802  	tk-=
>ktime_sec =3D seconds;
fc6eead7c1e2e53 John Stultz                           2017-05-22  803 =20
fc6eead7c1e2e53 John Stultz                           2017-05-22  804  	/* =
Update the monotonic raw base */
0bcdc0987cce988 John Stultz                           2017-08-25  805  	tk-=
>tkr_raw.base =3D ns_to_ktime(tk->raw_sec * NSEC_PER_SEC);
7c032df55703880 Thomas Gleixner                       2014-07-16  806  }
7c032df55703880 Thomas Gleixner                       2014-07-16  807 =20
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  808  stat=
ic inline void tk_update_ns_to_cyc(struct timekeeper *tks, struct timekeepe=
r *tkc)
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  809  {
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  810  	str=
uct tk_read_base *tkrs =3D &tks->tkr_mono;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  811  	str=
uct tk_read_base *tkrc =3D &tkc->tkr_mono;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  812  	uns=
igned int shift;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  813 =20
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  814  	if =
(!IS_ENABLED(CONFIG_GENERIC_CLOCKEVENTS_COUPLED) ||
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  815  	   =
 !(tkrs->clock->flags & CLOCK_SOURCE_HAS_COUPLED_CLOCK_EVENT))
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  816  		re=
turn;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  817 =20
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  818  	if =
(tkrs->mult =3D=3D tkrc->mult && tkrs->shift =3D=3D tkrc->shift)
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  819  		re=
turn;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  820  	/*
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  821  	 * =
The conversion math is simple:
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  822  	 *
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  823  	 * =
     CS::MULT       (1 << NS_TO_CYC_SHIFT)
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  824  	 * =
  --------------- =3D ----------------------
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  825  	 * =
  (1 << CS:SHIFT)       NS_TO_CYC_MULT
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  826  	 *
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  827  	 * =
Ergo:
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  828  	 *
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  829  	 * =
  NS_TO_CYC_MULT =3D (1 << (CS::SHIFT + NS_TO_CYC_SHIFT)) / CS::MULT
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  830  	 *
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  831  	 * =
NS_TO_CYC_SHIFT has been set up in tk_setup_internals()
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  832  	 */
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  833  	shi=
ft =3D tkrs->shift + tks->cs_ns_to_cyc_shift;
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  834  	tks=
->cs_ns_to_cyc_mult =3D (u32)div_u64(1ULL << shift, tkrs->mult);
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  835  	tks=
->cs_ns_to_cyc_maxns =3D div_u64(tkrs->clock->mask, tks->cs_ns_to_cyc_mult);
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  836  }
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  837 =20
97e53792538dd89 Thomas Gleixner                       2024-10-09  838  /*
97e53792538dd89 Thomas Gleixner                       2024-10-09  839   * R=
estore the shadow timekeeper from the real timekeeper.
97e53792538dd89 Thomas Gleixner                       2024-10-09  840   */
97e53792538dd89 Thomas Gleixner                       2024-10-09  841  stat=
ic void timekeeping_restore_shadow(struct tk_data *tkd)
97e53792538dd89 Thomas Gleixner                       2024-10-09  842  {
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @843)=
 	lockdep_assert_held(&tk_core_lock);
97e53792538dd89 Thomas Gleixner                       2024-10-09  844  	mem=
cpy(&tkd->shadow_timekeeper, &tkd->timekeeper, sizeof(tkd->timekeeper));
97e53792538dd89 Thomas Gleixner                       2024-10-09  845  }
97e53792538dd89 Thomas Gleixner                       2024-10-09  846 =20
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  847  stat=
ic void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int ac=
tion)
cc06268c6a87db1 Thomas Gleixner                       2011-11-13  848  {
990518eb3a71c35 Thomas Gleixner                       2025-05-19  849  	str=
uct timekeeper *tk =3D &tkd->shadow_timekeeper;
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  850 =20
1e087f246502e7c Thomas Wei=C3=9Fschuh (Schneider Electric  2026-06-26 @851)=
 	lockdep_assert_held(&tk_core_lock);
1d72d7b5fd53592 Anna-Maria Behnsen                    2024-10-09  852 =20
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  853  	/*
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  854  	 * =
Block out readers before running the updates below because that
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  855  	 * =
updates VDSO and other time related infrastructure. Not blocking
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  856  	 * =
the readers might let a reader see time going backwards when
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  857  	 * =
reading from the VDSO after the VDSO update and then reading in
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  858  	 * =
the kernel from the timekeeper before that got updated.
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  859  	 */
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  860  	wri=
te_seqcount_begin(&tkd->seq);
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  861 =20
04397fe94ad6528 David Vrabel                          2013-06-27  862  	if =
(action & TK_CLEAR_NTP) {
f726a697d06102e John Stultz                           2012-07-13  863  		tk=
->ntp_error =3D 0;
740289e8596538a David Woodhouse                       2026-11-05  864  		tk=
->err_drain =3D 0;
869a55e662a080a David Woodhouse                       2026-06-21  865  		nt=
p_clear(tk->id, tk->cs_tick_adj);
cc06268c6a87db1 Thomas Gleixner                       2011-11-13  866  	}
48cdc135d4840aa Thomas Gleixner                       2013-02-21  867 =20
833f32d763028c1 John Stultz                           2015-06-11  868  	tk_=
update_leap_state(tk);
7c032df55703880 Thomas Gleixner                       2014-07-16  869  	tk_=
update_ktime_data(tk);
8c782acd3f47e21 Thomas Gleixner                       2025-05-19  870  	tk-=
>tkr_mono.base_real =3D tk->tkr_mono.base + tk->offs_real;
7c032df55703880 Thomas Gleixner                       2014-07-16  871 =20
4ea2cdc047462c3 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-11-30  872)=
 	if (timekeeper_is_core_tk(tk)) {
cd38bdb8e696a1a Thomas Gleixner                       2026-02-24  873  		tk=
_update_ns_to_cyc(tk, &tkd->timekeeper);
9bf2419fa7bffa1 Thomas Gleixner                       2014-09-06  874  		up=
date_vsyscall(tk);
9bf2419fa7bffa1 Thomas Gleixner                       2014-09-06  875  		up=
date_pvclock_gtod(tk, action & TK_CLOCK_WAS_SET);
9bf2419fa7bffa1 Thomas Gleixner                       2014-09-06  876 =20
4498e7467e9e441 Peter Zijlstra                        2015-03-19  877  		up=
date_fast_timekeeper(&tk->tkr_mono, &tk_fast_mono);
f09cb9a1808e35a Peter Zijlstra                        2015-03-19  878  		up=
date_fast_timekeeper(&tk->tkr_raw,  &tk_fast_raw);
338a698c2d2bc45 Thomas Wei=C3=9Fschuh (Schneider Electric  2026-11-30  879)=
 	} else {
380b84e168e57c5 Thomas Wei=C3=9Fschuh                      2025-07-01  880 =
 		vdso_time_update_aux(tk);
8c782acd3f47e21 Thomas Gleixner                       2025-05-19  881  	}
868a3e915f7f5eb Thomas Gleixner                       2015-04-14  882 =20
868a3e915f7f5eb Thomas Gleixner                       2015-04-14  883  	if =
(action & TK_CLOCK_WAS_SET)
868a3e915f7f5eb Thomas Gleixner                       2015-04-14  884  		tk=
->clock_was_set_seq++;
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  885 =20
d151832650ed989 John Stultz                           2015-06-11  886  	/*
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  887  	 * =
Update the real timekeeper.
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  888  	 *
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  889  	 * =
We could avoid this memcpy() by switching pointers, but that has
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  890  	 * =
the downside that the reader side does not longer benefit from
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  891  	 * =
the cacheline optimized data layout of the timekeeper and requires
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  892  	 * =
another indirection.
d7fc133bf91f713 Dennis Moshegov                       2026-07-24  893  	 *
d7fc133bf91f713 Dennis Moshegov                       2026-07-24  894  	 * =
Write xtime_sec first so that even if the memcpy() tears the store
d7fc133bf91f713 Dennis Moshegov                       2026-07-24  895  	 * =
data integrity is provided for ktime_get_real_seconds().
bc5b66c300b8754 Thomas Wei=C3=9Fschuh                      2026-09-03  896 =
 	 * The same goes for ktime_sec and ktime_get_seconds().
d151832650ed989 John Stultz                           2015-06-11  897  	 */
d7fc133bf91f713 Dennis Moshegov                       2026-07-24  898  	WRI=
TE_ONCE(tkd->timekeeper.xtime_sec, tk->xtime_sec);
bc5b66c300b8754 Thomas Wei=C3=9Fschuh                      2026-09-03  899 =
 	WRITE_ONCE(tkd->timekeeper.ktime_sec, tk->ktime_sec);
147ba943024e564 Anna-Maria Behnsen                    2024-10-09  900  	mem=
cpy(&tkd->timekeeper, tk, sizeof(*tk));
5aa6c43eca21a92 Anna-Maria Behnsen                    2024-10-09  901  	wri=
te_seqcount_end(&tkd->seq);
cc06268c6a87db1 Thomas Gleixner                       2011-11-13  902  }
cc06268c6a87db1 Thomas Gleixner                       2011-11-13  903 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
