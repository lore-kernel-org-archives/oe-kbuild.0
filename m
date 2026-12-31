Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705019;
	b=Hd35la8raQjaXjsojzIYJaVtIgMDBNTR4nMnsvAECAOg/KPa1qpSttW/rDy1/1dWAiDI
	 ktUwuBV4f78DKFhkEuxD9zzKrkXGgm3oePSc6ZCSHXceWMvRovuS8gxNudUfxQgvNKD65
	 2zxly5Homfj6weXn5O+VWeTF9rUURwfFHidrwigRhUcb2UVp5XCxmE+pxpmo+NvEqF3Cx
	 zyNbLs9AmcdaCURSYYk9tB+g93J4zXOwj5HxOYvjc47hRzQbCunjM0nq7MbKq41XHbb+v
	 PJpCJj4OxcYlpa+UijRK1Y0SQijXK1BF4Yll9FgbKFBubI0YLfTAtn99SVPh85R/rmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705019;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PWBff/PuS34d/f7nAIl3JrGtejVTs+Iq8xi9qioV4cc=;
	b=R3L827rFHVwVob9GtCCP8KTxIXeUaSMpM6Xx5/4OllAqWypKc7y2i2irSVNwp5o2hNHR
	 iSe4ZVEX+CjpA9nJNonEpbV+UX36Zvfo7wuDWQOGKegdzNc6J6bEdzMS91S/dRQbmzwKu
	 oZDrdNrJPCVo6Zy7JlJzkqaEy8ZNjlBqYtYmW1PnW2mTikBqa6XvoY1dv0cBfrxJFnGjJ
	 F6QmvXGkLmsGbq0WCCIPZMPi42/4MrX9Q2MeB3JQU6FdHFNElJGYBxBG8CK5zHiFn/25H
	 jOsP98JRpYJcNgAACVjeaBD1Zfnnnfq+15DNaKywKZGJrP/NEjmBfLfe2GuPom7VEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uj+beqy1;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71B8606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 08:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uj+beqy1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798705019; x=1830241019;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=PWBff/PuS34d/f7nAIl3JrGtejVTs+Iq8xi9qioV4cc=;
  b=Uj+beqy1l2umjSLo5gJCsjLoYfSS8fhw/yjdp/e5uBhHlL+Lp3eex2/I
   hd14P7/teHwFG0jttsNqTHvhtaqcTpqTwPtWwut+40/iF4sEFTSQdOQoB
   dztpJ6y6xVNtfFoDWjD1b2QUfmN81kXi1PqEkhvTJGT8AbnPCAwVteYVL
   kqjr5PlBxwfZpIi0DSnRUqL3sEAOl3gzljXElsaZ6cz01xjmfxfxhA/iK
   +A6N2/Hp+4qFQJT28qA0pWazW+/GMyV+yhSMpRDswFZ/OBhH1iDweh1z7
   NPxZ4Cy9v/yJ//VIJS0T6CSb89ehQUxb6mEbAyXzpvjSWeCs1QBsdjmwH
   A==;
X-CSE-ConnectionGUID: MR6C40iiTqa+G6KAPRljEA==
X-CSE-MsgGUID: nW8tEJLASrmRCzQOekvbuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7659857"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7659857"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:16:58 -0800
X-CSE-ConnectionGUID: AXT2LXoJT2+ryMq03T4Bgw==
X-CSE-MsgGUID: x+/bEZB7Rx+ceuz0ZK57wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20896678"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 00:16:56 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjBLC-000000000Ln-0JFv;
	Thu, 31 Dec 2026 08:16:54 +0000
Date: Thu, 31 Dec 2026 09:16:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20:
 xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...
Message-ID: <20261231091432.OzWgBzHF-lkp@intel.com>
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
commit: 196de4b20b6bf272e7dd3e4d1f65992ae47bf56b drm/xe/pf: Add _locked var=
iant of the GGTT bulk config function
date:   5 months ago
:::::: branch date: 31 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231091432.OzWgBzHF-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 196de4b20b6b ("drm/xe/pf: Add _locked variant of the GGTT bulk con=
fig function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231091432.OzWgBzHF-lkp@intel.com/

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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_conf=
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
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1227:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1238:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1269:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1498:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1509:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1640:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1783:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1833:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1852:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2153:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2192:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2219:1-20: pf_bulk_set_exec_q=
uantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_h=
old(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_m=
aster_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2386:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2424:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2451:1-20: pf_bulk_set_preemp=
t_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __mus=
t_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_p=
f_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2651:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2667:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2852:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))

vim +689 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d Michal Wajdeczko 2024-04-15  669 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  670  /**
196de4b20b6bf2 Michal Wajdeczko 2026-08-05  671   * xe_gt_sriov_pf_config_b=
ulk_set_ggtt_locked() - Provision many VFs with GGTT.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  672   * @gt: the &xe_gt (can't =
be media)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  673   * @vfid: starting VF iden=
tifier (can't be 0)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  674   * @num_vfs: number of VFs=
 to provision
ac6598aed1b36d Michal Wajdeczko 2024-04-15  675   * @size: requested GGTT s=
ize
ac6598aed1b36d Michal Wajdeczko 2024-04-15  676   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  677   * This function can only =
be called on PF.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  678   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  679   * Return: 0 on success or=
 a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  680   */
196de4b20b6bf2 Michal Wajdeczko 2026-08-05  681  int xe_gt_sriov_pf_config_=
bulk_set_ggtt_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  682  					       unsigned int n=
um_vfs, u64 size)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  683  {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  684  	unsigned int n;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  685  	int err =3D 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  686 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  687  	xe_gt_assert(gt, vfid);
ffab82b062a8e7 Michal Wajdeczko 2025-07-13  688  	xe_gt_assert(gt, xe_gt_is=
_main_type(gt));
196de4b20b6bf2 Michal Wajdeczko 2026-08-05 @689  	lockdep_assert_held(xe_gt=
_sriov_pf_master_mutex(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  690 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  691  	if (!num_vfs)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  692  		return 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  693 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  694  	for (n =3D vfid; n < vfid=
 + num_vfs; n++) {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  695  		err =3D pf_provision_vf_=
ggtt(gt, n, size);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  696  		if (err)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  697  			break;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  698  	}
ac6598aed1b36d Michal Wajdeczko 2024-04-15  699 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  700  	return pf_config_bulk_set=
_u64_done(gt, vfid, num_vfs, size,
196de4b20b6bf2 Michal Wajdeczko 2026-08-05  701  					   pf_get_vf_config_g=
gtt,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  702  					   "GGTT", n, err);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  703  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  704 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
