Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546861;
	b=P+8RVfpMcPElwzSiafmkHy4XO31tyjR/ABKaSFl4rB8ii2c+MVrhufaFA3RXc6cGcOid
	 P9uuu5zSBhN1cFPk11Ph5QeDW4yxE4Ht6pwweOiTlo1hAahYDxf0vX8xu6zEW1sp15L/H
	 FMWeVdzUC3uao0S39TA7PNbTFGgRxdmvwZvAPVNqgF6T1Nw7lZggrQ5PVAXwN0cXPqLtQ
	 28yT5tTeQq8uYyPwnnYTiB2ieY+OMys5Vs3Hj3nxgibyhf0o5Fw6mNiUmJd8x2U4MAvAv
	 loCNI2MYLoJDpA4ll3Cp4V3GM17o/bt6Nq7UR+SX0JLp/F7XsGqfkt2NdphFnT0C9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CPsRwEY+Mp7kSPvUirqxoAMhKm2zI0AoYKHdmGjJYiM=;
	b=z7B36Gp4e7c7NtcCAooOb54m9V1Qy9uSkOkSja0t+9gTIjfCkjXS3zTEgBP46osUZIGk
	 zlwqLKHxPNxg9GDScZCNVMOdcvhoBnoUyc9j8c0+Nt0a9RtRE0jae0uS6UZP+RGeiLeId
	 +TmFr1KOsCU3iM5F2Sqz9DUM9BcSHnJDTvzvYlC8t9W5omn49d/gDTwnBk7VgB15ZHyon
	 wbbOV0PCL34TFoF7tIOnNip1RBKs88liIo3CZNSTnJ2hsCYUmmg9KYE0Ul+Q1v3c9ZvCV
	 7z0zmv8YoQa2PZ7alm96rgMofZCBaNR/LBJYOWg2SSOIrKD/zWVZc//uXp3JV/fxt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XUhhZwfG;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D607606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 12:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D607606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XUhhZwfG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546861; x=1830082861;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=CPsRwEY+Mp7kSPvUirqxoAMhKm2zI0AoYKHdmGjJYiM=;
  b=XUhhZwfGwkorS0MGH/ncOINsewMDishKR1WFN8uPSR94NVYhjNpUkxPI
   cDTyugMHhvUDfcX/zOfUFa6EiI4f5EPG3HzlF8zzRv+eP3qpEmL/1lohZ
   yuf8STJMEshNNakMOq0fUF+yMbLfX0fWuy/wxZ+3cOQjoyVHKyNQQ+9nK
   /nmqtKoLyWNf021ERi85tcoTae176WlQmXshlyDSIGu7Yawe7ksJxGtYb
   HQaoOReQgNAQvbzqrm9DibAedXsldn6/sYEeHo2f8CKE20gwmwC9A23q8
   o7g5Dz3UE/HyUviLPPz4h1oT5HQtXq+F/5gKdbHm4qD0opv4ux3m4+o/I
   Q==;
X-CSE-ConnectionGUID: p3hkJcYYQsGVPdQA0hOTIA==
X-CSE-MsgGUID: +8ZTp2BkQ9uRpFpy3WyE4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7391399"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7391399"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:21:00 -0800
X-CSE-ConnectionGUID: 3y60d0vYT66xJ7v+LfayNQ==
X-CSE-MsgGUID: HWCxK1rNT6CR+v1Q7kLW4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20754348"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 29 Dec 2026 04:20:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiWCG-000000004CZ-2S4r;
	Tue, 29 Dec 2026 12:20:56 +0000
Date: Tue, 29 Dec 2026 13:20:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20:
 xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...
Message-ID: <20261229131545.LU2TlcuN-lkp@intel.com>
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
commit: 9147b754f0a64bfbb468bb0f840ab11e71c42947 drm/xe/pf: Add _locked var=
iant of the contexts bulk config function
date:   5 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229131545.LU2TlcuN-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9147b754f0a6 ("drm/xe/pf: Add _locked variant of the contexts bulk=
 config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229131545.LU2TlcuN-lkp@intel.com/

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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_con=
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
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1515:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1526:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1657:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1800:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1850:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1869:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2170:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2209:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2236:1-20: pf_bulk_set_exec_q=
uantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_h=
old(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_m=
aster_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2403:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2441:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2468:1-20: pf_bulk_set_preemp=
t_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __mus=
t_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_p=
f_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2668:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2684:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2869:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +1136 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1117 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1118  /**
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1119   * xe_gt_sriov_pf_config=
_bulk_set_ctxs_locked() - Provision many VFs with GuC context IDs.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1120   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1121   * @vfid: starting VF id=
entifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1122   * @num_vfs: number of V=
Fs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1123   * @num_ctxs: requested =
number of GuC contexts IDs (0 to release)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1124   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1125   * This function can onl=
y be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1126   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1127   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1128   */
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1129  int xe_gt_sriov_pf_confi=
g_bulk_set_ctxs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1130  					       unsigned int=
 num_vfs, u32 num_ctxs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1131  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1132  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1133  	int err =3D 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1134 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1135  	xe_gt_assert(gt, vfid);
9147b754f0a64bf Michal Wajdeczko 2026-08-05 @1136  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1137 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1138  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1139  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1140 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1141  	for (n =3D vfid; n < vf=
id + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1142  		err =3D pf_provision_v=
f_ctxs(gt, n, num_ctxs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1143  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1144  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1145  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1146 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1147  	return pf_config_bulk_s=
et_u32_done(gt, vfid, num_vfs, num_ctxs,
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1148  					   pf_get_vf_config=
_ctxs,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1149  					   "GuC context IDs=
", no_unit, n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1150  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1151 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
