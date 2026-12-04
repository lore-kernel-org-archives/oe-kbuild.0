Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347357;
	b=mgty+h0oG8C5Tf/dPQw+8eH2otP6+yLz2jI1Tv4RTFfoubP5YfEXCS2QdPhHChiG9vQ/
	 DIfTfoEGgqv6FBl2pTXdotJYY03LUuhPQg0YT4yXMGFMRqItyYQ+s7vjqcgWvga1gvYUo
	 NVsk3z3ohb3u8lJJXPPuMrqtM2qPRGGM3XeDk17mlHIf61tdlyKfaa+pZGFh+vXOA3lXm
	 04g/I6+/weev7xcleueE5TF/+hdf7wqu40QQoxR8/sFY6gZEe8xyw8lHffvaENiBQAiP2
	 u4tH1+KfGXGee8vq+ElMlCyxMJaYTYUH1qlMU0IvLa0d41PzbLEFVH9sV98hu67VJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347357;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b/4Im8ZNW9yyF4PxzFdMKblwOQvZ/lEW+jtIYUtzPG8=;
	b=LAlj52snYGpmYX9Kxii/LpMRIe2WgmgCbD7o68dthlUFt6hS08a9oN+5yLv6fCSJk4ez
	 1ydAoxEAWOB7/cbCaAVikp2XmY6BhxJlZ+/bsBUIYIGrLFoxyWzskrInBL4/o/yzXW+Oh
	 VzdO1KZMWbsjDsMcfO+M+VzJ3HxHhD6v4QC7NmbtdN99/dtLD3K/uEWKBEEym0JDyNNpH
	 y2NSqRXKjEjZcCTpJkxEJ7IUJph5+2wpfzOx3MCw38O68rMglR0XaDgunAVqdX4dM6//s
	 eMQp7rtLaADpTBLlcD/w1xGUMJrkQNIjhcfff08JlwERc5exRZSwrH8ZsrS2fysAZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McAp9VWO;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A576606A32D
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A576606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McAp9VWO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796347358; x=1827883358;
  h=date:from:to:cc:subject:message-id;
  bh=b/4Im8ZNW9yyF4PxzFdMKblwOQvZ/lEW+jtIYUtzPG8=;
  b=McAp9VWOadQXpV2tuhJq4VrsF0WDOuCA5kr5Nf2fCrbhXs/NI3yLD5yr
   E1DzIb+p66OW7q9sEQAQqKytIDXAo6FWuA03XmdqdcNlKFOQKcr3YeC3L
   hHdq8nMFgmMYDpWgTwo9vtg/JKcZVE83dm3L+OhZ9j+JdfTjXlPi0ALrK
   7BocOkUJkwcnhsBfB34ZyQexUcz8olBQDDkB64vf2DmE8akmn/IKeqvOk
   WhixVELE5YNyqJ/bV2mUeswtGB1j7UPfgUAtVtigKrlZDGzZZG+3ctc1f
   8dKqjr3O3ZzDDV9E7FVwl4mLyU9Xi5Spxe1+0GtPrtBRiWmAB3uyuZTlL
   Q==;
X-CSE-ConnectionGUID: pAxWwjXzSVSeKfAv+TuzBw==
X-CSE-MsgGUID: 5lFxAt4eTEeK2b72y0bqlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5333941"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5333941"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:22:36 -0800
X-CSE-ConnectionGUID: 5n9qqhLsRY2UsdbxcljBsA==
X-CSE-MsgGUID: CDY5zeOrQqifY3LYGI3+Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13987512"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 17:22:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZI0P-00000000474-0wFw;
	Fri, 04 Dec 2026 01:22:33 +0000
Date: Fri, 04 Dec 2026 02:21:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6651/15362]
 drivers/acpi/pfr_update.c:599:20: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261204021329.syOveLVN-lkp@intel.com>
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
TO: Chad Aldreda <ca@modelmiser.com>
CC: "Rafael J. Wysocki" <rjw@rjwysocki.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 59a1090d0d17b8f03d8f2a96a97bc05a56e0b94a [6651/15362] ACPI: pfr_update: keep the state until the last file is closed
:::::: branch date: 6 hours ago
:::::: commit date: 2 weeks ago
config: x86_64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204021329.syOveLVN-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204021329.syOveLVN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204021329.syOveLVN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/acpi/pfr_update.c:599:20: sparse: sparse: Initializer entry defined twice
   drivers/acpi/pfr_update.c:599:20: sparse:   also defined here

vim +599 drivers/acpi/pfr_update.c

0db89fa243e5ed Chen Yu           2021-12-22  583  
0db89fa243e5ed Chen Yu           2021-12-22  584  static int acpi_pfru_probe(struct platform_device *pdev)
0db89fa243e5ed Chen Yu           2021-12-22  585  {
0db89fa243e5ed Chen Yu           2021-12-22  586  	struct pfru_device *pfru_dev;
e4865a56d013e8 Rafael J. Wysocki 2026-05-08  587  	acpi_handle handle;
0db89fa243e5ed Chen Yu           2021-12-22  588  	int ret;
0db89fa243e5ed Chen Yu           2021-12-22  589  
e4865a56d013e8 Rafael J. Wysocki 2026-05-08  590  	handle = ACPI_HANDLE(&pdev->dev);
e4865a56d013e8 Rafael J. Wysocki 2026-05-08  591  	if (!handle)
e4865a56d013e8 Rafael J. Wysocki 2026-05-08  592  		return -ENODEV;
e4865a56d013e8 Rafael J. Wysocki 2026-05-08  593  
0db89fa243e5ed Chen Yu           2021-12-22  594  	if (!acpi_has_method(handle, "_DSM")) {
0db89fa243e5ed Chen Yu           2021-12-22  595  		dev_dbg(&pdev->dev, "Missing _DSM\n");
0db89fa243e5ed Chen Yu           2021-12-22  596  		return -ENODEV;
0db89fa243e5ed Chen Yu           2021-12-22  597  	}
0db89fa243e5ed Chen Yu           2021-12-22  598  
59a1090d0d17b8 Chad Aldreda      2026-11-08 @599  	pfru_dev = kzalloc_obj(*pfru_dev);
0db89fa243e5ed Chen Yu           2021-12-22  600  	if (!pfru_dev)
0db89fa243e5ed Chen Yu           2021-12-22  601  		return -ENOMEM;
0db89fa243e5ed Chen Yu           2021-12-22  602  
59a1090d0d17b8 Chad Aldreda      2026-11-08  603  	kref_init(&pfru_dev->kref);
59a1090d0d17b8 Chad Aldreda      2026-11-08  604  	pfru_dev->parent_dev = get_device(&pdev->dev);
59a1090d0d17b8 Chad Aldreda      2026-11-08  605  	ret = devm_add_action_or_reset(&pdev->dev, pfru_put, pfru_dev);
59a1090d0d17b8 Chad Aldreda      2026-11-08  606  	if (ret)
59a1090d0d17b8 Chad Aldreda      2026-11-08  607  		return ret;
59a1090d0d17b8 Chad Aldreda      2026-11-08  608  
0db89fa243e5ed Chen Yu           2021-12-22  609  	ret = ida_alloc(&pfru_ida, GFP_KERNEL);
0db89fa243e5ed Chen Yu           2021-12-22  610  	if (ret < 0)
0db89fa243e5ed Chen Yu           2021-12-22  611  		return ret;
0db89fa243e5ed Chen Yu           2021-12-22  612  
0db89fa243e5ed Chen Yu           2021-12-22  613  	pfru_dev->index = ret;
0db89fa243e5ed Chen Yu           2021-12-22  614  	ret = devm_add_action_or_reset(&pdev->dev, pfru_put_idx, pfru_dev);
0db89fa243e5ed Chen Yu           2021-12-22  615  	if (ret)
0db89fa243e5ed Chen Yu           2021-12-22  616  		return ret;
0db89fa243e5ed Chen Yu           2021-12-22  617  
0db89fa243e5ed Chen Yu           2021-12-22  618  	pfru_dev->rev_id = PFRU_DEFAULT_REV_ID;
0db89fa243e5ed Chen Yu           2021-12-22  619  
0db89fa243e5ed Chen Yu           2021-12-22  620  	pfru_dev->miscdev.minor = MISC_DYNAMIC_MINOR;
0db89fa243e5ed Chen Yu           2021-12-22  621  	pfru_dev->miscdev.name = devm_kasprintf(&pdev->dev, GFP_KERNEL,
0db89fa243e5ed Chen Yu           2021-12-22  622  						"pfru%d", pfru_dev->index);
0db89fa243e5ed Chen Yu           2021-12-22  623  	if (!pfru_dev->miscdev.name)
0db89fa243e5ed Chen Yu           2021-12-22  624  		return -ENOMEM;
0db89fa243e5ed Chen Yu           2021-12-22  625  
0db89fa243e5ed Chen Yu           2021-12-22  626  	pfru_dev->miscdev.nodename = devm_kasprintf(&pdev->dev, GFP_KERNEL,
0db89fa243e5ed Chen Yu           2021-12-22  627  						    "acpi_pfr_update%d", pfru_dev->index);
0db89fa243e5ed Chen Yu           2021-12-22  628  	if (!pfru_dev->miscdev.nodename)
0db89fa243e5ed Chen Yu           2021-12-22  629  		return -ENOMEM;
0db89fa243e5ed Chen Yu           2021-12-22  630  
0db89fa243e5ed Chen Yu           2021-12-22  631  	pfru_dev->miscdev.fops = &acpi_pfru_fops;
0db89fa243e5ed Chen Yu           2021-12-22  632  	pfru_dev->miscdev.parent = &pdev->dev;
0db89fa243e5ed Chen Yu           2021-12-22  633  
0db89fa243e5ed Chen Yu           2021-12-22  634  	ret = misc_register(&pfru_dev->miscdev);
0db89fa243e5ed Chen Yu           2021-12-22  635  	if (ret)
0db89fa243e5ed Chen Yu           2021-12-22  636  		return ret;
0db89fa243e5ed Chen Yu           2021-12-22  637  
0db89fa243e5ed Chen Yu           2021-12-22  638  	platform_set_drvdata(pdev, pfru_dev);
0db89fa243e5ed Chen Yu           2021-12-22  639  
0db89fa243e5ed Chen Yu           2021-12-22  640  	return 0;
0db89fa243e5ed Chen Yu           2021-12-22  641  }
0db89fa243e5ed Chen Yu           2021-12-22  642  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
