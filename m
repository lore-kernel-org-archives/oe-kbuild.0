Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709403;
	b=tUrqFziMqSdkZmKp1trRRMKIPP/t0z15RiAcKZSP9ZIjiKNC4cr7BI5plEma/MdHiLMc
	 DMCwE9WwT+dv4FUcbl/l8joXhdke6rQqvSej6xxL7wZ51GUHRnZ4U012+63N9caT2j4tV
	 OWkSvqGY8O0Gf84qkROnxgxMyDOWC8kVvmnFexl0z4bvOHo5UugXluwzcZUd8CTq851mo
	 SFiHj0XSnRH14c7k6ysuoGp9j9ih0fmizo8ah5zEhZEyZN1sVQqJu24/AvIxDul0fDZo1
	 X08tUWyJwE/EdyN/T0c3Nj4XeVpObr9oNmqPNkeqnD/mJSDBt+JgH8LLTGIROldrsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709403;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bsrrfgngxltAaPg7XkEuyUR+yf3RZ5dO6QLsi/C4o9A=;
	b=AcZiNv3mH63t/QQIsuPalMhm+vGql3El3IAVKDl/cGkYgKXreoW7WqVT/V2/I3RaPWS/
	 C1kvnVnmSONtDK84RVw3d6/7aES1S7lrtA/ENG6ooslTTqZeLw/XkjJr2WAiASbtR822r
	 jRAtzYRm8KdueSjXoIQypp5HyMImT6RUXVvxYoE+n9uzixu8YDpX5llIejsrOGuwyBw0I
	 MAh2+/mZ2LVjAg33ZSWh+P6QJQXqf/rfaExa/HygZ6Z7G0PU8IZw+Zq121HrIS5P9f5lE
	 pYF5w9LnS/hqrxzlgwCtLAlrBmqj020ssbmySkOk5vZoSZcS2u2ZUOeVU+o9jnqZgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GShlXa4N;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04805606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 09:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04805606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GShlXa4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798709404; x=1830245404;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=bsrrfgngxltAaPg7XkEuyUR+yf3RZ5dO6QLsi/C4o9A=;
  b=GShlXa4N4MAGJCjrhUU5hhUXaYDeOmhJnJQSS6br7VZ5KF3QW8Tb1ZTN
   J14JJ3BY7CUYl3n3+xVifNh6QcIHpHnNsm9YjYtuts7FBjLpFwBUEqY6U
   kdVxpemOeEwpRbiHU67fJdfpOTQ+YEn2mnANAgPzl/D1W3gDQh8YWMVbB
   VmiTbiUrseL9W017oy23illK26GXU7cYYdTUZ+5xJXcvvGyqmjAkTtBht
   UUd5PlDV3fvzj9U3W3eu6IM3JRPHo0WKPF6dZB/4vtJPgU7ET+pfdezU9
   I2I8JMLX27k/XF5ECCe7Is0gBMeQQm5Ogar3I6qrBXLFoqcoUZA56vbx4
   Q==;
X-CSE-ConnectionGUID: p5jEzb1TRqC6qi9EMQQNsw==
X-CSE-MsgGUID: EuORaTHxT36e7BSQILk3Mg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7475179"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7475179"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:30:01 -0800
X-CSE-ConnectionGUID: JABPjQMaSRCMPopxwhY1CQ==
X-CSE-MsgGUID: 7gPbd7CqSIGW+eXNc9i73A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="12436627"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 31 Dec 2026 01:29:59 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjCTs-000000000NJ-3TON;
	Thu, 31 Dec 2026 09:29:56 +0000
Date: Thu, 31 Dec 2026 10:29:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20:
 xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...
Message-ID: <20261231102238.gw7qnMt0-lkp@intel.com>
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
commit: 9147b754f0a64bfbb468bb0f840ab11e71c42947 drm/xe/pf: Add _locked var=
iant of the contexts bulk config function
date:   5 months ago
:::::: branch date: 32 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231102238.gw7qnMt0-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9147b754f0a6 ("drm/xe/pf: Add _locked variant of the contexts bulk=
 config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231102238.gw7qnMt0-lkp@intel.com/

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

ac6598aed1b36d Michal Wajdeczko 2024-04-15  1117 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1118  /**
9147b754f0a64b Michal Wajdeczko 2026-08-05  1119   * xe_gt_sriov_pf_config_=
bulk_set_ctxs_locked() - Provision many VFs with GuC context IDs.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1120   * @gt: the &xe_gt
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1121   * @vfid: starting VF ide=
ntifier
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1122   * @num_vfs: number of VF=
s to provision
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1123   * @num_ctxs: requested n=
umber of GuC contexts IDs (0 to release)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1124   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1125   * This function can only=
 be called on PF.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1126   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1127   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1128   */
9147b754f0a64b Michal Wajdeczko 2026-08-05  1129  int xe_gt_sriov_pf_config=
_bulk_set_ctxs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1130  					       unsigned int =
num_vfs, u32 num_ctxs)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1131  {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1132  	unsigned int n;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1133  	int err =3D 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1134 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1135  	xe_gt_assert(gt, vfid);
9147b754f0a64b Michal Wajdeczko 2026-08-05 @1136  	lockdep_assert_held(xe_g=
t_sriov_pf_master_mutex(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1137 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1138  	if (!num_vfs)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1139  		return 0;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1140 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1141  	for (n =3D vfid; n < vfi=
d + num_vfs; n++) {
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1142  		err =3D pf_provision_vf=
_ctxs(gt, n, num_ctxs);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1143  		if (err)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1144  			break;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1145  	}
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1146 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1147  	return pf_config_bulk_se=
t_u32_done(gt, vfid, num_vfs, num_ctxs,
9147b754f0a64b Michal Wajdeczko 2026-08-05  1148  					   pf_get_vf_config_=
ctxs,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1149  					   "GuC context IDs"=
, no_unit, n, err);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1150  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  1151 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
