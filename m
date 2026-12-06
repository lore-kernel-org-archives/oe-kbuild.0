Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556597;
	b=t046m1YcBjc4phsPwH1m4PF+OpvMHvZ3eocNGwUJE4bcGgxmC/6RYePbpwTzBRv9FJuE
	 AC2vIMzN1vYddOJGNmhlPT+2EfRB2ytG1FG/ikbiynZNcxSXy1HNn9gs8ki0gy/THTdPj
	 wRGsFDJ2QUnV3eJjYCMRQVCuI/MWCguBBgDDgzjaom6fNuztiBqp8itth4p6ig4lrmtDs
	 ZQfZXKrqPEO3RzrX/GpVvvLlLDg8ouSNAz+NmMHG0rTBQwYL+fRjB7yr/d56d5fH6/QKH
	 LVj289W/ed35MBSfdx6SbNRxYnOO53+M7Q77PkrtlIoleH9Q2d1TGcyTbzn0+bgFJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zGuY5F98gbE4Oi1ycpWW8LIVqCJJ+P8gF+6ZX+NUsHY=;
	b=45exfXZeCm3seEln9U4mqI5bcvL8CLQQLia/staZimqsuoJWgu2ABddKDoub3zNlyg3u
	 jds69Qq1h4obVgy9LXVFbfFP14jy7UpLe+AVXx5zs2XaVzjCV2vqsTIF9KHWhBESu96KJ
	 +A5sp88NvD/13aX45Nn8LpzV33fBQLXDQQh7U5MBMYHWKbM0TQLuRndhxsAGziWVKiiEB
	 KgrWzAQXUUPzJNMgPJsqITiF33cGB0VvX2CU1xRi0NQhpCdf9RYEdMCf6rsrX9JtTUuFD
	 lqyHdWotNZuQdhsfdb0TDDlUYcB3SWQPa9EFADuSsKADF4B5nxkoIb/26RS2+6XirDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjCZGkbz;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2554F606A322
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2554F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjCZGkbz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556597; x=1828092597;
  h=date:from:to:cc:subject:message-id;
  bh=zGuY5F98gbE4Oi1ycpWW8LIVqCJJ+P8gF+6ZX+NUsHY=;
  b=VjCZGkbz+SIEUpi1kDZfBmFDi9zODLjd7RoUZ2freaEl6AMUYdahvmc0
   vkuwYuLttCbzQUAWkRAkdqyWaOgRrdd1HH0Hmx+N00D1IEQe2vOsJzTAf
   6W/TGYL9ZSsYrIe5cjVYlUx7S81pTJCj1t4Tr699MshTkvPQ8PzHGj8rg
   ucz1FcI54CX1lQqLbi0aWs1oAMi1uiC624h+6nvqD60/BvYWbGqcv6y+o
   lMKvwyXeaSHAmFcEdedvpkqVjQ1F78RQUZheYCMaMfOX296pKzqBYPg46
   P0p7LzS74zsOr+R+IN60slvHAoKvu6xSNwUCJ2q39fs4Tb9ElNMomS5pF
   Q==;
X-CSE-ConnectionGUID: ZeFRCy7pQnKTMAF/fKRf3Q==
X-CSE-MsgGUID: thxdJqjHTm2neX845aOlqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455573"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455573"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: IdTdVT1AROmM0bQTx/0KwQ==
X-CSE-MsgGUID: YMpOzwyuQjioIFKiZiy5ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693611"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004yA-3jls;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:29:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android17-6.18 0/1]
 drivers/misc/eeprom/m24lr.c:343:24: sparse: sparse: cast to restricted __le16
Message-ID: <20261205173552.sspduPDM-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   04b584496c298e636f429dbcda94f4d338a61e2c
commit: cd5c5e0231c538a5d2d4a73f3b3ffc77ff08449c [0/1] eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips
:::::: branch date: 15 hours ago
:::::: commit date: 1 year, 4 months ago
config: x86_64-randconfig-2301-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205173552.sspduPDM-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205173552.sspduPDM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cd5c5e0231c5 ("eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205173552.sspduPDM-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/misc/eeprom/m24lr.c:343:24: sparse: sparse: cast to restricted __le16
>> drivers/misc/eeprom/m24lr.c:343:24: sparse: sparse: cast from restricted __le64
   drivers/misc/eeprom/m24lr.c:346:24: sparse: sparse: cast to restricted __le32
   drivers/misc/eeprom/m24lr.c:346:24: sparse: sparse: cast from restricted __le64
   drivers/misc/eeprom/m24lr.c:117:9: sparse: sparse: Initializer entry defined twice
   drivers/misc/eeprom/m24lr.c:118:9: sparse:   also defined here

vim +343 drivers/misc/eeprom/m24lr.c

cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  323  
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  324  static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  325  				 unsigned int reg_addr,
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  326  				 unsigned int reg_size)
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  327  {
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  328  	ssize_t ret;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  329  	__le64 input = 0;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  330  
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  331  	ret = m24lr_read(m24lr, (u8 *)&input, reg_size, reg_addr, false);
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  332  	if (IS_ERR_VALUE(ret))
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  333  		return ret;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  334  
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  335  	if (ret != reg_size)
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  336  		return -EINVAL;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  337  
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  338  	switch (reg_size) {
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  339  	case 1:
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  340  		*val = *(u8 *)&input;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  341  		break;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  342  	case 2:
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17 @343  		*val = le16_to_cpu((__le16)input);
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  344  		break;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  345  	case 4:
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  346  		*val = le32_to_cpu((__le32)input);
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  347  		break;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  348  	case 8:
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  349  		*val = le64_to_cpu((__le64)input);
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  350  		break;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  351  	default:
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  352  		return -EINVAL;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  353  	};
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  354  
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  355  	return 0;
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  356  }
cd5c5e0231c538 Abd-Alrhman Masalkhi 2025-07-17  357  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
