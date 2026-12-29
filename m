Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566727;
	b=QrPI888vCRUx8LsZurV8xIvKIgUqImN3JPIKeu9SRzTz65EP9tgYVjtG/Bcnia0xvW5f
	 xe0o9pZ7ZAolHEROEu0z2ejqML6VPcCcMcy4kHJtmYuVwz3Av24M0yYfuh5AUcmFg7ERt
	 4h5e2F7iZRQ/72lVSPo2dr9iNSSvQGUBQcZoXnMfuiVoLgGYaVTn9FlEXL+6lHEU152bf
	 Zqsqb4wpY5Kc5DykduLdqhOyA2I7tKadMY3yBbsK0LR4UXLnoLYTkmIYk+OwaR1xCDEeB
	 DOQAR/d1SYMdTg4sfArUo+ucVemMiB40EoSj6qIexfWUgpTkERxF2TxNY6ya2UZuE/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566727;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t4SRNc2sNUGSlmmMITrdlpuCAkyDQAJuaW9KJIE6+wY=;
	b=eDjf4E6hFi2uG6lNW/9RFW7bSkqG2ojVejcVYnq20e6p2zx6ZlFQNIsEc9XpHvS0/GB2
	 JODrpoPKnUrOMXC1VT2NHOo4kp0RzOjLN+yQat8f6JoQea616dUvTeMrc0OgYz4/FJC3a
	 Q8IN2ceH8+/MWEg9i274PC0an677kbG4F4OKLQadAiL/rLRzmdCyLuoSH76MqWym6V9Iz
	 KG1SmWzyczbvfEYLnL1sWdL+/sIvHV3nNNKpKljRxFalumTKC22K3L7gs1D9n1SEsr3QY
	 wO+MiRQPyLe+saJkbUy/S3yblEFABuIVxHR50ulANcdxdbc8sHYTLBl6ywOE/3ZZnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j34j6ynN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79393606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 17:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79393606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j34j6ynN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798566726; x=1830102726;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=t4SRNc2sNUGSlmmMITrdlpuCAkyDQAJuaW9KJIE6+wY=;
  b=j34j6ynNe0LzJDSZe5HkhdbUYxCfJVPm6AU3i51SL4TSKBht7CqC8KOr
   WNrmUAZ+kdw/hAS/W3H1NVOqKPfE6XQCwp1hZidilYLBryIFbGaLD0RCS
   v1B1XFVsEvcHFrbkE6u9bwPsn2YG+knl3DJvt2yrNKWSi7dlvCxzJk3Zt
   YyUim+CdPVpOLh9hCylvhsjSRpttP/UwXl6IqmkkRJU5s7qvd8/CCjk3X
   Iiq8gADcv7CdJktrb/aqBK8D4XbUd2JHHvj/qwPPRIbd2rvnTO8+saUeS
   NLGGqSaQ5pma9TUhybkJkmDBQbtLQnBen/q2g1PDGqktyOfoLyiVKukff
   g==;
X-CSE-ConnectionGUID: C7auw2u4QcSxpdbEyZ6fzg==
X-CSE-MsgGUID: q4LZlr88TpSDu13RHzmvEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7637402"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7637402"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:52:05 -0800
X-CSE-ConnectionGUID: 0cp+iAYHTvuI+zPaY3HcIg==
X-CSE-MsgGUID: jMIusjVQQOS4rgyH6saQnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20782183"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 09:52:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibMg-000000004IH-0hGZ;
	Tue, 29 Dec 2026 17:52:02 +0000
Date: Tue, 29 Dec 2026 18:52:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2950:1-20:
 xe_gt_sriov_pf_config_release_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); che...
Message-ID: <20261229185055.8VBM8Nvv-lkp@intel.com>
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
commit: d38c9c9437c802724f0dd1a37ed7fb8f0e34f2fd drm/xe/pf: Add _locked var=
iant of the release config function
date:   4 months ago
:::::: branch date: 24 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229185055.8VBM8Nvv-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: d38c9c9437c8 ("drm/xe/pf: Add _locked variant of the release confi=
g function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229185055.8VBM8Nvv-lkp@intel.com/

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
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2904:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2950:1-20: xe_gt_sriov_pf_con=
fig_release_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but la=
cks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_g=
t_sriov_pf_master_mutex(gt)); check prototype

vim +2950 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2933 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2934  /**
d38c9c9437c8027 Michal Wajdeczko 2026-09-11  2935   * xe_gt_sriov_pf_config=
_release_locked() - Release and reset VF configuration.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2936   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2937   * @vfid: the VF identif=
ier (can't be PF)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2938   * @force: force configu=
ration release
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2939   *
d38c9c9437c8027 Michal Wajdeczko 2026-09-11  2940   * Note: The caller must=
 hold the master PF mutex.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2941   * This function can onl=
y be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2942   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2943   * Return: 0 on success =
or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2944   */
d38c9c9437c8027 Michal Wajdeczko 2026-09-11  2945  int xe_gt_sriov_pf_confi=
g_release_locked(struct xe_gt *gt, unsigned int vfid, bool force)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2946  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2947  	int err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2948 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2949  	xe_gt_assert(gt, vfid);
d38c9c9437c8027 Michal Wajdeczko 2026-09-11 @2950  	lockdep_assert_held(xe_=
gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2951 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2952  	err =3D pf_send_vf_cfg_=
reset(gt, vfid);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2953  	if (!err || force)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2954  		pf_release_vf_config(g=
t, vfid);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2955 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2956  	if (unlikely(err)) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2957  		xe_gt_sriov_notice(gt,=
 "VF%u unprovisioning failed with error (%pe)%s\n",
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2958  				   vfid, ERR_PTR(err=
),
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2959  				   force ? " but all=
 resources were released anyway!" : "");
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2960  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2961 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2962  	return force ? 0 : err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2963  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2964 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
