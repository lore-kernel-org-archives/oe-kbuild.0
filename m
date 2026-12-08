Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703610;
	b=vZg73leWQvnSjRZUZzCgR5TpIUJoJxu/QGK9CzDrsIWl5XZnSWNxyAsOngsquxnjDX6m
	 ZnsyfcjEbge82k/ZzKe2+OowR/V7KXFllXvT1D3ZmnUkKGcOOChxWNFdP/dmMIoFRN2Py
	 labSgVJ5+nd3QOHytaFfCObvbzRpe2qqY4d4qDRswDlTTO2H54v389PPMcb4HE2Lddaou
	 +8HFDQBoKF2hPXIyysOLxLJYLoqNCPrjHnmGPm/8EZj6B/tidnn4hi5JNqPn7z8j06mIj
	 Enr9jdpFc9mAkOlqtSdOatZC9h9/gxfjNdu25Fkf1zh3hPQEAFH8IXCMvalkkwcs/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wo+zk9noWIZV+zpCnlIF7xG++Zn8nt200rknsPMZeGA=;
	b=Brf4/RadehTxFKVyweNu7CiDNobkAnbWzSNgau4QAwq9USPYfSddWfXng8GvfNR5B3+Z
	 Q4cOssXC7JpxEk9z+1xojNC1uNmHqRIOZfvr83Gz/GLLGE3kkuAMt0rpreM/bvQ5QaqLt
	 g6GpM93pQtQybtUYbIr6P12VVhsOt0P3UHLzUHd2LxzjPdbPQ3JMFjy5N/kIt04KXH9i5
	 6G9gWQLn5CVCi6ePF1QptzmMZAn+/tpcRVxhZBWokALZGl3qJO0kIr6y6qWpZ54NU+/S1
	 TPbQxTM+rbGECxdFhNbofM3FBMYAOf0TZSonAGcGVeB+W8xntMTTN8Z7oBUKh6d4yOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lX+NavZ5;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4452E606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 04:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4452E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lX+NavZ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796703609; x=1828239609;
  h=date:from:to:cc:subject:message-id;
  bh=wo+zk9noWIZV+zpCnlIF7xG++Zn8nt200rknsPMZeGA=;
  b=lX+NavZ5MH/vLxwZ5GR04VEg43rZsMrSCiDHEYJzE1zjwkx1lxO6h6mq
   fr0+98AONaXhuwkY1zYTFzK/xIqBQtZeSqj0LlPx+OSobkmojsOwE+R5r
   NHB9FQlFLGma12gsnN0wpiSSO7hAZgLdM3hk1raYvlD1SXypck9D2upPE
   6uQ9lCUEh9N5veIZI6fGSgS38iCkkxFq5osbe++kgqYU0dy6qCRdQt4d8
   IMpQ4Vf/h0nv81C40XAtxbPKxvME+cBSdeYT3Vw7miy/TcGVlU5vGlEuY
   Yu5rubOKBCuWJHZ9xFI9mMACQN9jZkXmoaUlrtAoP9jA4T2ALpS1T2+UQ
   w==;
X-CSE-ConnectionGUID: ianLX7G+QCSK9Cbc6luzQA==
X-CSE-MsgGUID: PmQE7R6NRVea5o6Q+eSS5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5619583"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5619583"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 20:20:08 -0800
X-CSE-ConnectionGUID: Qb27/7UeTmGNPFqLeEBsdA==
X-CSE-MsgGUID: /08LMATqRVuEHYS2OUQcUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16500546"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 20:20:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xamgP-000000005lm-1QNa;
	Tue, 08 Dec 2026 04:20:05 +0000
Date: Tue, 08 Dec 2026 05:19:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [asahilinux:bits/240-isp 37/105]
 drivers/media/platform/apple/avd/avd-h264.c:613 avd_h264_start() warn:
 missing error code 'ret'
Message-ID: <20261208051928.ilQ5BKT3-lkp@intel.com>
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
commit: 0613eeeada95092a86b5e7864409f2487cc9234d [37/105] fixup! media: apple: avd: add a dedicated "submit" step
:::::: branch date: 13 hours ago
:::::: commit date: 5 weeks ago
config: arm64-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208051928.ilQ5BKT3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208051928.ilQ5BKT3-lkp@intel.com/

smatch warnings:
drivers/media/platform/apple/avd/avd-h264.c:613 avd_h264_start() warn: missing error code 'ret'

vim +/ret +613 drivers/media/platform/apple/avd/avd-h264.c

4abef97266db7c7 sofus 2026-06-30  585  
4abef97266db7c7 sofus 2026-06-30  586  static int avd_h264_start(struct avd_ctx *ctx)
4abef97266db7c7 sofus 2026-06-30  587  {
4abef97266db7c7 sofus 2026-06-30  588  	struct avd_h264_ctx *h264_ctx;
4abef97266db7c7 sofus 2026-06-30  589  	struct v4l2_ctrl *ctrl;
4abef97266db7c7 sofus 2026-06-30  590  	int ret;
4abef97266db7c7 sofus 2026-06-30  591  
4abef97266db7c7 sofus 2026-06-30  592  	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl, V4L2_CID_STATELESS_H264_SPS);
4abef97266db7c7 sofus 2026-06-30  593  	if (!ctrl)
4abef97266db7c7 sofus 2026-06-30  594  		return -EINVAL;
4abef97266db7c7 sofus 2026-06-30  595  
4abef97266db7c7 sofus 2026-06-30  596  	ret = avd_h264_validate_sps(ctx, ctrl->p_new.p_h264_sps);
4abef97266db7c7 sofus 2026-06-30  597  	if (ret)
4abef97266db7c7 sofus 2026-06-30  598  		return ret;
4abef97266db7c7 sofus 2026-06-30  599  
4abef97266db7c7 sofus 2026-06-30  600  	h264_ctx = kzalloc(sizeof(*h264_ctx), GFP_KERNEL);
4abef97266db7c7 sofus 2026-06-30  601  	if (!h264_ctx)
4abef97266db7c7 sofus 2026-06-30  602  		return -ENOMEM;
4abef97266db7c7 sofus 2026-06-30  603  
4abef97266db7c7 sofus 2026-06-30  604  	ctx->priv = h264_ctx;
4abef97266db7c7 sofus 2026-06-30  605  
0613eeeada95092 sofus 2026-09-12  606  	/* assume one slice per row */
0613eeeada95092 sofus 2026-09-12  607  	h264_ctx->alloc_slice_num =
0613eeeada95092 sofus 2026-09-12  608  		ctrl->p_new.p_h264_sps->pic_height_in_map_units_minus1 + 1;
0613eeeada95092 sofus 2026-09-12  609  	h264_ctx->slices =
0613eeeada95092 sofus 2026-09-12  610  		kzalloc(sizeof(*h264_ctx->slices) * h264_ctx->alloc_slice_num,
0613eeeada95092 sofus 2026-09-12  611  			GFP_KERNEL);
0613eeeada95092 sofus 2026-09-12  612  	if (!h264_ctx->slices)
0613eeeada95092 sofus 2026-09-12 @613  		goto err_free_ctx;
0613eeeada95092 sofus 2026-09-12  614  
4abef97266db7c7 sofus 2026-06-30  615  	ret = avd_h264_alloc_bufs(ctx);
4abef97266db7c7 sofus 2026-06-30  616  	if (ret)
4abef97266db7c7 sofus 2026-06-30  617  		goto err_free_ctx;
4abef97266db7c7 sofus 2026-06-30  618  
4abef97266db7c7 sofus 2026-06-30  619  	return 0;
4abef97266db7c7 sofus 2026-06-30  620  
4abef97266db7c7 sofus 2026-06-30  621  err_free_ctx:
4abef97266db7c7 sofus 2026-06-30  622  	kfree(h264_ctx);
4abef97266db7c7 sofus 2026-06-30  623  	ctx->priv = NULL;
4abef97266db7c7 sofus 2026-06-30  624  	return ret;
4abef97266db7c7 sofus 2026-06-30  625  }
4abef97266db7c7 sofus 2026-06-30  626  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
