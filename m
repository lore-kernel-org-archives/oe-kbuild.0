Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326882;
	b=cJVgP0jNm/VYHhjcjndz6HlxWEm1ncP+xGpi/mo43z8C0OUtjSfpkw5T6/ZfiF/gFhDt
	 d+E0x8JZn4sPLTT5eAUMZGVFUSm9pwFi0pp9+F4KJysjt7NMNqi7sBY1QTuKmd957Inkz
	 YV7axNYZ4q+OXXlQowZbL90jdnm/0g+nirvOCO9QlCwvv26WCBwPrcbS2+r0TowQIfhIt
	 Oa4EZt6JPjN/e1lAXKjA6dJ41oV+28v1+WNArqFJ0IqQyostijthkerwnjVT6hGF53Kul
	 aRJcMp9MvdgXHNIhwSkXwKZ9z+qEpUPFs5pjqnBmLUxByS1hOfu4/QobsfQl5Tco/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VjPZYkbIP6/y0aVrK5JMwnN9J5nByp3RIzkbvadP5t0=;
	b=iL5YfTVtJ4w8xffxHV0inIrkfEHBwMqFfxbke11Lo3B6uEOveWAw8YjQi9UFsa2Uhnse
	 1pU8+hRd4J0nv4SMWLnaP/hh9k77R1Eun5otiKTelk+dyrsPMlH/j6egupSDp/2tZ3NLI
	 t9ZeVasq28ha8ipfWYwm6OItncmj8RStGqz2qRiwLLJPal6V6WFzeeFkgm9g4fmG0X6NN
	 F44vlbA7XlX/VCFB8bpD7Lqdy6GJ/oH6EIz5s2v99AYJnzykzuPB/W4SuRHCKZTiU6Ija
	 vpaD0u+ETO6KZEqcbhK71GYl/dki4h1w0pULTsD6tWFqCKBpotvj5sSKUivyjCU/cHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDLJh5PI;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738FE60A3826
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738FE60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDLJh5PI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326883; x=1827862883;
  h=date:from:to:cc:subject:message-id;
  bh=VjPZYkbIP6/y0aVrK5JMwnN9J5nByp3RIzkbvadP5t0=;
  b=GDLJh5PINuXiajRRP68nvFxRiLCjak3bDv/Zw2WHPIZ/ZFFddZZ+VrCi
   cgyIFGnhUkhz5P4smqwYxUOlDYJFFooYCEXxGMPXZtDey0M8JgNWBKbUT
   1mMIwavCsct9ndEjaXqLAvDKX2N4N0xG4mbEPN09aOXAVHmH84qk4jkN8
   +k9ikOB4U1Gd17hWA/7nX6PjSnqr2fOG3bziqClbkGekpzdToMsysEtfi
   NBMsT70z8iI8THNcgkiX5k84nLiS3wuSto7jqv8sEFpuBWRIHLGH04fQZ
   oeVCXROezXKnWYnfNx9Myy49Jy5USVcfkCSM4KBDOj/z+gfNh/QBguKj0
   A==;
X-CSE-ConnectionGUID: EIG/zw7wSt2/goMIl9I0rQ==
X-CSE-MsgGUID: uvTR879NQPuygTI/UxY4XA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5311464"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5311464"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:41:23 -0800
X-CSE-ConnectionGUID: B3X3m6NvRzKz8YqO0WyM5A==
X-CSE-MsgGUID: TGe+LNK9TQ6oqh4yqlPoCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14062126"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 11:41:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCgB-000000003tq-1F9r;
	Thu, 03 Dec 2026 19:41:19 +0000
Date: Thu, 03 Dec 2026 20:40:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 drivers/media/platform/arm/mali-c55/mali-c55-params.c:555:23: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203203747.udEp83Kh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Daniel Scally <dan.scally@ideasonboard.com>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 01535ea086746ebc9ba3b0d817285ae89ec5ae0d media: platform: Add mali-c55 parameters video node
date:   1 year, 1 month ago
:::::: branch date: 3 hours ago
:::::: commit date: 1 year, 1 month ago
config: arc-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203203747.udEp83Kh-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203203747.udEp83Kh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 01535ea08674 ("media: platform: Add mali-c55 parameters video node")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203203747.udEp83Kh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/arm/mali-c55/mali-c55-params.c:555:23: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/arm/mali-c55/mali-c55-params.c:555:23: sparse:   also defined here
   drivers/media/platform/arm/mali-c55/mali-c55-params.c:617:13: sparse: sparse: context imbalance in 'mali_c55_params_return_buffers' - wrong count at exit

vim +555 drivers/media/platform/arm/mali-c55/mali-c55-params.c

01535ea086746e Daniel Scally 2025-11-11  549  
01535ea086746e Daniel Scally 2025-11-11  550  static int mali_c55_params_buf_init(struct vb2_buffer *vb)
01535ea086746e Daniel Scally 2025-11-11  551  {
01535ea086746e Daniel Scally 2025-11-11  552  	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
01535ea086746e Daniel Scally 2025-11-11  553  	struct mali_c55_params_buf *buf = to_mali_c55_params_buf(vbuf);
01535ea086746e Daniel Scally 2025-11-11  554  
01535ea086746e Daniel Scally 2025-11-11 @555  	buf->config = kvmalloc(v4l2_isp_params_buffer_size(MALI_C55_PARAMS_MAX_SIZE),
01535ea086746e Daniel Scally 2025-11-11  556  			       GFP_KERNEL);
01535ea086746e Daniel Scally 2025-11-11  557  	if (!buf->config)
01535ea086746e Daniel Scally 2025-11-11  558  		return -ENOMEM;
01535ea086746e Daniel Scally 2025-11-11  559  
01535ea086746e Daniel Scally 2025-11-11  560  	return 0;
01535ea086746e Daniel Scally 2025-11-11  561  }
01535ea086746e Daniel Scally 2025-11-11  562  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
