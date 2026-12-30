Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634816;
	b=1oDVaQQtJpwcAtM4e7NCxEYcYqr25JvbCTC91ih2hQlmvW4m274AVr1x+gDXTbdJBNLj
	 YjXDOyD7qmaKcg4GplqGptT1R29Af7jkcOQyY1oF97EO/mgAsV6WSH/lwbURvZE6godPG
	 WXCkN2gwG6V2wxb+BscTPBXfrpAeBhi4ZuZ96WSRdkssDZ4SO0RsqdtPrxA9V+I04gjCe
	 3CSorsF29EIJ0y4ozoo7BpDGAITRdmdMJWGyvwkNcKbqyGqt3hduOT3UBwxuOcwXUIQvc
	 opZaZSy2sl5acazQr8U/ONc/hd8MJc4n7AqMPUrFh0+BwfvZr7l58LW4SEov7lNzF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7YNDYEFB1JYfe8VDtGKLzBL6L++gH/nMA0hEuQDk9Ic=;
	b=3wvjckPDuIrbDhARpAFKGBkih1kmwZljOyqeebW/3lwcNhdO+MgmbmDBl6jTqX67pfco
	 vLj20c5iZOVqzJ/AQVX5JVsoNYPyPGgGG6cC5YsxfzRibEKV1nWqJUi91NidAGW/mVnk/
	 72zT5dmVRvXmXdqT1wq5AZqIx/ao3hoZArT5sgS+px9j9ydIF8o4MHr9SqD+TIk4VnXKB
	 oYb1I6V7xs+SO2wNgIospXSOw4QjeDEvT4vRIJT3iKv7zimcttuPq7fkq0we//KKhR1Zz
	 RIIc9BUAGOTKG1trcxUF8R7TPEHD4IhhK7jG7eVL7JenGmLxUInMxtaATs0Ch/8r3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hhWKg/oH";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F76606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 12:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hhWKg/oH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798634816; x=1830170816;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=7YNDYEFB1JYfe8VDtGKLzBL6L++gH/nMA0hEuQDk9Ic=;
  b=hhWKg/oHlj4uLHBinrTWXHD7gB74z/8TRjriOVCyMDFuXAyc9kr8NIa1
   tLlsrms6MpbpW/SxNJV96H46Te/T57g+3iuIHAglThU/C+8GZ0JyARmgq
   YmPDHoMdnCeQiPMltryH/VXwgA+8T+nNIuV4yiV2+UpEaUj5NmbCJg1+o
   /T+Qjb50joQlousewL3vpdvjYT6HXb57vx9KNiXeP/7qzsBlkO4CEV/MJ
   LmeokgyzEbU21WWVhQs+vmzcolk7IEdDcWcgVkWPJiW97RYKiwqUueS++
   LpM7Ye4PC4nO/o9sprWwRNHGnABOLp2fnqBHE9UsH6jnwZRhN6RkNOXei
   Q==;
X-CSE-ConnectionGUID: QBBUMJc+TNuwXv8R6CsOTQ==
X-CSE-MsgGUID: SSX7sudtTMyjOolKvv/dSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626552"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626552"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:46:56 -0800
X-CSE-ConnectionGUID: EHMDtZ9kR8uUMpPRwlJLiQ==
X-CSE-MsgGUID: 7SmnwM9OQ4+KvZnZfyfllg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20543755"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 30 Dec 2026 04:46:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xit4u-000000004bl-2XbH;
	Wed, 30 Dec 2026 12:46:52 +0000
Date: Wed, 30 Dec 2026 13:45:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20:
 xe_reg_whitelist_oa_regs() asserts &gt->oa.gt_lock is held but lacks
 __must_hold(&gt->oa.gt_lock) or __must_hold_shared(&gt->oa.gt_lock); check
 prototype
Message-ID: <20261230133832.yOEzMqMC-lkp@intel.com>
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
:::::: branch date: 11 hours ago
:::::: commit date: 6 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/a=
rchive/20261230/20261230133832.yOEzMqMC-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: ef78e2a22f72 ("drm/xe/rtp: Ensure locking/ref counting for OA whit=
elists")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230133832.yOEzMqMC-lkp@intel.com/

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
