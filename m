Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305266;
	b=KiRqBGT4FJicE66780q6yJW1CkJd6b0nM58tcCtkATQKOLSCK+x+XlOY2Hyf4nK+9Jp8
	 N7EsWccHy/HMHLTr66KnDYPGC1lVlPIndVW0s/He0iS1xk9KZzz/gOVm5PJ7DdGePwUpL
	 dGX2DQLcL3XoHwOws5tcVKn3PK/drwElZJdtTJpy+VhGu8IiholppQYZya6xDUgq11QsJ
	 SB8PU/0JkOJGEgsmHnyHUX0WQ2cvYgmZIPjj23qbYGpPLCgWUHSA/ZnD8nKNdCpNUI7fY
	 qCeT5syDVSzVOf6cGsC1qxwqKxpbBC8bE9b9ne7shP4nihtpvTyep4OHdx+5/zC/Kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305266;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qfSCPguaHlgZMbILru+rQUaL+5pnvmNDL/Sk2iftTlU=;
	b=ErQfV5s7l83Ht3M08TJcfAEYkOiXD0m7njtgBHa+Ou3UWewd0cPVrsKTIKxwaFqAnuXB
	 QFpxP9aKzgBJcFYzXL8pwg5ht6hGU6jTh4wn+6kMJTeUaWAybPFklzEGNR8xYWg+a/rrQ
	 NmIEYQQro/imvVxkDwwgSdEVGIkH/mtKoCKzikisje/PiH6HXnZ/9F2VOYeoUb6OfHhh0
	 NWYS5XifFe2xFtiDDGrwPLAaBviUia6gz6nYX7rJZzJRXc+pd1XGvjic+ngnIuJY8Uki7
	 Md50Q/kQffqw1w1m+yYVYK7FYesGaoxvyw9zDq4Bo0wAEglva+Ge7UMZSB8ihJKkCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZqiqDuD;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCC2606A33B
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCC2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZqiqDuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305266; x=1827841266;
  h=date:from:to:cc:subject:message-id;
  bh=qfSCPguaHlgZMbILru+rQUaL+5pnvmNDL/Sk2iftTlU=;
  b=OZqiqDuDsOEud4dH6q41yB0F8npLsV1Fu+U+i6MtqC8Kef5r28eUvdIb
   w7szEN7pYOVYFcuakQ6pU5534eUEpS9yKKwGbW0X0I8tkB40e7+AJKCYA
   rAH0Er3PO/NAmRAFYnL7u2+vOREjT6PBMeWl6zfj+rdn9r47+x+7R7NcD
   gabfjz3ot15iSAMQV19vK8G2gJ0ebpRIA/YezOrFZXuCAl+xAZrrICF4e
   wm6d6OKQxfcI8y5zSUxFhvtSG9LAOKnfkJniHz8ouMxEHiyGcQ61i5EFG
   bvrvNg6zHmQO5AB/euxo6VsKogQevomeY6SPx495Ci5VYG9XxCdYBwrLb
   g==;
X-CSE-ConnectionGUID: qADAYA/eQKGTnEZ07cljZQ==
X-CSE-MsgGUID: aAomplYQThiGjfbI7I+3Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5281839"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5281839"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:41:05 -0800
X-CSE-ConnectionGUID: ffXqP+FkSL60FLKCLacqAw==
X-CSE-MsgGUID: yWGbTJijRgWMY3wBn89x9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13849022"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 05:41:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ73V-000000003lg-41b1;
	Thu, 03 Dec 2026 13:41:01 +0000
Date: Thu, 03 Dec 2026 14:40:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/hid-steelseries.c:559:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203143150.HhqDJhWG-lkp@intel.com>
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
TO: David Glushkov <david.glushkov@sntiq.com>
CC: Jiri Kosina <jikos@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 2346d6997b70dae1f8302fd029aa422e28112eaa HID: steelseries: Add MSI Raider A18 HX A9WJG RGB support
date:   5 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 5 months ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203143150.HhqDJhWG-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203143150.HhqDJhWG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2346d6997b70 ("HID: steelseries: Add MSI Raider A18 HX A9WJG RGB support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203143150.HhqDJhWG-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-steelseries.c:559:9: sparse: sparse: Initializer entry defined twice
   drivers/hid/hid-steelseries.c:566:9: sparse:   also defined here

vim +559 drivers/hid/hid-steelseries.c

6596be62170319 Christian Mayer 2025-01-12  557  
2346d6997b70da David Glushkov  2026-06-05  558  static const struct dmi_system_id steelseries_msi_rgb_dmi_table[] = {
2346d6997b70da David Glushkov  2026-06-05 @559  	{
2346d6997b70da David Glushkov  2026-06-05  560  		.matches = {
2346d6997b70da David Glushkov  2026-06-05  561  			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
2346d6997b70da David Glushkov  2026-06-05  562  			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A9WJG"),
2346d6997b70da David Glushkov  2026-06-05  563  			DMI_MATCH(DMI_BOARD_NAME, "MS-182L"),
2346d6997b70da David Glushkov  2026-06-05  564  		},
2346d6997b70da David Glushkov  2026-06-05  565  	},
2346d6997b70da David Glushkov  2026-06-05  566  	{ }
2346d6997b70da David Glushkov  2026-06-05  567  };
2346d6997b70da David Glushkov  2026-06-05  568  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
