Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306588;
	b=yDuiig6n+X5vfBpv9YjPsgZe21PDCfzpm6atB/Fy1gA2E9t2FwcKGW0rsUFehC6+TlAJ
	 cfzqyhJC8jdKLdoMnOgngdMw6SKnqnXlCs3l+/YTltTIEA4N8YkSW7KG36VzevdGiGPdD
	 HZx7H7vAt15vh2P2tdrIPyeAniAVw4bmt/wuoexRo4/47tfpwwfR/F7bCpTB6zOlAfYXf
	 n5GimZRBb364aL/rDlDhhnRwgziXyJQ79a4yuQIdklnyXLKNK6QuMzPRNAeqoF8gdQ4Sg
	 Jk9ILeUk4tHJURS51SDp+r6KRm/Qu99WTPfaut/ohP0sFXgfu8UEowEZlK00oD+5hpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306588;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=h8EddFYlxj4NXjspk9a6vCsw9uHcYk8RXu1mgM1F+GU=;
	b=YrwbjS4ID89vUhFq7IvpZisJbHwe5ByCVO47EXXT+NDV+se/IuOh80ELNjOF3mSWvh1x
	 2R8yaQDny9BBOeoTd2j9XHBC8m40cMHkQF31qzm9BAifqXLSZIl1BFn02xutq/DOzSR33
	 f/ThAIKbyPyleIMrwdmX6sSqKHz0dI9S9jQIewAd1kt+lrC5ny869zUYIFNu3UCgHuwOA
	 7T3Kv5Ts0VhTu6H81SUdS7Fi0LNtTMyC2v8t7sWy52optOwVtdYiMqtsfWXYfurMZ71nq
	 CghNMSN9yEDDEmOopYv8gP0wfLUu9ZkjQn9YT18tJj964HzarJlUsRR3xrZ571f5AQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQ5SsNYD;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF87606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 14:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF87606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQ5SsNYD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796306588; x=1827842588;
  h=date:from:to:cc:subject:message-id;
  bh=h8EddFYlxj4NXjspk9a6vCsw9uHcYk8RXu1mgM1F+GU=;
  b=hQ5SsNYD9tn6uBXQsViqZuzwdj0/k2UrLbEYeqjoItcG7LBmpI77viAK
   6Ckp72j+3g5XqhkNX3l7XHzznopohM2HNR5h3fglaVwAA70IFF8scQxnx
   yXA4JqAa0vFa8Yi+itilrUI5uiehcvTGSbccF/cnpFdu17ZyOwY2touLE
   UZk5MyDGadqSKfDZq+JQ/5qBaSAa3+m8a9ZvJbwHEQowXfCLjZEbrkgTK
   SjL4991h17yw63GBf4od6PM6YaO4NfJf7HMZqeO7dnUYpHB9IrBM+K0dA
   bFrpZ3dyNvnse9kfjYcmFGGuI/yxu/P/x+axT8pFV0o2E1GiJh+TN+y3C
   w==;
X-CSE-ConnectionGUID: FmbKL3d3SmqUqkmGCGJQRQ==
X-CSE-MsgGUID: L6/1Bn8wSZWmFtAfu36hQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5178130"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5178130"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:03:06 -0800
X-CSE-ConnectionGUID: ucxV6aP2TrOg1IP2RTBP/A==
X-CSE-MsgGUID: Dt0LiVYESWikp+HRnqRbkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13810566"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 06:03:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7Oo-000000003m6-1NSv;
	Thu, 03 Dec 2026 14:03:02 +0000
Date: Thu, 03 Dec 2026 15:02:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/intel/e1000e/netdev.c:63:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203145506.3NR9o11f-lkp@intel.com>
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
TO: Dima Ruinskiy <dima.ruinskiy@intel.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>
CC: Vitaly Lifshits <vitaly.lifshits@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 578294b8b60d2c630991f221838f9ec61ae89df0 e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake
date:   5 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 5 months ago
config: arm-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203145506.3NR9o11f-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203145506.3NR9o11f-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203145506.3NR9o11f-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/intel/e1000e/netdev.c:63:9: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/intel/e1000e/netdev.c:70:9: sparse:   also defined here
   drivers/net/ethernet/intel/e1000e/netdev.c: note: in included file (through include/net/net_namespace.h, include/linux/netdevice.h):
   include/linux/skbuff.h:2906:28: sparse: sparse: unsigned value that used to be signed checked against zero?
   include/linux/skbuff.h:2906:28: sparse: signed value source

vim +63 drivers/net/ethernet/intel/e1000e/netdev.c

bc7f75fa97884d4 drivers/net/e1000e/netdev.c                Auke Kok      2007-09-17  61  
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  62  static const struct dmi_system_id disable_k1_list[] = {
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17 @63  	{
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  64  		.ident = "Dell Pro 16 Plus PB16250",
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  65  		.matches = {
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  66  			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  67  			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  68  		},
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  69  	},
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  70  	{}
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  71  };
578294b8b60d2c6 drivers/net/ethernet/intel/e1000e/netdev.c Dima Ruinskiy 2026-04-17  72  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
