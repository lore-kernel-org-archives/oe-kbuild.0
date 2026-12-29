Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530234;
	b=S8K4rsCw6PSQAUUNpFLt8niOGxSXKDGDh47To0sXmn/gdRgnSYciZyldEg8g6C30QVoS
	 yBTcew8XehQQeOS8UbIvgD44TEgjv580KUor/CN9Hb7jrsuVAgdh1g+M9jJZvXFwUNOQx
	 CM10A5IlbyTNWVe/cFb+XtX6msZWBTsp0r3ENh7onWtl6+po/UpFaLxIUlemshHGUTpVw
	 6kggJQ9HNrGJDS8gtpnCDpUa6RuFyfXLtGs2Es7nSVE9j/VBDPSRSIsTV66N0U+oaMTxO
	 fDb4dgiYegcHP0icsaYerb6zlLed7mYQLUYLXoy8Dx6Wf94VYqcrvFxGP70cqbHXryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M9SqkYU2YbKdn1d4L+P2vi+yAJw3d4fJysBdcTju0bI=;
	b=tzoML+hZxb11yLFj1Tm19+w6DONz1eajPNl8kq8TOkvcEb9WZtjndKcS5RBnKHNqxFVb
	 wHOXkl/YJDWncumqPhnpCwgHg1yyhei6uzIc0b1LuAtQQFawj+d6EJRtwyENdoqV1t7Q9
	 ZZ2l9F7OkqYOkTylzcioM1JmEZlyR8CqTRxH3eSL6fECSBjBltimtsSqEg2JO0vs/X7F4
	 2XA0K0mcwIAO7PMemBU0WvU8dPBK3dFnGgTF7sNewt8G6IqvlHKnMHwvbxP8YQxHwSgyd
	 t3LkCcjn3KJi99GQt22RdR25zae9Jqnz3H14vfqk9BFZilFOWfT95U6rTG+9vUOuVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TxaJAKbg;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D518606A683
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D518606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TxaJAKbg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798530234; x=1830066234;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=M9SqkYU2YbKdn1d4L+P2vi+yAJw3d4fJysBdcTju0bI=;
  b=TxaJAKbgZq8VAnzPU06m4ey2VAxqNHB72O+8pgqjLBhvluW/b2lDSp0o
   G2uXA0TOz1EXrNofbRTTzMIGjYzn32RftfK/q0ttrctN2YMU/jUVY194M
   Rb/CloPxXfhXFdASHRWKOHviGYmKO+mMKfHfQ+moy8bmS04EstXKrSPuF
   Opf0ZiVKYj+jvDX1T5MX/UYjAlkx3wgndqqo1r8ixJExZb6EcDwkeWkdv
   CVKgjqZI6qo4UPx+fabsFit4P0TtWHNQAkj5yKpXQ8tFpYg+BOUTWpDPJ
   BjVj8fYPTGobdDoX6dw7DNipRo4XPLFOk67bSXJNg9zmx/L+HiCGYacTo
   Q==;
X-CSE-ConnectionGUID: Q+MfTKgcQoOP3I4sb+bjZQ==
X-CSE-MsgGUID: 6PR9PtUVQGOVn2j0G5jzNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7480815"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7480815"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:43:53 -0800
X-CSE-ConnectionGUID: +9Fxyws5Tjq6eyUMWgWlPQ==
X-CSE-MsgGUID: H9QCK9MlRQGmx5Sd6dDCww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20571642"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 28 Dec 2026 23:43:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRs5-00000000483-1Igw;
	Tue, 29 Dec 2026 07:43:49 +0000
Date: Tue, 29 Dec 2026 08:43:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20:
 xe_gt_sriov_pf_config_force_sched_priority_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mu...
Message-ID: <20261229083832.YbIMY6NR-lkp@intel.com>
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
commit: fbbf73a81b845ea6fd40688a63570298298d03c1 drm/xe/pf: Force new VFs p=
rorities only once
date:   9 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229083832.YbIMY6NR-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: fbbf73a81b84 ("drm/xe/pf: Force new VFs prorities only once")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229083832.YbIMY6NR-lkp@intel.com/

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

7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2552 =20
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2553  /**
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2554   * xe_gt_sriov_pf_config=
_force_sched_priority_locked() - Force update scheduling priority.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2555   * @gt: the &xe_gt
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2556   * @priority: new schedu=
ling priority to set
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2557   *
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2558   * This function allows =
to update cached values of the scheduling priorities of all
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2559   * VFs (and PF) as resul=
t of applying the `GUC_KLV_VGT_POLICY_SCHED_IF_IDLE`_ policy.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2560   *
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2561   * This function can onl=
y be called on PF.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2562   */
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2563  void xe_gt_sriov_pf_conf=
ig_force_sched_priority_locked(struct xe_gt *gt, u32 priority)
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2564  {
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2565  	unsigned int total_vfs =
=3D 1 + xe_gt_sriov_pf_get_totalvfs(gt);
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2566  	struct xe_gt_sriov_conf=
ig *config;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2567  	unsigned int n;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2568 =20
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2569  	xe_gt_assert(gt, IS_SRI=
OV_PF(gt_to_xe(gt)));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02 @2570  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2571 =20
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2572  	for (n =3D 0; n < total=
_vfs; n++) {
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2573  		config =3D pf_pick_vf_=
config(gt, VFID(n));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2574  		config->sched_priority=
 =3D priority;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2575  	}
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2576 =20
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2577  	pf_config_bulk_set_u32_=
done(gt, PFID, 1 + total_vfs, priority,
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2578  				    pf_get_sched_pri=
ority, "scheduling priority",
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2579  				    sched_priority_u=
nit, n, 0);
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2580  }
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2581 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
