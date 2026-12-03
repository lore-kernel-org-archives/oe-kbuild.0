Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335768;
	b=Urmgee/uQWRobdWF6GY6YGzwyouMSIrFhE0AseVpQUc/lbPywfdSAYY67bjvaTPPqr8V
	 25ytBSDXBgDwVNi1nEp8PV5Py/sis5GbVMydQXjyaLRq6XRKZ/Wj9MHT/HCTeE/OG6gtO
	 hRc6sBSwLqjsZ8m6hgka7sJk51PKv63E5smMgcLRseqc8hM8byZEINWDoUDgaHl1UkJ7J
	 inbuPCDJYrs/ElY7+7T9G8uJNpTsL9T0Eyk6pyLEQ5ijelCrJOshfIOipvXn5RM5SBkQd
	 oz5mpwvcE8vrLFZuP9KerkkIKO1tIjwrdkQj/U8PsUOK1jFlrpMKIwCzYkL5l4wfbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bZUZLJHjxEMrqN9+NhhVGs0UM9d1PoYP2MqoKD6Z64o=;
	b=NbOXRWiUnUQzvf96R31H7IagbBK+Lag2xOklu/lBL7t89n9LDB/1oIiXninvXyADOMbD
	 PQtw8crl5yDcIBe70LwuDIJAB17ezw80BFL8UJ6IuL9+6BOSboh85BqEod6dPu2WHrvZd
	 mWDH/RakvEyGZm7JjmkjRR3Gp41jmuXbxvlBp0aJhmowrhBluF23grdNL3zTBbvKHJM7S
	 BtECy3MPSHGNEjQoYKmWx+Wds2kROP3oCEb1lMU2kZYqeILKOSHrEcX8p3JMNKvhQePpD
	 VF8QjXMnGC1R9KDlgc7bQRsonGIpaU7quBynr4vuljBHH4gFN6ls0OEliv+jqHcqiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IoQyQ2rf;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A2F606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IoQyQ2rf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796335768; x=1827871768;
  h=date:from:to:cc:subject:message-id;
  bh=bZUZLJHjxEMrqN9+NhhVGs0UM9d1PoYP2MqoKD6Z64o=;
  b=IoQyQ2rfRBKMVJyVg/2ggzwj5PuM202Dqn17x6DEgWo3EEiFTx/my8uq
   6qbvQDAWWLz8G/DKxV5tlaKBgAANZ9jjM8Sybx+KTjHeYm0smzTfO7Re/
   colOFEkV+DcKe7T04bXuiPhUv6ErQPBp37rS4pbayaBsaunGytOGotOS8
   VPBaSEfxKJD4rcHwgd10IExUTktJuJ2kngElDBHWiGExFvLsWMPEGOIOe
   AqcrRiTh7Msh84dL+bvaTCX5Oh4olqpkLI8DNgP9pLBx0t1yn0LEAJqan
   PGzzFicNKQq8PNzG8AMztPrldZUb2wIOsfyArW07B5LIZ6+6V5NWDIxhl
   A==;
X-CSE-ConnectionGUID: wooTqdeDS56nsPut/k+Gtg==
X-CSE-MsgGUID: vEKRqtbLQPSSBq++wMexzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5212975"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5212975"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:09:27 -0800
X-CSE-ConnectionGUID: 8USRwy3EQMyLplk1YUMrmQ==
X-CSE-MsgGUID: 2Lesr/y9SHKEqdtGSe/QXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14491913"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 14:09:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEzT-000000003yq-2yLf;
	Thu, 03 Dec 2026 22:09:23 +0000
Date: Thu, 03 Dec 2026 23:08:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/dvb-frontends/lnbp21.c:116:33: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203225748.42J3btGg-lkp@intel.com>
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
TO: Steffen Eiden <seiden@linux.ibm.com>
CC: Christian Borntraeger <borntraeger@linux.ibm.com>
CC: Ilya Leoshkevich <iii@linux.ibm.com>

Hi Steffen,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: b290b5bff8505b0eafa04684b10c50cccfc64013 s390/Kconfig: remove PCI dependency from HAS_IOMEM
date:   7 weeks ago
:::::: branch date: 5 hours ago
:::::: commit date: 7 weeks ago
config: s390-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203225748.42J3btGg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203225748.42J3btGg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b290b5bff850 ("s390/Kconfig: remove PCI dependency from HAS_IOMEM")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203225748.42J3btGg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/dvb-frontends/lnbp21.c:116:33: sparse: sparse: Initializer entry defined twice
   drivers/media/dvb-frontends/lnbp21.c:116:33: sparse:   also defined here
--
>> drivers/media/dvb-frontends/cxd2099.c:612:14: sparse: sparse: Initializer entry defined twice
   drivers/media/dvb-frontends/cxd2099.c:612:14: sparse:   also defined here
--
>> drivers/media/dvb-frontends/stv6110x.c:415:20: sparse: sparse: Initializer entry defined twice
   drivers/media/dvb-frontends/stv6110x.c:415:20: sparse:   also defined here
   drivers/media/dvb-frontends/stv6110x.c:451:20: sparse: sparse: Initializer entry defined twice
   drivers/media/dvb-frontends/stv6110x.c:451:20: sparse:   also defined here
--
>> drivers/media/dvb-frontends/lnbh29.c:138:16: sparse: sparse: Initializer entry defined twice
   drivers/media/dvb-frontends/lnbh29.c:138:16: sparse:   also defined here
--
>> drivers/i3c/master/mipi-i3c-hci/dma.c:317:17: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/dma.c:317:17: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/dma.c:350:25: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/dma.c:350:25: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/dma.c:387:32: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/dma.c:387:32: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/dma.c:837:19: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/dma.c:837:19: sparse:   also defined here
--
   drivers/i3c/master/mipi-i3c-hci/cmd_v1.c: note: in included file:
>> drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse:   also defined here
--
   drivers/i3c/master/mipi-i3c-hci/core.c: note: in included file:
>> drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/core.c:573:20: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/core.c:573:20: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/core.c:623:20: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/core.c:623:20: sparse:   also defined here
   drivers/i3c/master/mipi-i3c-hci/core.c:1200:9: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/core.c:1203:9: sparse:   also defined here
--
   drivers/i3c/master/mipi-i3c-hci/cmd_v2.c: note: in included file:
>> drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/hci.h:128:16: sparse:   also defined here
--
>> drivers/i3c/master/mipi-i3c-hci/pio.c:1049:19: sparse: sparse: Initializer entry defined twice
   drivers/i3c/master/mipi-i3c-hci/pio.c:1049:19: sparse:   also defined here

vim +116 drivers/media/dvb-frontends/lnbp21.c

d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  111  
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  112  static struct dvb_frontend *lnbx2x_attach(struct dvb_frontend *fe,
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  113  				struct i2c_adapter *i2c, u8 override_set,
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  114  				u8 override_clear, u8 i2c_addr, u8 config)
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  115  {
bf4afc53b77aea drivers/media/dvb-frontends/lnbp21.c Linus Torvalds    2026-02-21 @116  	struct lnbp21 *lnbp21 = kmalloc_obj(struct lnbp21);
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  117  	if (!lnbp21)
13fef9335f4fe2 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-08-08  118  		return NULL;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  119  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  120  	/* default configuration */
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  121  	lnbp21->config = config;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  122  	lnbp21->i2c = i2c;
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  123  	lnbp21->i2c_addr = i2c_addr;
13fef9335f4fe2 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-08-08  124  	fe->sec_priv = lnbp21;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  125  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  126  	/* bits which should be forced to '1' */
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  127  	lnbp21->override_or = override_set;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  128  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  129  	/* bits which should be forced to '0' */
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  130  	lnbp21->override_and = ~override_clear;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  131  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  132  	/* detect if it is present or not */
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  133  	if (lnbp21_set_voltage(fe, SEC_VOLTAGE_OFF)) {
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  134  		kfree(lnbp21);
13fef9335f4fe2 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-08-08  135  		return NULL;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  136  	}
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  137  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  138  	/* install release callback */
b5b168d7b9e28e drivers/media/dvb/frontends/lnbp21.c Oliver Endriss    2006-08-08  139  	fe->ops.release_sec = lnbp21_release;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  140  
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  141  	/* override frontend ops */
dea74869f3c62b drivers/media/dvb/frontends/lnbp21.c Patrick Boettcher 2006-05-14  142  	fe->ops.set_voltage = lnbp21_set_voltage;
dea74869f3c62b drivers/media/dvb/frontends/lnbp21.c Patrick Boettcher 2006-05-14  143  	fe->ops.enable_high_lnb_voltage = lnbp21_enable_high_lnb_voltage;
0726681a7080ce drivers/media/dvb/frontends/lnbp21.c Abylay Ospan      2010-01-22  144  	if (!(override_clear & LNBH24_TEN)) /*22kHz logic controlled by demod*/
9efc1bdd25d9cd drivers/media/dvb/frontends/lnbp21.c Oliver Endriss    2009-12-13  145  		fe->ops.set_tone = lnbp21_set_tone;
3cd5270c411538 drivers/media/dvb/frontends/lnbp21.c Andy Walls        2009-05-22  146  	printk(KERN_INFO "LNBx2x attached on addr=%x\n", lnbp21->i2c_addr);
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  147  
13fef9335f4fe2 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-08-08  148  	return fe;
d020542fdaaa69 drivers/media/dvb/frontends/lnbp21.c Andrew de Quincey 2006-04-27  149  }
8c1a23312b1201 drivers/media/dvb/frontends/lnbp21.c Igor M. Liplianin 2009-03-03  150  

:::::: The code at line 116 was first introduced by commit
:::::: bf4afc53b77aeaa48b5409da5c8da6bb4eff7f43 Convert 'alloc_obj' family to use the new default GFP_KERNEL argument

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
