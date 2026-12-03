Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317333;
	b=oOb9nLvoBH6Cn2XYYTLCufzo6t36PLWD5xr86V/LBnTnYgqP9Kq3ReG7YOFRg24DiyY9
	 EWfl9owDwEbJGQdwsbBU4NSCXZvZ7b3c4TQcPc/Zz6aJUbQP4eRP18p3hEPJIsgDWzs9A
	 PWVxHbw8+pjPzha3KAFnyrC+7SGveVVzyOwXpUxTFAgA3BbOeG8QK5vuZyuGgTUgltfDW
	 I6DKkxRBLPKn4MRRQwydHAOg+iw1KlKzcUZ0+04MfSCm9hshXZTbowhSWSYfbWDfetQCF
	 xtwZe+YDHPCQXdw/YSYia32A4rLYQw25xHZ+1PkM2rDiJmOnPqUL8lhMmrrrRjGNYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317333;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=um3quQFiqBo/dXmNyqhGnNphjewEVu+yDaAEMbmWysc=;
	b=Hrpi0gwFQz3ezZODGHm2T2I5Xwl/iYdeZSJCFFUYFSbhg46CTDuKoYJZyDv3iYR3gk65
	 kdy7UsZzqWYEWpSBwcG2FHzY1n4UyTKoZGPUELeDe1vPa7/nizLlg9JiIdTKYj72TU1zZ
	 sqI5go0tEtBv+CrSVroEsAo5DWwsUKON2y+Eq9qEnK8ukgHFnrvzxND5joeYRxLGp5Uza
	 xoq/gsWqoqC1B/YD7zY2Wtf8VDMmaC14c6OjsrSEnqj1kImazA+Wgz5/2KLfgWYz8ODkc
	 LWKeQn7kp1XBljjBikgzSxHnj0EAfdOgT7d46KTyXiYtzRuh7Hx5AHrjIPwfUERkn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KvIKxh0v;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A27606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KvIKxh0v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317333; x=1827853333;
  h=date:from:to:cc:subject:message-id;
  bh=um3quQFiqBo/dXmNyqhGnNphjewEVu+yDaAEMbmWysc=;
  b=KvIKxh0vedv+ykLxVipoP8dKwj+se1S/gdiKGxlwCV5jHYmBS9dOi004
   04hN8mrgWMiCW4LeDxadLpSeCH6r9PavT63wCvJX75oNxmS7HmTh2tOMf
   wt44S3Czw/cFGu3/L2m9xBS36Z1BZ8KXyUXAh9wlO41KGmRVaY9J1Pyuo
   BsxzU2K4oiWlu/uW+RzIbgERa2TI70Fr3cHM9OTb/loqedIrwbKL7DCRH
   xSwTD08TY7dNMVnVpZ7UxxIiw7jWsI4oPIjcMyEV+3qOHZXhHZi05ulGc
   Ukd3dCaSXZX7yGaZFnkHk4/GRkk4yePZqTj/0jhjvXUnPgBcYAa46GR40
   Q==;
X-CSE-ConnectionGUID: EHGwqoeiRgShkQZniBviCg==
X-CSE-MsgGUID: 7o+vrrjeRxKrzQziZjobZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5293207"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5293207"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:02:13 -0800
X-CSE-ConnectionGUID: +J4gueY3Rz6p4rhF1ci6eQ==
X-CSE-MsgGUID: 91+horI0RhWN7QUn1uYk8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14053971"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 09:02:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAC9-000000003q8-1bKQ;
	Thu, 03 Dec 2026 17:02:09 +0000
Date: Thu, 03 Dec 2026 18:01:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 1088/14229]
 drivers/iio/pressure/dps310.c:1139:27: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203175626.6UtZq8YL-lkp@intel.com>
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
TO: Rupesh Majhi <zoone.rupert@gmail.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: cb7e7d7e3cb3fb43665522b4e7721b398969916b [1088/14229] iio: pressure: dps310: read buffered samples from the hardware FIFO
:::::: branch date: 26 hours ago
:::::: commit date: 5 weeks ago
config: csky-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203175626.6UtZq8YL-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203175626.6UtZq8YL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203175626.6UtZq8YL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/pressure/dps310.c:1139:27: sparse: sparse: Initializer entry defined twice
   drivers/iio/pressure/dps310.c:1139:27: sparse:   also defined here

vim +1139 drivers/iio/pressure/dps310.c

cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1121  
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1122  /*
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1123   * First temperature is one temperature period away at most, which bounds the
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1124   * pressure before it. Rates cannot change while the buffer runs.
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1125   */
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1126  static int dps310_fifo_hold_alloc(struct dps310_data *data, int prs_rate,
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1127  				  int tmp_rate)
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1128  	__must_hold(&data->lock)
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1129  {
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1130  	data->fifo_temp_valid = false;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1131  	data->fifo_held = 0;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1132  	data->fifo_hold = NULL;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1133  	data->fifo_hold_max = 0;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1134  
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1135  	if (!test_bit(DPS310_SCAN_PRESSURE, data->iio->active_scan_mask))
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1136  		return 0;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1137  
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1138  	data->fifo_hold_max = prs_rate / tmp_rate + 2;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03 @1139  	data->fifo_hold = kcalloc(data->fifo_hold_max, sizeof(*data->fifo_hold),
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1140  				  GFP_KERNEL);
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1141  	if (!data->fifo_hold)
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1142  		return -ENOMEM;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1143  
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1144  	return 0;
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1145  }
cb7e7d7e3cb3fb Rupesh Majhi 2026-10-03  1146  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
