Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297101;
	b=aqtlsvqlEoAABHDuROBvwp06zz+nQ2P8OzYJRXCL4sBj1Lz6HkOLYAGiDgngAyrQgdkB
	 tHhqZsQ5p8hVddwN92dKRsSrTKgSb2+L3kJQX2MYVeh5YsRO6SZHNhzNRD+yJmgzJMhQE
	 r0S7wumipeUvW55TrGulfzdO7QY185KpcrFeDWIQQ6GilKpJTnRm8p4jugEbHKxQOVtUp
	 Ldj7BojEt/D5ORB9/ICFnXRSK+lmVAdCVHHCh+6pHT82xp7weX+dhFAwYAcJATVzsLyUH
	 QleMq4qFFTNIBTkyOOiswo+UDMtwT7r8O1bGSHir0yQQatxBjTOHFPz2YT0rvXWy1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297101;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x0cJbhq2UeTdfKcgbIZQWFafgwUQwCdl59WdAkYE+CY=;
	b=S1SD1xwiz2QBDHW99VpqRx2cG29zzRVlbnauS+6qHkUYzkjyNRLYCeRaFGBCUiw0fiH0
	 mTKPSgElCipnHJ1eEvmr6tgiWoVWyRqQb1w+jix6JHpp4Lf3OxtFyHBPKdWt7ByMrLhm0
	 IvoKwgU4t6CD8mleMh4Eb5R5SLPiVJTsTaourHiG/I6OBSU6lzteH7AndaZz2Hn9swlxn
	 L6mvC/x2DT7AzD2CuicEobotjlFjqU90jLytaL/hW2NMIiA8wd5/gwkKtjY8XL9V/ze52
	 8deJILkC6O5bCpSICs1ADdA/JZ+aD9weJvVzazP2jd9dC883k6XuaAeldCCYW9MIkuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FzJKLKbW;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A4A606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 11:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FzJKLKbW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297101; x=1827833101;
  h=date:from:to:cc:subject:message-id;
  bh=x0cJbhq2UeTdfKcgbIZQWFafgwUQwCdl59WdAkYE+CY=;
  b=FzJKLKbWH2r9QsawKxZueJ7Jmhwz892XIv0pRP81/+ebv+C0U/ogzhJv
   luCkbcxN7piV3G7hs8ZB+WzwsoAw2mQDGQbcMMV9LKd+RsPqckGxO92Rc
   ZNpP6yvgW4yrfGg51nHPQ0XMK2+k97+/7VhygKCUZjao3kfwS3Mzd5aP2
   IQHWBFB3wKV7v805KL/ozCVmcpeeGRoHRGZhRfwhFzmQvFxcmQnEQgJEA
   17L6lObsuiSSz8VhYrzjZ+pmz6wVqz3tK2qmRh41k2KHknLO9FwwO2WbY
   4XSuYEijEMzgBG3waaGcW5B663hQ/I/SXZujU2QgPUXuOdHlAyiZebwAE
   Q==;
X-CSE-ConnectionGUID: 6xICrJo6TcCF9SDpG8AmtQ==
X-CSE-MsgGUID: CMmseIKbQpKzERQ7oVQ2qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5167526"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5167526"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:25:00 -0800
X-CSE-ConnectionGUID: b5IAMrPVRouq0BeSqRNWhQ==
X-CSE-MsgGUID: rlnMWutmQW2hY6Mcw72wig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13990751"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 03:25:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ4vp-000000003hi-2tqv;
	Thu, 03 Dec 2026 11:24:57 +0000
Date: Thu, 03 Dec 2026 12:24:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [drm-xe:drm-xe-next 2/3] drivers/gpu/drm/xe/xe_debugfs.c:124
 inject_mempage_offline_trigger() warn: curly braces intended?
Message-ID: <20261203121636.kCEpxQcM-lkp@intel.com>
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
CC: intel-xe@lists.freedesktop.org
TO: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: Arvind Yadav <arvind.yadav@intel.com>

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: b2d368d1b266e6a4d0e0b400106847e8b4100c1f [2/3] drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
:::::: branch date: 3 hours ago
:::::: commit date: 5 hours ago
config: csky-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203121636.kCEpxQcM-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261203121636.kCEpxQcM-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/xe/xe_debugfs.c:124 inject_mempage_offline_trigger() warn: curly braces intended?

vim +124 drivers/gpu/drm/xe/xe_debugfs.c

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03   98  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03   99  static ssize_t inject_mempage_offline_trigger(struct file *f,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  100  					      const char __user *ubuf,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  101  					      size_t size, loff_t *pos)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  102  {
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  103  	struct xe_device *xe = file_inode(f)->i_private;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  104  	struct xe_tile *tile = xe_device_get_root_tile(xe);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  105  	struct xe_vram_region *vr = tile->mem.vram;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  106  	u64 pfn;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  107  	int ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  108  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  109  	if (!vr)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  110  		return -ENODEV;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  111  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  112  	ret = kstrtou64_from_user(ubuf, size, 0, &pfn);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  113  	if (ret)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  114  		return ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  115  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  116  	if (!xe_fault_mempage_offline())
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  117  		return size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  118  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  119  	xe_warn(xe, "Page offlining test interface accessed. Notice: Offlined or reserved memory pages cannot be reclaimed dynamically. A driver rebind (unbind and bind loop) is required post-test to clean up.\n");
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  120  	if (pfn == 0)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  121  		return xe_ttm_vram_inject_fault(xe) ?: size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  122  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  123  	/* User provided PFN - convert to DPA and inject */
b2d368d1b266e6a Tejas Upadhyay 2026-12-02 @124  		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  125  }
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  126  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
