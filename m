Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562346;
	b=hcCISnP0Z2X1hawXW41KMDceFi2SyVdOgmVuzUmyj4RVirELY7m5MUHHfT0IHcma27xq
	 pdqC3dw/vCYY5CBRXQZsjknDzIw+jDWV5M+14Wkpo0/ZYEWFthMQkgTW72ac7vJP4SNie
	 iN37EHfNzBQbmpVFJnlOOrLvvZaTKf7QXNIs/5RMNHAzGWPu8eDoxqAUNO//zZt2Yb8u/
	 dr1V9HqjX0K+BgXPVko7GwOjyxwTrmNiaGuRbsagwvxxYJReq+W4RkHnDVtETraUVQvyi
	 AcIaTTgk9tjrC/Hh8E6+scNNHxgzuiXlmbEHin4KXyoDwI0yifLhKu/bgt+R6YetcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u2DpKNA+QD8FpDx73UqigjRfpxhepAFqmnCMzVfarBc=;
	b=gkhVkstuJe6F7h8us7tbnwwQC6kzBhlRRkSxeSSnnBDbrl01BymhQRJvSSFdXdR12wg6
	 gLmDn/2fEMe32xXO339Rtoy/JEcWJUnZh6YPmJD6gAdWYOm6TjvcHfUBO7LWu5lu6MKa7
	 gIGp7X9AnF4PQ5UGYzpvUW0JslGVDCjObLvfFqlW40lZmP2KAlfrggTl58xtbdyZjYgVq
	 Up868jLHlA7sAve1WfsO+IjedEMtrN0h1U/ytwnbyOc+3eXRHi7AIp7c6hrm+GOO6/liv
	 GldhhpO3aiFGsRqIVuRIoqfuDeLV0Q1ZQus6SbaV81SjK29v4lUckdHt2oRGzH2tKYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6LrGlSS;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B07606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 16:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6LrGlSS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798562345; x=1830098345;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Rm/2AwexqUAERy7Czd4hgIbF3NAU5PM1XAbN10Fsa0c=;
  b=Q6LrGlSSeiHH+6nkQcMOMVnYLwlvWGrrqm61JFy67RHQzXeYFAhjcblc
   2vZUMYbwxww+yj9Z7jPO5mYKZMw6JUowFG8m6krGBndGaEA0qD+sZxTe6
   6dMQ+g/eMtJPv3xkyLbQ6SltyNFgk1tGgMRRcSVGLsjJNoXkcjqT2ob9t
   7bc3sfVaXIoTtcnyLZ+gea9hb+gj6GZx9tIMkmIsCs76BPuvAWdlz5hPm
   GVHGt2u1oCdlTBWxD3Y4l0Qbfc1VGsRfwe2BrmEzRa/JbUfd3hgmQxKeG
   3w19s8FI52QI03ea7zcanjl94QPAh4gMtEYGDfHHJzjG3zxksjnUFQStY
   w==;
X-CSE-ConnectionGUID: v0yJbxYKR7amxkLZWGRASg==
X-CSE-MsgGUID: 9QVZdjQbQp6HGwcEgDqX0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1157952"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="1157952"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:39:04 -0800
X-CSE-ConnectionGUID: JCKua5FFQ7+nCjBe8zLrkw==
X-CSE-MsgGUID: yc3UVOOgREWac2SZk5uBEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20346574"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 08:39:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiaE0-000000004Gt-1hfI;
	Tue, 29 Dec 2026 16:39:00 +0000
Date: Tue, 29 Dec 2026 17:39:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2640:1-20:
 xe_gt_sriov_pf_config_set_sched_priority_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mute...
Message-ID: <20261229173210.Hjgn9G0O-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
CC: "Piotr Pi=C3=B3rkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 8968890fcccb6032b1f85afa73850f9b690ee350 drm/xe/pf: Add _locked var=
iant of the priority config function
date:   4 months ago
:::::: branch date: 23 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229173210.Hjgn9G0O-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 8968890fcccb ("drm/xe/pf: Add _locked variant of the priority conf=
ig function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229173210.Hjgn9G0O-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() as=
serts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_s=
riov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex=
(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_conf=
ig_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:879:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:890:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:922:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1244:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1255:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1286:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1532:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1543:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1674:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1817:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1867:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1886:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2187:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2226:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2253:1-20: pf_bulk_set_exec_q=
uantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_h=
old(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_m=
aster_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2420:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2458:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2485:1-20: pf_bulk_set_preemp=
t_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __mus=
t_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_p=
f_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2640:1-20: xe_gt_sriov_pf_con=
fig_set_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is =
held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_=
shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2703:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2719:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2904:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +2640 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2624 =20
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2625  /**
8968890fcccb603 Michal Wajdeczko 2026-09-11  2626   * xe_gt_sriov_pf_config=
_set_sched_priority_locked() - Configure scheduling priority.
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2627   * @gt: the &xe_gt
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2628   * @vfid: the VF identif=
ier
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2629   * @priority: requested =
scheduling priority
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2630   *
8968890fcccb603 Michal Wajdeczko 2026-09-11  2631   * This function can onl=
y be called on PF with the master mutex hold.
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2632   *
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2633   * Return: 0 on success =
or a negative error code on failure.
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2634   */
8968890fcccb603 Michal Wajdeczko 2026-09-11  2635  int xe_gt_sriov_pf_confi=
g_set_sched_priority_locked(struct xe_gt *gt, unsigned int vfid,
8968890fcccb603 Michal Wajdeczko 2026-09-11  2636  						    u32 priority)
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2637  {
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2638  	int err;
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2639 =20
8968890fcccb603 Michal Wajdeczko 2026-09-11 @2640  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
8968890fcccb603 Michal Wajdeczko 2026-09-11  2641 =20
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2642  	err =3D pf_provision_sc=
hed_priority(gt, vfid, priority);
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2643 =20
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2644  	return pf_config_set_u3=
2_done(gt, vfid, priority,
8968890fcccb603 Michal Wajdeczko 2026-09-11  2645  				      pf_get_sched_p=
riority(gt, vfid),
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2646  				      "scheduling pr=
iority", sched_priority_unit, err);
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2647  }
7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2648 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
