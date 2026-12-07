Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657568;
	b=VQnFjHjkPG9GEfe3AxkH6yFpHBvfI7kpu941OC3EqMS2lR/O3/WZZx3Cdm17EVL2vIst
	 tQtdpnBa86n6BC0OAS1+FamlhQBU7/6HcdRR7qAJZe4se/RIEp+/LAE7JX1+OzLmuaHG+
	 ir1zBkvSCBQytBeSOd86QVwfY6Y4AYVDfov8JjtGkJ7tYJBbCdXYwIsef5cHelAsUSvxQ
	 M3ETIuZUioAqTytHJL98LhHzMwTHa/IT7Y0rjtgjtUI+K13JUypiaC1laYJwFb0Qr9Z2L
	 Kav2nT3nj3sbvhZIKpPFkOMPmL9fZUBazHIcZt2kGoqafYTIXW6cpx3ydNABVAwpt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=t99zdKSYKxPanl5M+RLkYZfvfhKQ4YRld2RIP6Bq8+E=;
	b=HvSmk2DyAokXn/zL/Xx6AiRbbsw+95DCcb+985zLfg6JLzTL0b7lf4sCv2G7NdQWoBbQ
	 iH0JHaBJ6cnD7dEynwSaIwuAsT69fr7E3uriEzw5mSJ6OqxFVInehwBxbsYB72cgcOxVo
	 cXBaW6hPQSmDV37/crYLrWEFUScmMBWLdxrXnGalG/1umWwj5xl9o4/st1Bcr8s0Xjctg
	 pmUnTf9FS83W0YROnFvewY9gQ9Vucp3K69tPzshtMDkPfSzQym2LAGyS/lnuv0u9XSuRl
	 N03/PfvR/P3queIme3ujjBRvSN0ju0zXumcS41Fn9G+YQ1qhm4je8kKzX+VkTvRq3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHJ2NY+X;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DBA606A686
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DBA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHJ2NY+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796657567; x=1828193567;
  h=date:from:to:cc:subject:message-id;
  bh=t99zdKSYKxPanl5M+RLkYZfvfhKQ4YRld2RIP6Bq8+E=;
  b=aHJ2NY+XbJjf2j7ladcbpzkhSv8/a8gztfPTlKTTQnnVtgz4J2m+YE52
   e6JQJh2l1dMlk/YvHZanTCKRzEbh+OedwIP7P58hBecU/n2VRMKqckmkY
   wcfebTkB3BYS+SNt4E7vuxRw47x3YdTQ6d3W814kWM/Y8xT4Up7ESto7o
   dhd+c89Fw0/+dRbUNSix7cHT4EEwEqG2DQrQsD4f4ApPmftL6+Bv6lBXh
   XcIzgllA9VD47IBij4KfG6fgBZnbN/GwmXH7ZBCVj4XrAeuzVIXKBIMzy
   z36Gusc8ZnxyUeCY/24qciw7zefd/Uhm0WMgZHcFCCj4wT/sJtGjE6F2Q
   w==;
X-CSE-ConnectionGUID: IiUBOn7hTjyxdkvkrytmJg==
X-CSE-MsgGUID: u3FUk6G6RDW4DyvxWYzcjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5550413"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5550413"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:32:46 -0800
X-CSE-ConnectionGUID: 190+43RkQxyyPm8vZafH0Q==
X-CSE-MsgGUID: 0l7A8eP4Q/OSwX85luZBbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14865089"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 07 Dec 2026 07:32:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaahm-000000005Ya-2k7L;
	Mon, 07 Dec 2026 15:32:42 +0000
Date: Mon, 07 Dec 2026 16:32:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [sre-power-supply:for-next 72/92]
 drivers/power/supply/power_supply_hwmon.c:282 power_supply_hwmon_write()
 warn: impossible condition '(val < (-((~0 >> 1)) - 1)) => (s32min-s32max <
 s32min)'
Message-ID: <20261207162754.1KvHMVuq-lkp@intel.com>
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
TO: Weidong Wang <weidongw@illinois.edu>
CC: Sebastian Reichel <sebastian.reichel@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git for-next
head:   7778cfebeb93187a47251df6ad3fbbb5709e6786
commit: 96e000d752ce8deb85e99a93d56bc6307cde66c6 [72/92] power: supply: hwmon: reject writes that do not fit in an int
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: openrisc-randconfig-2200-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207162754.1KvHMVuq-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261207162754.1KvHMVuq-lkp@intel.com/

smatch warnings:
drivers/power/supply/power_supply_hwmon.c:282 power_supply_hwmon_write() warn: impossible condition '(val < (-((~0 >> 1)) - 1)) => (s32min-s32max < s32min)'
drivers/power/supply/power_supply_hwmon.c:282 power_supply_hwmon_write() warn: impossible condition '(val > ((~0 >> 1))) => (s32min-s32max > s32max)'

vim +282 drivers/power/supply/power_supply_hwmon.c

e67d4dfc9ff19d Andrey Smirnov 2019-06-12  268  
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  269  static int
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  270  power_supply_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  271  			 u32 attr, int channel, long val)
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  272  {
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  273  	struct power_supply_hwmon *psyhw = dev_get_drvdata(dev);
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  274  	struct power_supply *psy = psyhw->psy;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  275  	union power_supply_propval pspval;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  276  	int prop;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  277  
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  278  	prop = power_supply_hwmon_to_property(type, attr, channel);
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  279  	if (prop < 0)
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  280  		return prop;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  281  
96e000d752ce8d Weidong Wang   2026-11-28 @282  	if (val < INT_MIN || val > INT_MAX)
96e000d752ce8d Weidong Wang   2026-11-28  283  		return -EOVERFLOW;
96e000d752ce8d Weidong Wang   2026-11-28  284  
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  285  	pspval.intval = val;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  286  
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  287  	switch (type) {
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  288  	/*
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  289  	 * Both voltage and current is reported in units of
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  290  	 * microvolts/microamps, so we need to adjust it to
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  291  	 * milliamps(volts)
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  292  	 */
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  293  	case hwmon_curr:
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  294  	case hwmon_in:
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  295  		if (check_mul_overflow(pspval.intval, 1000,
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  296  				       &pspval.intval))
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  297  			return -EOVERFLOW;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  298  		break;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  299  	/*
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  300  	 * Temp needs to be converted from 1/10 C to milli-C
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  301  	 */
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  302  	case hwmon_temp:
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  303  		pspval.intval = DIV_ROUND_CLOSEST(pspval.intval, 100);
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  304  		break;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  305  	default:
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  306  		return -EINVAL;
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  307  	}
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  308  
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  309  	return power_supply_set_property(psy, prop, &pspval);
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  310  }
e67d4dfc9ff19d Andrey Smirnov 2019-06-12  311  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
