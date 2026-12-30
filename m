Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590523;
	b=ZD8D0KmdFcZXCyztGKD9Nhj5scqXsLoW6utxOSGIE+7ab9Dj4te7bdMxU6z+5BZ6GULC
	 9w4kh20z2mrPhszBJbuLSPi4nPBFBwLxpgnQZDgu5r/A/mUEJbBoslhegT6vSTQN4LMNN
	 th6zMmvbE4a/eBoHSiSqHJIFSwp4N6fzWo5uhGPY2XBo9bBh3sXzLb6Bf7CULR+CET+vH
	 bQYYoK02Bv9nzbPXf361QtfsMcuCL9xQgL4q3ws/snqvhRumboyc84EpTu26MYmGj1yoJ
	 bpdtQ2NxCbbbmgBBhCgY+9JIipcXpH/tkkBENgwlJfMbndlyZfkiXQcInKTvIG41r7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VIs/4VLy7hxirdyOzG1R1gKr4nKJQrLOmGdg24qdAzg=;
	b=xG0ZIX5qdIF27DHpzboaWkR8mwE1LiHiZ6zg5utsy04ALerboqVm8/NUXj82vcmwLEUi
	 u8nt2U6xT0SKS+yGTQwBfumjwSDB0FM9g/T7fjpb2xUKUHc/l47v5wKRrb4e8S/BxMXVW
	 ZKDH0OlRWTeuh9IUAKPJNtT/NulxylUPINoHj4c7TSLZfGVAm79uI/j3C7OcwLPhsUURn
	 YRNt4H9u3GtctogVBYI0xDy58osMLGAca0BRXQ/5Yu/vrEFT7oneMNwSJXRRVfMv8FYxQ
	 Lrnx9bwsNA5x6vzCYE/jT6ZfSbqetanScJgwe4t+y9JFNFC9/r1IlHWt5kYl4WT8bOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxGuVR42;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC0606A682
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 00:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAC0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxGuVR42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798590523; x=1830126523;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=VIs/4VLy7hxirdyOzG1R1gKr4nKJQrLOmGdg24qdAzg=;
  b=RxGuVR42QuR3o4Lm3cWt5IWpJK7DmHmbVO6wOVJuECcFN6pkOIzGp1w6
   fwkFToiI2m0BGqKud5HWKtlX1H7gda0J3pGWn7L3YtyH4d3UXQQ1TsQkr
   naPEFM1fqHvaF94M8UZrJUftvyekNaTtaDCQgauoRd3GrQa+aFCbCXpBs
   0ELLk546RqQnYMZrVFj5eRMTiWKsTEObE+IoWnIV0SlQwVRISOKANMNiz
   hJtLHPH8Hteyt26PFKIQufC+fnu2vM/JxANR1kJPSEzszTyETEh9qnuWs
   QnpKi6kd4HleyifrgQCHAe6nfvVQaK8l3f1+/gXOJMQIYb+KhS+fFmMsK
   w==;
X-CSE-ConnectionGUID: iXgswPOvQ8CzyFXeW74RPg==
X-CSE-MsgGUID: Nx9IImf2TeGl1tMGPHdmZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7374655"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7374655"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 16:28:41 -0800
X-CSE-ConnectionGUID: PU20GwqCSHqlwuhOjXDhpg==
X-CSE-MsgGUID: HY6uAftoRjq3+ju4NGmJYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20894664"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 16:28:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xihYT-000000004Rr-1sRZ;
	Wed, 30 Dec 2026 00:28:37 +0000
Date: Wed, 30 Dec 2026 01:27:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:797:1-20:
 xe_gt_sriov_pf_config_set_fair_ggtt_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...
Message-ID: <20261230012208.PSLbIgU8-lkp@intel.com>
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
TO: "Piotr Pi=C3=B3rkowski" <piotr.piorkowski@intel.com>
CC: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 8d86b9bdedcb5337efab33bda16825d9277d651a drm/xe/pf: Add locked vari=
ant of the fair VFs provisioning
date:   7 weeks ago
:::::: branch date: 30 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261230/20261230012208.PSLbIgU8-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 8d86b9bdedcb ("drm/xe/pf: Add locked variant of the fair VFs provi=
sioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230012208.PSLbIgU8-lkp@intel.com/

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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:797:1-20: xe_gt_sriov_pf_conf=
ig_set_fair_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:880:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:891:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:923:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1137:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1228:1-20: xe_gt_sriov_pf_con=
fig_set_fair_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1253:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1264:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1295:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1426:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1511:1-20: xe_gt_sriov_pf_con=
fig_set_fair_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1542:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1553:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1684:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1827:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1877:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1896:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2091:1-20: xe_gt_sriov_pf_con=
fig_set_fair_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2129:1-20: xe_gt_sriov_pf_con=
fig_set_fair_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2219:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2258:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2285:1-20: pf_bulk_set_exec_q=
uantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_h=
old(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_m=
aster_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2452:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2490:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2517:1-20: pf_bulk_set_preemp=
t_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __mus=
t_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_p=
f_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2672:1-20: xe_gt_sriov_pf_con=
fig_set_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is =
held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_=
shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2735:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2751:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2837:1-20: xe_gt_sriov_pf_con=
fig_set_fair_sched_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held=
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shar=
ed(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2953:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2999:1-20: xe_gt_sriov_pf_con=
fig_release_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but la=
cks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_g=
t_sriov_pf_master_mutex(gt)); check prototype

vim +797 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

e448372e8a8ed27 Michal Wajdeczko 2025-11-12  775 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  776  /**
8d86b9bdedcb533 Piotr Pi=C3=B3rkowski 2026-10-27  777   * xe_gt_sriov_pf_co=
nfig_set_fair_ggtt_locked - Provision many VFs with fair GGTT.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  778   * @gt: the &xe_gt (can't=
 be media)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  779   * @vfid: starting VF ide=
ntifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  780   * @num_vfs: number of VF=
s to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  781   *
8d86b9bdedcb533 Piotr Pi=C3=B3rkowski 2026-10-27  782   * The caller must h=
old the master PF mutex.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  783   * This function can only=
 be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  784   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  785   * Return: 0 on success o=
r a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  786   */
8d86b9bdedcb533 Piotr Pi=C3=B3rkowski 2026-10-27  787  int xe_gt_sriov_pf_c=
onfig_set_fair_ggtt_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  788  					       unsigned int =
num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  789  {
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  790  	u64 profile =3D pf_profi=
le_fair_ggtt(gt, num_vfs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  791  	u64 fair;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  792 =20
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  793  	xe_gt_assert(gt, vfid);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  794  	xe_gt_assert(gt, num_vfs=
);
ffab82b062a8e75 Michal Wajdeczko 2025-07-13  795  	xe_gt_assert(gt, xe_gt_i=
s_main_type(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  796 =20
8d86b9bdedcb533 Piotr Pi=C3=B3rkowski 2026-10-27 @797  	lockdep_assert_held=
(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  798 =20
196de4b20b6bf27 Michal Wajdeczko 2026-08-05  799  	fair =3D pf_estimate_fai=
r_ggtt(gt, num_vfs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  800  	if (!fair)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  801  		return -ENOSPC;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  802 =20
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  803  	fair =3D min(fair, profi=
le);
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  804  	if (fair < profile)
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  805  		xe_gt_sriov_info(gt, "U=
sing non-profile provisioning (%s %llu vs %llu)\n",
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  806  				 "GGTT", fair, profil=
e);
e448372e8a8ed27 Michal Wajdeczko 2025-11-12  807 =20
196de4b20b6bf27 Michal Wajdeczko 2026-08-05  808  	return xe_gt_sriov_pf_co=
nfig_bulk_set_ggtt_locked(gt, vfid, num_vfs, fair);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  809  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  810 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
