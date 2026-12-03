Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331986;
	b=V+2EUnbcHnJ67nnWJtHCkM0zRYoToWelGZSq5T5OCoLeK/KWPF+MtjOJ87rRveh5Epn2
	 1A6xCVXtSyAOe+3eP4UNTMpymPDFirlVVK89uAEqi3Aj9BcuQGiyyOUbmZRfcNQoqna9a
	 R9dYELa7ZzYMAiKZry6vbj4WzlNGJzPR3Dgc3i4Yn7jEfLOErz7TE2fIjUKCFXmwjEciu
	 gLxUrkZANyFvuoojFRyLU9I9Paa7Sp6rja4NaejXkw9zz1Nu/yrdZR5QBPEbyTqFtpwgY
	 NkZ+NgRHTSaMEfrLm5kXBIhVEXN2jS4HyIH9tuTuWzlLfPVGsLS4UD6LzKogFI/Vl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jFMr5OFpH8GJbnfYGY2QIROW9+Hm8jkh8NK81eJJsyU=;
	b=ZrQSoUwzlmosizpaYVNuHRXH1xEAiXefsGD7N4sn/SquU7ldQwk6C4w3NZ6/SE9kPgFj
	 +qp4NFZgUaJlHPLDn7SiEfJQVUhyHg+lsG9BpJQW+lEaWGK9wTNtCu8D5NEvpaKHxVKJM
	 lEHhkgKzkvI73SIoypCj1jEOKBmZ0G7QiI6mt41+TTz1RnXYDsm3IhzhGwsNhqrJNicNX
	 Hi7yfhsIJKBTdx+jo/f8Xe+1jZjoeh98cQSogX4RiOByG4A4qw8gogOXTjDzoWRM75wFr
	 X253+hLxZb9ujGBWUf49FzjBmMeYvMv1d07W9brJAMEipKR8b/vrW54zmiq134wkYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mWtcFkvy;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C06606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mWtcFkvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331986; x=1827867986;
  h=date:from:to:cc:subject:message-id;
  bh=jFMr5OFpH8GJbnfYGY2QIROW9+Hm8jkh8NK81eJJsyU=;
  b=mWtcFkvyb/hD2K9jxUCOEcriXeYJ50ug+leLQNgOSwE2I0A0uRmMW0l2
   PbnWVLxgBQQSDdoMnQqD+Mx1YBSBvMPRaZuofUrZHfHuKHyF48dv+7uJ5
   Age3YTy+no1nsvr5Qyr7oMIhsZR7ywmqwL/2LClaF5OREh2N8wPzNHWKI
   ACE4sSpBItc5VMLoNWal6jSdYwyvsjNtqTXSZHYdTuVMOEHksEYxpuxSz
   So7mt9t1siyShl1dNZUU3vcuYGTHRGUzW+ZDQTk+NUpYpF1ULwEQVEjhH
   5BOFuli++Rgw3eVG79gQrg0GevwqXmn/y5rZS8vy4lqkiOPEqKKcYpYna
   Q==;
X-CSE-ConnectionGUID: aIFzC6UZQCeums2J2OPhKQ==
X-CSE-MsgGUID: w1NE2DpkQSyQJ2WU3ajQgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5313621"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5313621"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:06:26 -0800
X-CSE-ConnectionGUID: JRcamWblTQasujCDSvDw8A==
X-CSE-MsgGUID: doboUZNPRYWfR07nDhBYJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14149127"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 13:06:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZE0U-000000003xm-301b;
	Thu, 03 Dec 2026 21:06:22 +0000
Date: Thu, 03 Dec 2026 22:05:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/rtc/rtc-macsmc.c:124:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203220105.P8q19zrv-lkp@intel.com>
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
TO: Hector Martin <marcan@marcan.st>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>
CC: Neal Gompa <neal@gompa.dev>
CC: Sven Peter <sven@kernel.org>
CC: James Calligeros <jcalligeros99@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 49a51df427dbb5bab9b3341a3a59c248bab79d50 rtc: Add new rtc-macsmc driver for Apple Silicon Macs
date:   12 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 12 months ago
config: arm64-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203220105.P8q19zrv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203220105.P8q19zrv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 49a51df427db ("rtc: Add new rtc-macsmc driver for Apple Silicon Macs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203220105.P8q19zrv-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/rtc/rtc-macsmc.c:124:9: sparse: sparse: Initializer entry defined twice
   drivers/rtc/rtc-macsmc.c:125:9: sparse:   also defined here

vim +124 drivers/rtc/rtc-macsmc.c

49a51df427dbb5 Hector Martin 2025-11-12  122  
49a51df427dbb5 Hector Martin 2025-11-12  123  static const struct of_device_id macsmc_rtc_of_table[] = {
49a51df427dbb5 Hector Martin 2025-11-12 @124  	{ .compatible = "apple,smc-rtc", },
49a51df427dbb5 Hector Martin 2025-11-12  125  	{}
49a51df427dbb5 Hector Martin 2025-11-12  126  };
49a51df427dbb5 Hector Martin 2025-11-12  127  MODULE_DEVICE_TABLE(of, macsmc_rtc_of_table);
49a51df427dbb5 Hector Martin 2025-11-12  128  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
