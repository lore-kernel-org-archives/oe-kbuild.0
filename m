Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726093;
	b=VMmHMTBqAmlFoQ7rm9/zxT9MjMdNW0CaUU2MR3tROTdW/xhA612grzeZCTrD+cdOdUdY
	 ob/EYoDHr/Paay0lFUm/SxJ1X6pwHKfamJbI/S6oTdCcbAj3d3w62ocg2YKZWwo2Z9iRY
	 5XafLfWzhOdPEBbGEfcWNgU1DcpV9gP5vLW0icKL4JTgyz1Ck2+7XBay05MmmKCfVcNVH
	 tgVXgjMGEspEWP1guInbE72EDQ55kiIDBd4b8OA6nTA6e1OWavFR2NcIdgDYNQs71gXkb
	 4/usGkOpPgrQE38yLk/N69U8bWXOH+ThYH2/1dzcQF9ITgDCCtAVCzcA3A+/zUM/IZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oeHJ/MuW6VFNtBet4HqgY4SonWYgW+nHVMJTqx0zhjg=;
	b=DJ/Uj5A7N9DgoZ2Yu0RdqKdGSvl1cPRo980/BGGn12NXwceu1rwwvlKQG6Mh64/stxA1
	 1YpPn2C+2Fj5n87EyTYWGn6zl+1L8juUlyAyLx2Vr9wVYkTh9mLDQbwIfjyRo1pJL8VLO
	 649bBCS9YpZmI3Y4lfHF8AwC/kmK+O0Qeg36d2BkabohqJJl1NM7Cq0CI1rLLmI/BUdyE
	 8XPqEMqswYT3CTG+6tkv1dlHhMSBIdKzO93C6U4sso7WW/BidSfFGSox6agTfSNOGZ++4
	 +jgOjq3Xc4nmCe9OHpje2PnjMlKOhevDSFS4bSIWzV/dpkEvq/UWYOj1aYqX/aL2pEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aMkNPYfa;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E4E606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 14:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E4E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aMkNPYfa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798726093; x=1830262093;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=oeHJ/MuW6VFNtBet4HqgY4SonWYgW+nHVMJTqx0zhjg=;
  b=aMkNPYfaFpFrQqHoPawJdDmSqGQ45AyyShSqLLvjVgDPoSDey8r78fue
   a1dYlQKjczfvSZgjlr8h0i1CXy/3saIeM9cTi5KWqkbOdwPrS/P21APuK
   fq1wvU5PqSVWUvfxEiFKpym1pe11TMYKDeY1jee7cQ3xqunXn5KEcr1o9
   9U6A/bUupwxAyMQ0BlmFvnwrhk+vx6H5Nhuwe7Ks9h/XmfsiocGps0npA
   H/AIeLlbKtF8+ZpusQ5C6hzV0ncbMKN/Ia6CLwz4BJ0EI38SGVBKVWzCV
   p2apKSTmLMUCsUPpvMEk6MqYoO+sxF1RG8SXh2zUogucUfgC2tPd/xGu0
   A==;
X-CSE-ConnectionGUID: 7JhxsJ0qSdm2+j833nCoyA==
X-CSE-MsgGUID: RZ8vWar4RleZpJcQYVXbSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547631"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7547631"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:08:13 -0800
X-CSE-ConnectionGUID: CHUJ+J4bQ5O/rynql411vw==
X-CSE-MsgGUID: CT0t1AkXTIah9GpYL2rzPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18080578"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 06:08:11 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjGp6-000000000T7-2TN5;
	Thu, 31 Dec 2026 14:08:08 +0000
Date: Thu, 31 Dec 2026 15:07:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2950:1-20:
 xe_gt_sriov_pf_config_release_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); che...
Message-ID: <20261231150226.r2uZ99fa-lkp@intel.com>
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
commit: d38c9c9437c802724f0dd1a37ed7fb8f0e34f2fd drm/xe/pf: Add _locked var=
iant of the release config function
date:   4 months ago
:::::: branch date: 2 days ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231150226.r2uZ99fa-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: d38c9c9437c8 ("drm/xe/pf: Add _locked variant of the release confi=
g function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231150226.r2uZ99fa-lkp@intel.com/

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

ac6598aed1b36d Michal Wajdeczko 2024-04-15  2933 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2934  /**
d38c9c9437c802 Michal Wajdeczko 2026-09-11  2935   * xe_gt_sriov_pf_config_=
release_locked() - Release and reset VF configuration.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2936   * @gt: the &xe_gt
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2937   * @vfid: the VF identifi=
er (can't be PF)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2938   * @force: force configur=
ation release
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2939   *
d38c9c9437c802 Michal Wajdeczko 2026-09-11  2940   * Note: The caller must =
hold the master PF mutex.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2941   * This function can only=
 be called on PF.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2942   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2943   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2944   */
d38c9c9437c802 Michal Wajdeczko 2026-09-11  2945  int xe_gt_sriov_pf_config=
_release_locked(struct xe_gt *gt, unsigned int vfid, bool force)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2946  {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2947  	int err;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2948 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2949  	xe_gt_assert(gt, vfid);
d38c9c9437c802 Michal Wajdeczko 2026-09-11 @2950  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2951 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2952  	err =3D pf_send_vf_cfg_r=
eset(gt, vfid);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2953  	if (!err || force)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2954  		pf_release_vf_config(gt=
, vfid);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2955 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2956  	if (unlikely(err)) {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2957  		xe_gt_sriov_notice(gt, =
"VF%u unprovisioning failed with error (%pe)%s\n",
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2958  				   vfid, ERR_PTR(err),
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2959  				   force ? " but all =
resources were released anyway!" : "");
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2960  	}
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2961 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2962  	return force ? 0 : err;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2963  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  2964 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
