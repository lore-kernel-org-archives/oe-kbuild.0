Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600964;
	b=htVveQOl1OwFnlQmp641fSvi1y4IkHtFdpfqMGPQGM0B7LInockaFqMUkFWqWlMgi80m
	 9MWq7MtQwDQELglHRhJlHyz3fKrnDl2/2M9F7bTVmM2CGOLqrLJx/j0jKovVtgvURDCPN
	 uoiH+I0aou0H/xY/WYoouScFMs2YC8eY2uZ5icZMbEKjuS/I5oHX3s8VriaD42fqk2lfj
	 PZoOQNaQWfMA8sjWdRCUJfUPjEecPsAD0HP1r2kqw7lqTWaGxfpyu9Fihz/c9Fb0wdyVr
	 4QBdqZwtaOA6K0Q6yonzGqXI12gS5Dsak1oYyXEHmH3UeuxzUJeUyPrBUrVaAjTKg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600964;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ezoRZUy0wA+eSJKVAJG+eWZZow/KKFrev88hgsWxBxk=;
	b=UPrVseSE/TXCcemYYgpzo62gROvuddPpYi6sy8HdTXzyJymhunf5B5A32/+dXxb8aT0L
	 H/LfRX7BJAIY6k8vv4WmCLaJkh8h2OIa2wbVqrLq+l5pi1FpXSDGSR88hwpfIARODos/x
	 /Xgi8Shx31fGC4iQSq4PH5rtGG6wJXS6tB9fUAvM408j2m3AF2OpQr9XjOrM1EkyiJVk2
	 ZYgU/bnbbTmXh3wPtSeuyTlk9aM8Vq3K0Drz296JtOVdVTRXGUSsNbuVBE9HhX0BoE9/5
	 iNyuiXT6AhJiJp/be2CY+k9LzP4vJexAhUNusaHCQTvG3vZbtgZu04Orb+FfN5D2KfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NpkeDdYK;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE86606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 03:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NpkeDdYK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798600964; x=1830136964;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ezoRZUy0wA+eSJKVAJG+eWZZow/KKFrev88hgsWxBxk=;
  b=NpkeDdYKScVTagTlEmA9ZJDSLBuE9S0JRBfdUGO5kuM0hN6Vw1DMCuWX
   FfnfdNce2WUcgwIbNgSEcD+Ihp2fXbg/hUI0xV9AJUOQjhYht6vP/T/qh
   ZqY4CvW5htiDeH+5hSy6LYzt+1VOywX3TKjYFVMU52x8oOWB7zzqTgzE/
   axiqfiW+qpKxSCXXwujIZQjzgya/BQSYoKI0PiK/fJllCQkOvXwtapHXg
   anvKC8ttLHivme6Ba9r+5UawcSMDTaZRfgahxzGeYO3wxTFJvZTX/rjLG
   h9Ga1TfJspr1hiPG+HP53qoSnND4vaV+Ywo0D1pQNLT57qbNP2dFQVsYm
   g==;
X-CSE-ConnectionGUID: 7rZ0q5UBTCK1c0cK6eX7gg==
X-CSE-MsgGUID: ZG1wyr4EQFmZxO9pFA4Edg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7417135"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7417135"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 19:22:43 -0800
X-CSE-ConnectionGUID: 9dTouBz9TFK0ceLcu+8xMw==
X-CSE-MsgGUID: KdIUByqAQC6JO4TRMvTuDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17764457"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 29 Dec 2026 19:22:42 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xikGt-000000004UH-2hIw;
	Wed, 30 Dec 2026 03:22:39 +0000
Date: Wed, 30 Dec 2026 04:21:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20:
 xe_reg_whitelist_oa_regs() asserts &gt->oa.gt_lock is held but lacks
 __must_hold(&gt->oa.gt_lock) or __must_hold_shared(&gt->oa.gt_lock); check
 prototype
Message-ID: <20261230041132.9wYk29yS-lkp@intel.com>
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
TO: Ashutosh Dixit <ashutosh.dixit@intel.com>
CC: "Thomas Hellstr=C3=B6m" <thomas.hellstrom@linux.intel.com>
CC: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: ef78e2a22f72c892fd6663f0760abd208d49a3e2 drm/xe/rtp: Ensure locking=
/ref counting for OA whitelists
date:   6 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 6 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/a=
rchive/20261230/20261230041132.9wYk29yS-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: ef78e2a22f72 ("drm/xe/rtp: Ensure locking/ref counting for OA whit=
elists")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230041132.9wYk29yS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20: xe_reg_whitelist_oa_regs=
() asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock) o=
r __must_hold_shared(&gt->oa.gt_lock); check prototype
>> drivers/gpu/drm/xe/xe_reg_whitelist.c:277:1-20: xe_reg_dewhitelist_oa_re=
gs() asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock)=
 or __must_hold_shared(&gt->oa.gt_lock); check prototype

vim +258 drivers/gpu/drm/xe/xe_reg_whitelist.c

b422babd77fac2c Ashutosh Dixit 2026-06-15  246 =20
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  247  /**
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  248   * xe_reg_whitelist_oa_regs=
 - whitelist oa registers for gt
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  249   * @gt: gt to whitelist oa =
registers for
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  250   *
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  251   * Whitelist OA registers b=
y resetting RING_FORCE_TO_NONPRIV_DENY
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  252   */
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  253  void xe_reg_whitelist_oa_re=
gs(struct xe_gt *gt)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  254  {
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  255  	struct xe_hw_engine *hwe;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  256  	enum xe_hw_engine_id id;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  257 =20
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15 @258  	lockdep_assert_held(&gt->o=
a.gt_lock);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  259  	if (gt->oa.whitelist_count=
++)
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  260  		return;
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  261 =20
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  262  	for_each_hw_engine(hwe, gt=
, id)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  263  		__whitelist_oa_regs(hwe, =
true);
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  264  }
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  265 =20
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  266  /**
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  267   * xe_reg_dewhitelist_oa_re=
gs - dewhitelist oa registers for gt
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  268   * @gt: gt to dewhitelist o=
a registers for
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  269   *
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  270   * Dewhitelist OA registers=
 by setting RING_FORCE_TO_NONPRIV_DENY
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  271   */
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  272  void xe_reg_dewhitelist_oa_=
regs(struct xe_gt *gt)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  273  {
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  274  	struct xe_hw_engine *hwe;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  275  	enum xe_hw_engine_id id;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  276 =20
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15 @277  	lockdep_assert_held(&gt->o=
a.gt_lock);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  278  	xe_assert(gt_to_xe(gt), gt=
->oa.whitelist_count);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  279  	if (--gt->oa.whitelist_cou=
nt)
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  280  		return;
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  281 =20
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  282  	for_each_hw_engine(hwe, gt=
, id)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  283  		__whitelist_oa_regs(hwe, =
false);
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  284  }
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  285 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
