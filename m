Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321778;
	b=1dkDa4GR3vFW22ZvYj0PlB5P4EZJBh1fShWrxdQuq2NHu3WBCvFFTyrVXdDtERoVI2vI
	 0rci9SW6m29Vuz6FnMwbEx9NbYfqymJw0nP/U/Iu0J4REaGNWP9PnRjda7eeKhESMo5Q2
	 Ce07MS0ZTW4LCZvO40Thei2JPV2NPhtZMzicgU0DmtOv1CX71FPv5+lMg/QrlqY+KjChL
	 yqgcgTaBZzahw6xleu/Cd5FZGHlD7+RZx1+lGm8ytyuiTjj4AReD7qhMZfk0aoxPKzFUb
	 5EpHBX3oQlnHZL8nSjMmQDbKub55+8Y/Q8qgreQ02siCmmcDE+zt5GuBWwr+AOri7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=seBXpyHNAq13PGxIeUpx7UeYDqwLj5SpKoiF9R6yC34=;
	b=JRROetzLKGOCmMzZBc0dI6GmP7s8qY/gG1XXoUt1pBxlwFrbUOGbBJ9RvY1pW81iuY5B
	 +TAu9/IMh9DyceUNEu9qWXfQBExBTVauh/pGLOiDVMBBvXvMjs2nhwQ01WdyEsnLLck3a
	 wM8shx6oiS9TySbbC4CGiyNaFVy5U0udDIfhhZz/dw18taPmp7Flif9hiCIQMAuyL7IrC
	 zZMUI17UBHb+EVnkugRIQQ6T7DeyZFNFeWRvS3If04h//gJAH/IEjGWFdu9IEmEzfbl42
	 PTwTvrwYBEnMlepd1qIW2CgPYgJZkMSf8Ypq2aw1HX1RkgmVK9jj6cZV/9m0dSNH6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nOO/t+6l";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5ADD606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5ADD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOO/t+6l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796321776; x=1827857776;
  h=date:from:to:cc:subject:message-id;
  bh=seBXpyHNAq13PGxIeUpx7UeYDqwLj5SpKoiF9R6yC34=;
  b=nOO/t+6lmG1PZFuFVVlnOB7rd5MT/oOfvMaNCNNtRhYv1OZDaK97IypP
   TnnkScCeVSfZz+OzsmUyDs647emzKSzcqxYqfb7Ju9f/DEIYb3kvsBx9R
   K7hPjllSbm6m19pUOCo9+XHilvuSZ7rs0YfDxl3d1FZGwdaXcECcjHOm5
   fqs0cuglWiBu4aZ+7UZvQW28d7bvYCO88f55gmmQNmxISYAC8nOspIwR2
   0/ZR/FYlLMVABBsJAcjtstHM3A61LizbjYTlh9KjMBcpe0gInQfn8WlDl
   xgy2ngg4wFAOZ3k1N5Y7psNnXJfZNrnsl/UC10sxYrHrnkY6atKqCBHVb
   w==;
X-CSE-ConnectionGUID: PfkD76QcR4+nXQLdV9gwoA==
X-CSE-MsgGUID: t8j5qaBPQ8OVU8iXp1H30g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5204337"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5204337"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:16:16 -0800
X-CSE-ConnectionGUID: 9qXDdJq/TZmT5JzdXPBlPg==
X-CSE-MsgGUID: OJUh4GolRkSj2yySS2967g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14066568"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 10:16:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBLp-000000003s6-0Y9H;
	Thu, 03 Dec 2026 18:16:13 +0000
Date: Thu, 03 Dec 2026 19:15:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/regulator/fp9931.c:529:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203190459.YDqykVmH-lkp@intel.com>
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
TO: Andreas Kemnade <andreas@kemnade.info>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 12d821bd13d42e6de3ecb1c13918b1f06a3ee213 regulator: Add FP9931/JD9930 driver
date:   1 year ago
:::::: branch date: 17 hours ago
:::::: commit date: 1 year ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203190459.YDqykVmH-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203190459.YDqykVmH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 12d821bd13d4 ("regulator: Add FP9931/JD9930 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203190459.YDqykVmH-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/regulator/fp9931.c:529:9: sparse: sparse: Initializer entry defined twice
   drivers/regulator/fp9931.c:531:12: sparse:   also defined here

vim +529 drivers/regulator/fp9931.c

12d821bd13d42e Andreas Kemnade 2025-11-15  527  
12d821bd13d42e Andreas Kemnade 2025-11-15  528  static const struct of_device_id fp9931_dt_ids[] = {
12d821bd13d42e Andreas Kemnade 2025-11-15 @529  	{
12d821bd13d42e Andreas Kemnade 2025-11-15  530  		.compatible = "fitipower,fp9931",
12d821bd13d42e Andreas Kemnade 2025-11-15  531  	}, {
12d821bd13d42e Andreas Kemnade 2025-11-15  532  		/* sentinel */
12d821bd13d42e Andreas Kemnade 2025-11-15  533  	}
12d821bd13d42e Andreas Kemnade 2025-11-15  534  };
12d821bd13d42e Andreas Kemnade 2025-11-15  535  MODULE_DEVICE_TABLE(of, fp9931_dt_ids);
12d821bd13d42e Andreas Kemnade 2025-11-15  536  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
