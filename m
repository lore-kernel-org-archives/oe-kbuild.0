Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572429;
	b=qJWR7vSeXw+WusgrUdCVt1kNd8lpMItu4x+v2gANjH9x20OPKNCnWXLjW2zFd9ntCwI4
	 FiTD+JNWHLvJUotBpTVailWZuKZooWH8niUM8xm9hQftbMwYxzlfbnm3Rw1ctAFuKFODU
	 fhxb0vRwNePz4/xVXB63sGqYRL3Eb+1EN8dr/GaYPo5O2LRTRV0OVHyxE6NdTawBaDTgO
	 DZaPIxYgjx/SIGSIeO/Otcj1fuxYzE9UGnLI5PhJJSNqmUooIMQxG0kL3pt/T23SVDeB+
	 SIDPUCcQqYumvHWYWJ1mabEOirzbNvjqc+rBq+MryqygmimukGmm6uYt2iqvN4wJbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572429;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9SUfXwe0yHKQmjYuVfFrVEpTPTwgkiXH1I/X479bPyk=;
	b=vrU5DOMwTv9prLNlXTxQlUVqaMoy73lxSb2oqWU+ZrpFF86mnuHBO1daFSKseUwsh4Wh
	 55B3IrxycjvGS9kGy/i+pFB1J/Ykz5aKBn2LwDqdmFtfYAYyDhZgPDSNqz9+roDuAiiUI
	 W/wYkmzJEmDKXm+nLeUQw3TNHoLtbRJSOeAJCfqJda+4/oZN5COvJlVmCacbXPO4owkR2
	 hmfUWoqd/QD+sFUUAx6O/o2Uh+pdepu1QUKUh8t6nAXN7wKEs23Vqsn5hDIxXWWeKRWrx
	 a1+CKRG4x2uSGXS2MXf9A5TBtkODvBNvHHhxCYov5xuh4+8VP14zzp69liOXUXUNPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gT/ZceRt";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3729606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 19:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3729606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT/ZceRt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798572429; x=1830108429;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=9SUfXwe0yHKQmjYuVfFrVEpTPTwgkiXH1I/X479bPyk=;
  b=gT/ZceRtkhhhU28pH+jLoGZNSDxanQbjhG2v3vCnfqhd9YU5VhHonfLj
   TyI4hETtTCabX3S6Us5jrUDCLxoBzg06m/d6j5R16f6wKz3VBwalmipn4
   Wf7ZHz5ZbwSpTdzLJ62HC9n1x/dy6Twztn2croAlYEv+RkKIuQlJ86Vg1
   kB5D2JxA5rSkD0Y/jjEIyjnlBN7aOhyYC4ivGsFQR13SuytejS29GoEX5
   Qd5WQbgrfG/uZ+VF6dbaFLDjdnl/NL0M88l/26xWblJQPyZCvzwiapYSp
   pWMWzeDIErQwasCVejmOoLJFHHTDRZ8k7Yp0bOAMP1AWUff8uS4vqM3jH
   A==;
X-CSE-ConnectionGUID: rEvjo3+JSouEUUNgIUWQnw==
X-CSE-MsgGUID: CDYyJeS8Sz2WZrBf1e+kZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7643427"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7643427"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:27:07 -0800
X-CSE-ConnectionGUID: T/u8ou83S065xVR9eIcMzw==
X-CSE-MsgGUID: Pa076/haTTyZQQGbMVGU2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20855664"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 11:27:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xicqd-000000004Jh-112i;
	Tue, 29 Dec 2026 19:27:03 +0000
Date: Tue, 29 Dec 2026 20:26:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2805:1-20:
 xe_gt_sriov_pf_config_set_fair_sched_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt...
Message-ID: <20261229201626.BAgI4PSS-lkp@intel.com>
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
commit: 9c8ed392385177546fdd65e4463e292f0f647c6c drm/xe/pf: Add _locked var=
iant of the fair sched config function
date:   4 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229201626.BAgI4PSS-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9c8ed3923851 ("drm/xe/pf: Add _locked variant of the fair sched co=
nfig function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229201626.BAgI4PSS-lkp@intel.com/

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

afc480ff55c5244 Michal Wajdeczko 2026-04-02  2785 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2786  /**
9c8ed3923851775 Michal Wajdeczko 2026-09-11  2787   * xe_gt_sriov_pf_config=
_set_fair_sched_locked() - Provision PF and VFs with fair scheduling.
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2788   * @gt: the &xe_gt
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2789   * @num_vfs: number of V=
Fs to provision (can't be 0)
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2790   *
9c8ed3923851775 Michal Wajdeczko 2026-09-11  2791   * The caller must hold =
the master PF mutex.
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2792   * This function can onl=
y be called on PF.
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2793   *
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2794   * Return: 0 on success =
or a negative error code on failure.
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2795   */
9c8ed3923851775 Michal Wajdeczko 2026-09-11  2796  int xe_gt_sriov_pf_confi=
g_set_fair_sched_locked(struct xe_gt *gt, unsigned int num_vfs)
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2797  {
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2798  	int result =3D 0;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2799  	int err;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2800 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2801  	xe_gt_assert(gt, num_vf=
s);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2802  	xe_gt_assert(gt, XE_FAI=
R_EXEC_QUANTUM_MS);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2803  	xe_gt_assert(gt, XE_FAI=
R_PREEMPT_TIMEOUT_US);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2804 =20
9c8ed3923851775 Michal Wajdeczko 2026-09-11 @2805  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2806 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2807  	if (!pf_needs_provision=
_sched(gt, num_vfs))
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2808  		return 0;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2809 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2810  	err =3D pf_bulk_set_exe=
c_quantum(gt, XE_FAIR_EXEC_QUANTUM_MS, PFID, 1 + num_vfs);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2811  	result =3D result ?: er=
r;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2812  	err =3D pf_bulk_set_pre=
empt_timeout(gt, XE_FAIR_PREEMPT_TIMEOUT_US, PFID, 1 + num_vfs);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2813  	result =3D result ?: er=
r;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2814 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2815  	xe_gt_assert(gt, XE_FAI=
R_SCHED_PRIORITY =3D=3D GUC_SCHED_PRIORITY_LOW);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2816  	xe_gt_assert(gt, !xe_gt=
_sriov_pf_policy_get_sched_if_idle_locked(gt));
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2817 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2818  	if (xe_sriov_pf_admin_o=
nly(gt_to_xe(gt))) {
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2819  		err =3D pf_provision_s=
ched_priority(gt, PFID, XE_ADMIN_PF_SCHED_PRIORITY);
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2820  		result =3D result ?: e=
rr;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2821  	}
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2822 =20
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2823  	return result;
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2824  }
afc480ff55c5244 Michal Wajdeczko 2026-04-02  2825 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
