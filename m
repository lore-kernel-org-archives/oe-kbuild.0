Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248875;
	b=1yjWr+pa7LZlaaEnr1nFTVyTKTf6181T2d5b/M3miVjbvomNCkdD8iF/EHQf6YpxzfTs
	 ht2R7gDm6aGnv9pv4LeIMW394KQ4/jSbjlfTzJ0pQlYKZojT20X8LcAxRyrthB0es0p8V
	 vla3INoS0pS4eQJpPTXrSzdxw9OijJHEmF11kQ42wRUUwR3XRxgtpc5oNeDNsDZyMJ8q8
	 B+61GBIesa2N5sQHWJbnP/Ch8zfL3KT6phmoVWqPrAk2McD3Fr/w8Ozx+epjgF2J2J8Hq
	 vusfjFnjCpFxCH0AQNePiJKy8Ih4l0xb61xS+XNonyigJVUc62Zs7Qv/ta4dg8/5LLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248875;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4inErCwm0HLZaM6331dojTFleIuZkmpaTeQ/Sf0fiw4=;
	b=Xm9cwVIT8xue1daqctPhvVRaVE7oyEa2/mL9K2AG9hNHLp2+eBFC7K1ROCZyc9b/IMEd
	 bDe1IX2/vah5pHjv6o5X8ImP2uPELlYqaZxx3GSIZOtQYHtUUG/JhgmBtws/EX1Aa5JBm
	 6ezkhb1JhSmQbk+dy21nyNFC/wm+dtxq5PjtkyHNbugJJOLnTb9Zh3LqxteL0v+QKsNTT
	 /pS1xO/AY3OEjyaii1W46cmw3+nOwjydpsrj2YR3wfMcnQfR3fNfFsNZEXrxRsyNDanXt
	 +3n8Ki7Rk0tpsXx2KOYUqr6iB0fZMNmqx+s4xUrebqZzeUlkCyrbReHHWWrZ+67UcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="eAna/sLi";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D6E606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 22:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D6E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eAna/sLi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248875; x=1827784875;
  h=date:from:to:cc:subject:message-id;
  bh=4inErCwm0HLZaM6331dojTFleIuZkmpaTeQ/Sf0fiw4=;
  b=eAna/sLiizRcWxyzja8q8T3Gs6ZpNFPbuGk8VC72J6LAIyPT7lIWfMWY
   hzPlHWBt3TQQqQkC49FoxY6CBA6Z0skuTDgPieINxwvtEgFz2PstvfSzp
   iKa8WBEjJobYBWGQFJQ4QGA0klQhBYTWv1d+5necZ5QxIxuzGfOccmIpe
   V4KQLU53cmfHf9ZTKO6sPqMg+OP+1BjqOPLdDTu2KHq6gW0s5uOSpDckp
   E13LITDrnLVjGRRyiuM6GbXw6qZzPvZ/xK2PLq61g+5eZS9WkTzScEprn
   m+HMILKqEqDMot2I3ZLd0DLinAzodjDszEDiGGU+h1MvcqEr7lFf3gAt3
   Q==;
X-CSE-ConnectionGUID: +t7p8nDfQ329wBPRrqnNBQ==
X-CSE-MsgGUID: ERNI71ijQHOd9FtpML84+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5036511"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5036511"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:00:30 -0800
X-CSE-ConnectionGUID: BkU/4/9ORBS8s8J0j5Rq8A==
X-CSE-MsgGUID: isdalNQGRtaDvx6273XQmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5112862"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Dec 2026 14:00:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYsNF-000000003F4-2bBL;
	Wed, 02 Dec 2026 22:00:25 +0000
Date: Wed, 02 Dec 2026 22:59:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/honor-fmi.c:26:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202225816.HPxMU3bP-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hwmon/honor-fmi.c:26:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Nikita Dubrovskih <testname142@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   0df89587a56e0f0392a9d5380334fb87ec4f2690
commit: 9d5443e2cdaaff3df7c4c383b8656bc7fc9f4144 hwmon: Add fan monitoring support for HONOR FMI-XX
date:   6 weeks ago
:::::: branch date: 4 hours ago
:::::: commit date: 6 weeks ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202225816.HPxMU3bP-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202225816.HPxMU3bP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9d5443e2cdaa ("hwmon: Add fan monitoring support for HONOR FMI-XX")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202225816.HPxMU3bP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/honor-fmi.c:26:9: sparse: warning: Initializer entry defined twice
   drivers/hwmon/honor-fmi.c:32:9: sparse:   also defined here

vim +26 drivers/hwmon/honor-fmi.c

9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  24  
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  25  static const struct dmi_system_id honor_fmi_dmi_table[] = {
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16 @26  	{
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  27  		.matches = {
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  28  			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  29  			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  30  		},
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  31  	},
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  32  	{}
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  33  };
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  34  MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
9d5443e2cdaaff Nikita Dubrovskih 2026-08-16  35  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
