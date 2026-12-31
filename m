Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692115;
	b=2AJGbjbHhLo0Q8M2LFY0gWXf19fe4a59RSg9Wf3K5WqIuxaw884onTCOfcwSnU5xMBgk
	 p/WQFMwkJPHG3z8YqYTXrrFzrF5RkJEVJbu7MaUjUsDl/8vF3vreXVMuwvUfUYSKeouWF
	 kKonQ8dOVk8jsxCvVWYSE2QoptGP4dnPv74hQSkrEx/w7qOh3qgqn5YQHOEcc6MwS9RD+
	 QTKV5VgyNWdegQomGAxYBtruOapvHtD2xCRgkOFvkT8hRrdcO2nnxpLYTvYYXaHod5AjF
	 GRWkPtrExXpc1qX+OzZxsBO0RB68S6F/NiH44/etOiBkogVsma+78WZQRgIUBmgOdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692115;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U3y5mYfaDZ1GQoEwp1WEMyHbN23MODit/9G+KiqFIHc=;
	b=ft42vsM6TNMZYjUI4AqkBkWUifODK4gObs1KitX9Ys2039T7q9bf6GDOkgVR8syu+Ize
	 XiLakEkwNLbGYNbG1tKTD/KFGwxvEN6SPIT/CoOpXoPye8h57rYnwTQGcarm8rNXbgQt6
	 ySZeGwO9BuH4p0nJNnrhKRlHJF5UygP353+IMhyTSN/bM4hJ+u0COdFv1/Jgg4m5jt2vk
	 Ft6VsqyQ36tmYBfe5fLjxEJufhe2UGSaNlcBy6YTU20e/wOcz/5oGm1yXPm5PrHzvV71/
	 Sto6LBjyImFoJqP2kGeO5+dyxPP6q3phdSTFxXWB/ImHb/Q5jGu9iSYa8ZdqyE41ZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=crcYBqOo;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0CB606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 04:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=crcYBqOo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798692114; x=1830228114;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=U3y5mYfaDZ1GQoEwp1WEMyHbN23MODit/9G+KiqFIHc=;
  b=crcYBqOoljCM6nqxiTiCj12g0yc8rjiXBVk5SMdLXFW7XXiKW8x61l1a
   tGU6mktAOS+vQeUEWraMwJ8MFsFytmUEKyG//f1zeBfkAI2gngTDUX/hz
   aUQTLUGGpSGJiNbb8zZ34HmoA/9QeBW/4nXKVdxrF4NFYXxKq+avL8+Qp
   p1l7m4bn8IU6i5FF+m3D3AJlhsA50gyhbOMZIaGlqiVmA1Q6/4slphft4
   OOrewuU5W1soj/Q12nUqssa7xOmGRjxV3NWT0P0jPqnpILMqpJUXV1lDm
   r17mbk6MbzPEo/Kb0x/hCarnLeScKsvpQERiAmiATbkdAbsUoyRNKyUaY
   w==;
X-CSE-ConnectionGUID: YJaeEbwqTd6526VRoIEW1g==
X-CSE-MsgGUID: 24GXEiMwQCG+mMip07GJIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7744393"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7744393"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 20:41:54 -0800
X-CSE-ConnectionGUID: looTn1OvSkearqOE79elUg==
X-CSE-MsgGUID: b1SEefqyTr2iJ2yUztSgaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="18644390"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 30 Dec 2026 20:41:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj7z3-000000000Gx-2KLY;
	Thu, 31 Dec 2026 04:41:49 +0000
Date: Thu, 31 Dec 2026 05:41:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20:
 xe_gt_sriov_pf_config_force_sched_priority_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mu...
Message-ID: <20261231053812.lTwGApIU-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: fbbf73a81b845ea6fd40688a63570298298d03c1 drm/xe/pf: Force new VFs p=
rorities only once
date:   9 months ago
:::::: branch date: 27 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231053812.lTwGApIU-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: fbbf73a81b84 ("drm/xe/pf: Force new VFs prorities only once")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231053812.lTwGApIU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:415:1-20: pf_push_vf_cfg() as=
serts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_s=
riov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex=
(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:450:1-20: pf_get_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_set_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:850:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:861:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:893:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1198:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1209:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1240:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1469:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1480:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1611:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1804:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1823:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2097:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2136:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2172:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) =
is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_ho=
ld_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2312:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2350:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2386:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(g=
t) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must=
_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2586:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2673:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +2570 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

7dbed0fdb18ca1 Michal Wajdeczko 2024-11-06  2552 =20
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2553  /**
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2554   * xe_gt_sriov_pf_config_=
force_sched_priority_locked() - Force update scheduling priority.
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2555   * @gt: the &xe_gt
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2556   * @priority: new schedul=
ing priority to set
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2557   *
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2558   * This function allows t=
o update cached values of the scheduling priorities of all
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2559   * VFs (and PF) as result=
 of applying the `GUC_KLV_VGT_POLICY_SCHED_IF_IDLE`_ policy.
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2560   *
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2561   * This function can only=
 be called on PF.
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2562   */
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2563  void xe_gt_sriov_pf_confi=
g_force_sched_priority_locked(struct xe_gt *gt, u32 priority)
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2564  {
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2565  	unsigned int total_vfs =
=3D 1 + xe_gt_sriov_pf_get_totalvfs(gt);
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2566  	struct xe_gt_sriov_confi=
g *config;
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2567  	unsigned int n;
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2568 =20
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2569  	xe_gt_assert(gt, IS_SRIO=
V_PF(gt_to_xe(gt)));
fbbf73a81b845e Michal Wajdeczko 2026-04-02 @2570  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2571 =20
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2572  	for (n =3D 0; n < total_=
vfs; n++) {
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2573  		config =3D pf_pick_vf_c=
onfig(gt, VFID(n));
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2574  		config->sched_priority =
=3D priority;
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2575  	}
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2576 =20
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2577  	pf_config_bulk_set_u32_d=
one(gt, PFID, 1 + total_vfs, priority,
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2578  				    pf_get_sched_prio=
rity, "scheduling priority",
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2579  				    sched_priority_un=
it, n, 0);
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2580  }
fbbf73a81b845e Michal Wajdeczko 2026-04-02  2581 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
