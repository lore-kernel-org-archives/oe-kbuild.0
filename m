Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749999;
	b=nYil5UYRTc/O0PhGPbFa4lnCQXaRLDleXbKeeBA3qgH9bVUX5Q24syK+Rjw3b9X7ZNua
	 Nu3xnN9W1tIjvd2Rr1AE4TGXnGASiqfRDHUJsx4l+HyvhekuZgMGPFqOJWXhlrMR6GtBV
	 JCp55XgarkP+UoIirYKqVfNzHAee/TewVGdYLKYu3jxFQjccWbq9s2Jfh8BTThFXbZpfj
	 6Huyi+mbs6yhodmiHYWG01VqWs0C+1Bhxjtff6LO/JJertQ626CDidNIKRbBuYqwHH5cT
	 BNKEFzSREU+LrYxqndw8u6gcBaE4D9nN/YXO0qPS0bZN+Qj5OMSYx30okkpwVNrbTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3qzjXF4LQhQalGjf8eu1FI8f0SaIuZhVuTEcGkO7CAU=;
	b=NOReMq6a8KnBzikpAoFLuAMM01tASE5yQ42wGUailWYURfMoYHHjMi1gvabolbXKtaO7
	 /cbXmfD9WIJcrY3838XGM91tfR08JxYT+nBgLIqEIZ5rhd8oGG07jhlzjIk8bBsPX4Pkh
	 fNtjOhV+v4+qj8duRAxniIV8nrqhTrPvU4aEB5DMqxCnVpvZWEubdRc0/W0Q0TPxVS4v/
	 gE5o84xaDVjHLn1XW/WD8DLDmEReTYbA5pdilC4HhV7FWzD6H/fTS2SrJvHYKnDcxlHc1
	 1JeMghtCDushy4Fykxk7Cn8ICtRMIwxVWJQhzUG8aFJg42cARud87ZZaN4Nio3G7FXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4RcaTC8;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC004606A325
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 06:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC004606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4RcaTC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797749999; x=1829285999;
  h=date:from:to:cc:subject:message-id;
  bh=3qzjXF4LQhQalGjf8eu1FI8f0SaIuZhVuTEcGkO7CAU=;
  b=V4RcaTC8GtTxolM37KOjzYpxk5KqK78OayjdxFogCP12fxAKNSro/R4Y
   l9aWboWCYUPlpF8kUCN1kRmE20vho8t2OsCMrCwLEJU2sxLs5g6gDpabH
   esjhS6hzr2S0tcEwpo+Icqj/BVL2Z3gc9LbAIONAztxpyrG3e5+WMTiXO
   hzlaBQ1j6uF+WfMwQ+AzmpZXkAStRmTnKj13YINmeJwGCnFZPY/6sQNCl
   Ha2k5IdG3PCI4Um/l6dvKU421ZixnZHAD1JvCuBrrf9MD0xMXMk9HuBki
   /yHFihCSMXIiPxfk7rH4HyLjiIZK8FvxKj6QY9BCNuaVarfpyAUZnvcLh
   g==;
X-CSE-ConnectionGUID: doiJ0GQdSuigNQ3TULeOSA==
X-CSE-MsgGUID: hODDirffSHm682mSAtyvww==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6749974"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6749974"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 22:59:59 -0800
X-CSE-ConnectionGUID: 042w/+M2QIK47uryTOpayg==
X-CSE-MsgGUID: NagIss3GSSaDFt3+imu4SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18311264"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 19 Dec 2026 22:59:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfAtf-000000005Gt-12L8;
	Sun, 20 Dec 2026 06:59:55 +0000
Date: Sun, 20 Dec 2026 07:59:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/irqchip/irq-bcm7038-l1.c:411:7-10: ERROR: iterator
 variable bound on line 408 cannot be NULL
Message-ID: <20261220075114.IDNrnlWd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Johan Hovold <johan@kernel.org>
CC: Thomas Gleixner <tglx@linutronix.de>
CC: Florian Fainelli <florian.fainelli@broadcom.com>

Hi Johan,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: 1230fbb225abf3f04c64697c6b0f8dfb473b3790 irqchip: Enable compile testing of Broadcom drivers
date:   1 year, 2 months ago
:::::: branch date: 5 hours ago
:::::: commit date: 1 year, 2 months ago
config: openrisc-randconfig-r2106-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220075114.IDNrnlWd-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1230fbb225ab ("irqchip: Enable compile testing of Broadcom drivers")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261220075114.IDNrnlWd-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/irqchip/irq-bcm7038-l1.c:411:7-10: ERROR: iterator variable bound on line 408 cannot be NULL

vim +411 drivers/irqchip/irq-bcm7038-l1.c

5f7f0317ed28b86 Kevin Cernekee    2014-12-25  396  
1e3e330c07076a0 Johan Hovold      2025-10-13  397  static int bcm7038_l1_probe(struct platform_device *pdev, struct device_node *parent)
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  398  {
1e3e330c07076a0 Johan Hovold      2025-10-13  399  	struct device_node *dn = pdev->dev.of_node;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  400  	struct bcm7038_l1_chip *intc;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  401  	int idx, ret;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  402  
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  403  	intc = kzalloc(sizeof(*intc), GFP_KERNEL);
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  404  	if (!intc)
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  405  		return -ENOMEM;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  406  
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  407  	raw_spin_lock_init(&intc->lock);
5f7f0317ed28b86 Kevin Cernekee    2014-12-25 @408  	for_each_possible_cpu(idx) {
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  409  		ret = bcm7038_l1_init_one(dn, idx, intc);
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  410  		if (ret < 0) {
5f7f0317ed28b86 Kevin Cernekee    2014-12-25 @411  			if (idx)
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  412  				break;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  413  			pr_err("failed to remap intc L1 registers\n");
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  414  			goto out_free;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  415  		}
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  416  	}
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  417  
affdc0d1bdfa544 Jiri Slaby (SUSE  2025-03-19  418) 	intc->domain = irq_domain_create_linear(of_fwnode_handle(dn), IRQS_PER_WORD * intc->n_words,
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  419  					     &bcm7038_l1_domain_ops,
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  420  					     intc);
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  421  	if (!intc->domain) {
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  422  		ret = -ENOMEM;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  423  		goto out_unmap;
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  424  	}
5f7f0317ed28b86 Kevin Cernekee    2014-12-25  425  

:::::: The code at line 411 was first introduced by commit
:::::: 5f7f0317ed28b86bdae9baf65bb72d405b6f79ee IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers

:::::: TO: Kevin Cernekee <cernekee@gmail.com>
:::::: CC: Ralf Baechle <ralf@linux-mips.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
