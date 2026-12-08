Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697547;
	b=PN74wb0/GJ5LRsqZ0S3bUQVbKS5R3htlakEe+odPPY6y7hSDhWiim88CFoAuP30RUOnm
	 TytwFEe+7UYV1oaZkKIKCoRXFdO+NfAWlS7Uw3mtl53+0H3hh7pZp6/4Z1J9wTOAswIC0
	 4sONgvKTW2NRnVr6JTGWJaTsCTTTZH0sqBVvvJP440I01+wbImooJ3Dt9fz+7IndHnSug
	 tDID3t1DoXfDSneoUZkBeKhgcgyoTEIOJBb9p/27HexW063zZNhO+wCeJhKcxxJYaEAnF
	 cCdhHz2VxjsIKyYPob7ERkyZnbzFvJrLi3O9DeksvncR6aEshfa2rBRxLdWD66hSyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0nPcx+UGT7f6FZI96rakfh5WagV/xaPTdgMqDal5PKk=;
	b=z0ARSx9Tr19oWQUQGRVPFCZBs3/rljiTBKsdoBUtLLYBfojXIlVsSWmhH29Fw4nLvY1e
	 HLfDDYA2/kItixK2uJuufT0LnReZoDD669xarMPjlok4FXdbzICd6+9y1qwi2TsZjUUpw
	 bWkFEyWQfevBCBQWqCW2Vt9Uz00wALJxcrkLuJWzNt6JB1L73xOFMw0GVUV6rI7fLnwEj
	 dG+XvYgZpL/yBqpsK32cxkOdLBlqIma16ueMDUDV/6mWStj1ObGHRfGhP49fgK5sXijIv
	 P2X80fevJ/6mTM0RqplSBA4dY6ZP3LWr1FG9h8WDepK5GU8sMtPX+lO+LrNcBxL6rHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IrMjBkhd;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5429606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 02:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5429606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IrMjBkhd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796697547; x=1828233547;
  h=date:from:to:cc:subject:message-id;
  bh=0nPcx+UGT7f6FZI96rakfh5WagV/xaPTdgMqDal5PKk=;
  b=IrMjBkhd7PgC9QLsP2E79qWqKISFnmo183aVJmlMih3mjvx9L//EEDR0
   zeqpEebK9inzexNdZugEAvXRzhrMOGtBcoE36DaphFXrZNbqtnMXS0zk5
   0lXcSNMIqzSw8/Mjf0/RAgDwDnCxR5vGTlJnJuxQHTpac0F7orp4rPfmC
   R91APq7qE8XGy/j3iiGWv+YH6BEDSB7RoS4SOZ/p4dz5SdMchFBMR3Wtq
   61sB0zrrzKVl4pkaqs3d5C4GWwp57Y4M1q5qXnL77RZSK4eQnEQrevNyj
   dB+ne35kPCDQmLvR0StKgGWwv0xfG21l5rO2p83Whw/L28BzwbOd2Uppq
   Q==;
X-CSE-ConnectionGUID: dvSfwmm0QU6fIme6em1OBA==
X-CSE-MsgGUID: JwzOT9UOQxm9qYj5x3gDLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5518933"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5518933"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:39:06 -0800
X-CSE-ConnectionGUID: R4ODkt6/TUOSqEhwQswAIQ==
X-CSE-MsgGUID: noaSIzcySDmenZ/A45GNcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15377982"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 07 Dec 2026 18:39:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xal6d-000000005kE-0THG;
	Tue, 08 Dec 2026 02:39:03 +0000
Date: Tue, 08 Dec 2026 03:38:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [asahilinux:bits/240-isp 5/105]
 drivers/media/platform/apple/avd/avd-drv.c:135 avd_watchdog_func() warn: can
 'ctx' even be NULL?
Message-ID: <20261208033040.uoB2VwdI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: sofus <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   37066eb01395b1afdadb2cfe3ed9be919ec48982
commit: 4abef97266db7c7bbb1e9eb616c5fa3a3d03c7e6 [5/105] media: apple: add avd driver
:::::: branch date: 11 hours ago
:::::: commit date: 5 weeks ago
config: arm64-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208033040.uoB2VwdI-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208033040.uoB2VwdI-lkp@intel.com/

New smatch warnings:
drivers/media/platform/apple/avd/avd-drv.c:135 avd_watchdog_func() warn: can 'ctx' even be NULL?

Old smatch warnings:
drivers/media/platform/apple/avd/avd-drv.c:660 avd_probe() warn: 'avd->fw' from request_firmware() not released on lines: 633,638,644,660.

vim +/ctx +135 drivers/media/platform/apple/avd/avd-drv.c

4abef97266db7c7 sofus 2026-06-30  127  
4abef97266db7c7 sofus 2026-06-30  128  static void avd_watchdog_func(struct work_struct *work)
4abef97266db7c7 sofus 2026-06-30  129  {
4abef97266db7c7 sofus 2026-06-30  130  	struct avd_dev *avd;
4abef97266db7c7 sofus 2026-06-30  131  	struct avd_ctx *ctx;
4abef97266db7c7 sofus 2026-06-30  132  	int ret;
4abef97266db7c7 sofus 2026-06-30  133  	ctx = container_of(to_delayed_work(work), struct avd_ctx,
4abef97266db7c7 sofus 2026-06-30  134  			   watchdog_work);
4abef97266db7c7 sofus 2026-06-30 @135  	if (!ctx)
4abef97266db7c7 sofus 2026-06-30  136  		return;
4abef97266db7c7 sofus 2026-06-30  137  
4abef97266db7c7 sofus 2026-06-30  138  	avd = ctx->dev;
4abef97266db7c7 sofus 2026-06-30  139  
4abef97266db7c7 sofus 2026-06-30  140  	dev_err(avd->dev, "Frame processing timed out! Vp: %d (%02d)",
4abef97266db7c7 sofus 2026-06-30  141  		ctx->vp_slot, ctx->fifo_idx);
4abef97266db7c7 sofus 2026-06-30  142  
4abef97266db7c7 sofus 2026-06-30  143  	free_vp_slot(avd, ctx);
4abef97266db7c7 sofus 2026-06-30  144  	free_inst_slot(avd, ctx);
4abef97266db7c7 sofus 2026-06-30  145  
4abef97266db7c7 sofus 2026-06-30  146  	writel(0, avd->mbox + AVD_REG_MBOX_IRQ_ENABLE);
4abef97266db7c7 sofus 2026-06-30  147  	ret = avd_reset(avd);
4abef97266db7c7 sofus 2026-06-30  148  	if (ret)
4abef97266db7c7 sofus 2026-06-30  149  		dev_err(avd->dev, "failed to reset: %d", ret);
4abef97266db7c7 sofus 2026-06-30  150  
4abef97266db7c7 sofus 2026-06-30  151  	avd_job_finish(ctx, VB2_BUF_STATE_ERROR);
4abef97266db7c7 sofus 2026-06-30  152  }
4abef97266db7c7 sofus 2026-06-30  153  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
