Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541879;
	b=tNAm+njuVRfKiPeUyIwk4KszLMrdyJE9t5/Tnoeyqizmk/hOitOIPGTbUfFb0zIAXdzM
	 s46d5sjDPxE+qolLWTW4WOwiMqbnB37XgFQSSZQKlJr4GZseBPdebcCX9mKmZj5dsTmo2
	 IeO9zQbbtG+M9HuqrSJCtTew6V1ApMjmQNGvhUfI0DN/aZ7S8uAhSXSLe/XKxMkTpEj8m
	 wc42o7xi07yPXcqX6Z7kW4+5yLnLS5BgXiv62V6YD8wzGFcwbS7orz+wj4qwOroDydtpv
	 sF7N4+HbXygD0mqMsecDHkqZYS0ED6yYs2NKrUz/SspPD4eWO9rTyfBKXefDB8TAL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xvz17j6sqVRi5jxonhSwdhU71TBCTXU6Ti75q9Re6/Y=;
	b=IXdwgc+y6xTWzUQb4JhZvmGsjzDLMV4y3oyxng+t84GAcKtE716lQBvRLltLxB7tRhKL
	 n9LFBJAKPd9ta+e7G+oHmoLpNDSbw3SmSDpYJE9QGe64YtuPl6ltNbT1B1IsK5PQ7em6S
	 s10SkGSFb9VTKrO5tmNfuZzmRUY6qYGTslqar+ikSiot2fWiyVOKhKTLgf20y6JmopV/V
	 GztMzQrKi7wxiNictJzkMmPe2m61dFbhuZPIdH7p/9r+piNeJvqGsHgcI2i+3ktDqXOF/
	 /AQTntnjnfiRjbA+lFTQMMpqrKVjVuHe1zX9jgwF+hra58TBrmHUnoDXTzgR806FwWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZnIbk+vj;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A9C606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 10:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZnIbk+vj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798541877; x=1830077877;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=xvz17j6sqVRi5jxonhSwdhU71TBCTXU6Ti75q9Re6/Y=;
  b=ZnIbk+vjSEWxs8sTU2qCDdbup94YHgUIolT39O/0pQWwSHqeA6XrwJlv
   xMn0PdzMR0CdryaIe9R8iF1wZa8+4LJdnX1XGMgkVxYNC9Hitu2YtVs6I
   BTTU/31sWt0Lf74BPTG0uRUt5cOo3SHdgzWQAfiTsuGTOOwOlclHlv1r2
   AgE7CFgHaOHIdE57riCR6L8nS8qBU4XokCBD4WRl70xFhrWcyTXCmK1TZ
   TnYTCHwoWKGwfw/v9qNwLgBxCWUy6dRFsQ6MJ0bIooE0s1SM8NXajlXNq
   QK0ryxd1JmHhxd5kNt0NtH1yGhi3MvBwN0TAANSuXQnpdUyhtEqhJFOm4
   w==;
X-CSE-ConnectionGUID: dHsf254BQsCppReQRI9AXQ==
X-CSE-MsgGUID: +L4puCt6Sdy3KICOtBINZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7385771"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7385771"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:57:57 -0800
X-CSE-ConnectionGUID: exV/kUIzRT+AhlXVnw++WQ==
X-CSE-MsgGUID: 3hhw5h/BSYGN/0BREwQHVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22157562"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 29 Dec 2026 02:57:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiUtt-000000004BL-2zpe;
	Tue, 29 Dec 2026 10:57:53 +0000
Date: Tue, 29 Dec 2026 11:57:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20:
 xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...
Message-ID: <20261229115617.HarWyWws-lkp@intel.com>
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
commit: 196de4b20b6bf272e7dd3e4d1f65992ae47bf56b drm/xe/pf: Add _locked var=
iant of the GGTT bulk config function
date:   5 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229115617.HarWyWws-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 196de4b20b6b ("drm/xe/pf: Add _locked variant of the GGTT bulk con=
fig function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229115617.HarWyWws-lkp@intel.com/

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

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  669 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  670  /**
196de4b20b6bf27 Michal Wajdeczko 2026-08-05  671   * xe_gt_sriov_pf_config_=
bulk_set_ggtt_locked() - Provision many VFs with GGTT.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  672   * @gt: the &xe_gt (can't=
 be media)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  673   * @vfid: starting VF ide=
ntifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  674   * @num_vfs: number of VF=
s to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  675   * @size: requested GGTT =
size
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  676   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  677   * This function can only=
 be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  678   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  679   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  680   */
196de4b20b6bf27 Michal Wajdeczko 2026-08-05  681  int xe_gt_sriov_pf_config=
_bulk_set_ggtt_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  682  					       unsigned int =
num_vfs, u64 size)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  683  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  684  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  685  	int err =3D 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  686 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  687  	xe_gt_assert(gt, vfid);
ffab82b062a8e75 Michal Wajdeczko 2025-07-13  688  	xe_gt_assert(gt, xe_gt_i=
s_main_type(gt));
196de4b20b6bf27 Michal Wajdeczko 2026-08-05 @689  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  690 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  691  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  692  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  693 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  694  	for (n =3D vfid; n < vfi=
d + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  695  		err =3D pf_provision_vf=
_ggtt(gt, n, size);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  696  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  697  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  698  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  699 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  700  	return pf_config_bulk_se=
t_u64_done(gt, vfid, num_vfs, size,
196de4b20b6bf27 Michal Wajdeczko 2026-08-05  701  					   pf_get_vf_config_=
ggtt,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  702  					   "GGTT", n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  703  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  704 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
