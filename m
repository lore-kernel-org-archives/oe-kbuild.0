Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730417;
	b=xLO3z3VvdqaWCZyUV0t1Gz5Lnei9ZgzsOgqfSHGXB0NzZ6BDanymx5/9+qjA9GuaKuqR
	 pJ2eQtu78HRVvglc9ihSo9C50FRret9S1FnTA+i6T8zdJOTUvsaY1Yfq4LCiblalLfeEo
	 klQXBY6xLxBbaygdgBKlGEMq+pUBXdkQr90YtALJwoaTGv1IbzI7vJWVcXLGBRVOVIjA2
	 hzNdimNE1ust8fKmKwTDrSuyU8dNDMeE120jfU8suGgaS/cSECTXPlwfMesk+nzqZrVyx
	 ORuTmbfQPXt8jEwfiW0Wp62BzExePxzny/su2s4spAwwFkTrEJhYmRtIpgXCKskacRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BYNtSMFB45IwiDn/L1QlmNDqndYBlia5Lf0NY+/3bIY=;
	b=iLbXT8VuMfwfG/4C6kSwzNcsQiYmVCTfNOVTwUXcdPukPrfa2eKvaQT1hAz0d/FTOSdN
	 9x1ucBsTiq4+G226yuA+3X7M9gojdr0qNzZ/v306ZFituCMZi1BjyihlhPWx0wZXLOt7A
	 vqGlV3o7dcvCWUZ84RA0aOYA7tM195O2N8iSNUIsMkjNXrswW3feNrTKi9uK4kAoicnhT
	 VS5zMTWumNp6oye2aIp/+Z5R8/ifU0RhlBA5lnx4CxBT9TwZcjROgp+dFomGlZzUL+sF5
	 oBbI9jaAVln30g9Jh3iGV9BZmUElHWRyecahOjcTZ+DBHmjAEcyZWSpAxppIIXEBVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKT3CKW1;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A27606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 15:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A27606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKT3CKW1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798730417; x=1830266417;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BYNtSMFB45IwiDn/L1QlmNDqndYBlia5Lf0NY+/3bIY=;
  b=SKT3CKW1GnXANp4ex6sMd981rGhdTzUoBwsMAT5bYkD+lKLCNNe0wYuT
   OJT0/7pa1jlEIcFpdL5xluzRDxanxoygh4YCOi6pJkTXdMZMzeSeeaMk1
   NPpOFQbshOhLBKnRThJGRXJQh3rlScGu/I5bqEZ0sYiW3bxoi8i/M1zi/
   jQsTubgt2un01fby0dV6b3BvS2SE/8+OLNm8XPrOD0N1DIIB7I89BXCKd
   RZ7CSTHnHti4R+49yKRg5fBOtvzQrT53dz+jKmbo89IRZhHMj2duXWQjz
   B4veRaKiMr2fXdhbCXhApOggw4yre+qCC4Sdp6zvA5GZn3mSJYhshFrm1
   A==;
X-CSE-ConnectionGUID: u5UvrXnLRFGA89hIwD4uWA==
X-CSE-MsgGUID: cFVMdtEvQdmzsKeq2NyIUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7535662"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7535662"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 07:20:15 -0800
X-CSE-ConnectionGUID: 9wyiJnSkQUGmmdXkVeSRDw==
X-CSE-MsgGUID: Tevkn/iLQhGPT3v5bFoNSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20575946"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 07:20:13 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHwp-000000000UR-1QNa;
	Thu, 31 Dec 2026 15:20:11 +0000
Date: Thu, 31 Dec 2026 16:19:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2805:1-20:
 xe_gt_sriov_pf_config_set_fair_sched_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt...
Message-ID: <20261231161659.82yR3UCJ-lkp@intel.com>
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
commit: 9c8ed392385177546fdd65e4463e292f0f647c6c drm/xe/pf: Add _locked var=
iant of the fair sched config function
date:   4 months ago
:::::: branch date: 2 days ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231161659.82yR3UCJ-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9c8ed3923851 ("drm/xe/pf: Add _locked variant of the fair sched co=
nfig function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231161659.82yR3UCJ-lkp@intel.com/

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
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2640:1-20: xe_gt_sriov_pf_con=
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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2805:1-20: xe_gt_sriov_pf_con=
fig_set_fair_sched_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held=
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shar=
ed(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2921:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2967:1-20: xe_gt_sriov_pf_con=
fig_release_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but la=
cks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_g=
t_sriov_pf_master_mutex(gt)); check prototype

vim +2805 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

afc480ff55c524 Michal Wajdeczko 2026-04-02  2785 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2786  /**
9c8ed392385177 Michal Wajdeczko 2026-09-11  2787   * xe_gt_sriov_pf_config_=
set_fair_sched_locked() - Provision PF and VFs with fair scheduling.
afc480ff55c524 Michal Wajdeczko 2026-04-02  2788   * @gt: the &xe_gt
afc480ff55c524 Michal Wajdeczko 2026-04-02  2789   * @num_vfs: number of VF=
s to provision (can't be 0)
afc480ff55c524 Michal Wajdeczko 2026-04-02  2790   *
9c8ed392385177 Michal Wajdeczko 2026-09-11  2791   * The caller must hold t=
he master PF mutex.
afc480ff55c524 Michal Wajdeczko 2026-04-02  2792   * This function can only=
 be called on PF.
afc480ff55c524 Michal Wajdeczko 2026-04-02  2793   *
afc480ff55c524 Michal Wajdeczko 2026-04-02  2794   * Return: 0 on success o=
r a negative error code on failure.
afc480ff55c524 Michal Wajdeczko 2026-04-02  2795   */
9c8ed392385177 Michal Wajdeczko 2026-09-11  2796  int xe_gt_sriov_pf_config=
_set_fair_sched_locked(struct xe_gt *gt, unsigned int num_vfs)
afc480ff55c524 Michal Wajdeczko 2026-04-02  2797  {
afc480ff55c524 Michal Wajdeczko 2026-04-02  2798  	int result =3D 0;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2799  	int err;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2800 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2801  	xe_gt_assert(gt, num_vfs=
);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2802  	xe_gt_assert(gt, XE_FAIR=
_EXEC_QUANTUM_MS);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2803  	xe_gt_assert(gt, XE_FAIR=
_PREEMPT_TIMEOUT_US);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2804 =20
9c8ed392385177 Michal Wajdeczko 2026-09-11 @2805  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
afc480ff55c524 Michal Wajdeczko 2026-04-02  2806 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2807  	if (!pf_needs_provision_=
sched(gt, num_vfs))
afc480ff55c524 Michal Wajdeczko 2026-04-02  2808  		return 0;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2809 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2810  	err =3D pf_bulk_set_exec=
_quantum(gt, XE_FAIR_EXEC_QUANTUM_MS, PFID, 1 + num_vfs);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2811  	result =3D result ?: err;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2812  	err =3D pf_bulk_set_pree=
mpt_timeout(gt, XE_FAIR_PREEMPT_TIMEOUT_US, PFID, 1 + num_vfs);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2813  	result =3D result ?: err;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2814 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2815  	xe_gt_assert(gt, XE_FAIR=
_SCHED_PRIORITY =3D=3D GUC_SCHED_PRIORITY_LOW);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2816  	xe_gt_assert(gt, !xe_gt_=
sriov_pf_policy_get_sched_if_idle_locked(gt));
afc480ff55c524 Michal Wajdeczko 2026-04-02  2817 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2818  	if (xe_sriov_pf_admin_on=
ly(gt_to_xe(gt))) {
afc480ff55c524 Michal Wajdeczko 2026-04-02  2819  		err =3D pf_provision_sc=
hed_priority(gt, PFID, XE_ADMIN_PF_SCHED_PRIORITY);
afc480ff55c524 Michal Wajdeczko 2026-04-02  2820  		result =3D result ?: er=
r;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2821  	}
afc480ff55c524 Michal Wajdeczko 2026-04-02  2822 =20
afc480ff55c524 Michal Wajdeczko 2026-04-02  2823  	return result;
afc480ff55c524 Michal Wajdeczko 2026-04-02  2824  }
afc480ff55c524 Michal Wajdeczko 2026-04-02  2825 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
