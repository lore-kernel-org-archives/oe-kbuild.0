Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255379;
	b=zC0/adCETVHe63yobezKCAS2AWBqJmpjr9SByMIXoR3F5PJk0xz23CiEllNO+RA/AQd8
	 0CzbcbNywuWIKFKDVQClxPOkj/lXQO+Ahni9/nmnkPuHKyp/Iyb/QS0KBD6w0Uzs1zdM5
	 NKb1A9i9sK0ulfM09YdkDblbrpeK6LmsIfAlmx2//uXrxR/Fqa3Tt5jp5jtBEp/4R1ONU
	 cKOieKiEYOrWL9aacTNlOUb6+s3LlBR0PqbTgwjYVf1vxk3KbFIkQEy9FPQxSrWPbvY4L
	 3za7H/sqivkt8g2JYfkfJKQJcfAmbysPOErKM3kubr6k3eG3XMbNJDv+c56jCKYPRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=L9Hd1Ez+PTePqxBTB+BW2pYbCZ6ts7XoMjUfU/qTNdE=;
	b=Ja8dLB9NVfnINdIoc7CgYXDU36gpJTr0f91jmtlOHPcW0hD5pRsf+82YRxkb93JFCZvI
	 3PW1nwGtzG1q03ZKaDPbeeFpV8x2LrqDOCFVZLE/1yFEdz6MyTbxOsuls5sRdh3ni88dR
	 r7OSeiIRsOwsDnwWeoBDdUmilSptq0limzSN2ZvOECpOKKQrNlIUAwHJMPE/t3ovIjTyA
	 OwD00sJNXQvxlrVW4u7VulIsAwsMTSqAF6iTaqOD1NZzMiozXKjZM0/n6dKlYYfBhNci+
	 fjBNFvtyDK7fFaXrIrsDITU4FmJd1H5a7jCpqDJs/S6dDzpPnOJNMjjr1pqspWDW3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FFFC9uVA;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA75606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 23:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FFFC9uVA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796255378; x=1827791378;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=L9Hd1Ez+PTePqxBTB+BW2pYbCZ6ts7XoMjUfU/qTNdE=;
  b=FFFC9uVAzSMmiPg7uMw2hla8lRiB9XNRnuI61Jv6k74GRKuKDvq8FPhs
   3+NZCt5i8qlZ8vDXCHzrwTZtBX30en7SKfgUghTPcCCL6DAWVK/n7JCti
   hqXBWHVmqkwxN04nSnmj9Qq6RhXcqaeM7ymhgsRmHirzowSUEL/hy/2MH
   C70TViF+3Y6CNeB/add3th8VKbCgzwucq/WTA+QT1I3HJdPxEXqmD1i4t
   LOwz+N7uk0pnT74tiO2xxp/ocUksyWZKMF+l6O1UWJSo5bH47gjI0+wGu
   +VNUxOKdMxWNcgWoDcEgHLDP8GaknmnzibhG3pHkVi1D9EFBoIPLRuNHV
   g==;
X-CSE-ConnectionGUID: Hy56vtDjQA6VapWoUK3J2g==
X-CSE-MsgGUID: Ny8aIiTmRiSlzdelpEAPWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5216728"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5216728"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:49:37 -0800
X-CSE-ConnectionGUID: V6lVrSEUTry+GAGtIqIzqQ==
X-CSE-MsgGUID: H7tac7LRQ6aOMcChpf86jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13447271"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 02 Dec 2026 15:49:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYu4s-00000001gSj-24rF;
	Wed, 02 Dec 2026 23:49:34 +0000
Date: Thu, 3 Dec 2026 07:48:55 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 08/33] drm/ttm: Bound page (re)allocation per
 defragmentation move
Message-ID: <20261203071336.MjsLE1i8-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261201234915.3305331-9-matthew.brost@intel.com>
References: <20261201234915.3305331-9-matthew.brost@intel.com>
TO: Matthew Brost <matthew.brost@intel.com>
TO: intel-xe@lists.freedesktop.org
TO: dri-devel@lists.freedesktop.org
CC: Carlos Santa <carlos.santa@intel.com>
CC: Ryan Neph <ryanneph@google.com>
CC: Natalie Vock <nat@pixelcluster.dev>
CC: Arun Pravin <arunpravin.paneerselvam@amd.com>
CC: Matthew Auld <matthew.auld@intel.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
CC: Maxime Ripard <mripard@kernel.org>
CC: Thomas Zimmermann <tzimmermann@suse.de>
CC: David Airlie <airlied@gmail.com>
CC: Simona Vetter <simona@ffwll.ch>
CC: linux-kernel@vger.kernel.org
CC: "Thomas Hellström" <thomas.hellstrom@linux.intel.com>

Hi Matthew,

kernel test robot noticed the following build warnings:

[auto build test WARNING on drm-tip/drm-tip]
[also build test WARNING on next-20261130]
[cannot apply to drm-xe/drm-xe-next drm-misc/drm-misc-next daeinki-drm-exynos/exynos-drm-next drm/drm-next drm-i915/for-linux-next drm-i915/for-linux-next-fixes linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Matthew-Brost/drm-ttm-pool-Allow-backing-off-reclaim-at-the-beneficial-order/20261201-154843
base:   https://gitlab.freedesktop.org/drm/tip.git drm-tip
patch link:    https://lore.kernel.org/r/20261201234915.3305331-9-matthew.brost%40intel.com
patch subject: [PATCH v4 08/33] drm/ttm: Bound page (re)allocation per defragmentation move
:::::: branch date: 23 hours ago
:::::: commit date: 23 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261203/20261203071336.MjsLE1i8-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203071336.MjsLE1i8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203071336.MjsLE1i8-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'defrag_old_tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'defrag_capped' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'alloc_count' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'old_cursor' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'p' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'pool' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'ctx' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'alloc' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'defrag_old_tt' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'beneficial_order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'gfp_flags' not described in 'ttm_pool_alloc_iter'
>> Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'defrag_capped' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'order' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'page_caching' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'allow_pools' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'fail_beneficial' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'alloc_count' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'old_cursor' not described in 'ttm_pool_alloc_iter'
   Warning: drivers/gpu/drm/ttm/ttm_pool.c:1005 struct member 'p' not described in 'ttm_pool_alloc_iter'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
