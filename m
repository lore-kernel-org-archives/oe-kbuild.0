Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971683;
	b=31fGCPHreb5F6xXb7nzRhi/pG3mRTppmOWRcHLaEe9NGuTEl0FmeZv25hyJimHtjm+K+
	 dF660eHEYeAGix/8AXqAj4wi/INpQOiBBHBSaw2v1DQslLDob+wUtTm4MnyWU64fYIGfU
	 4QaRYBTavdwp9cBAqSTvfu76Fzc06DYOf+zL93mciQlUigK28FbOxKJT3P8DoNWPK2aKY
	 vuBhK8/dn5k4bCV2cwsSjnAav/n4gSz/MeoIc0HTB6nYKVxHeKQpTxHqmhFnB76YRDwGN
	 7FwYwucb8EPc57CZ02WITnamPO8FJr3pNPU2EKsCAK7akd1XMS2fuYPBy1GcF+PxheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0u84B9HZZiFHSZsFFZe4Eog8UFZ8tGtQR/FY396jUO4=;
	b=rJ0h/6D1rN7hfaO2BPmAqpJYeM9pHg/PFa2+VOgS6EvCLhD6xf75l3YRqj/6QW+N0Psb
	 r1OAbQKtgipUAGZLvVVmnT3E/BlTZP0IO9pD24qFGK0vlXomwOVXjULVFqJkASStja3nv
	 qhEMJg9XiqjPzl6L+WzEZR2JTDRqjvIhu71htKFkA6nTY1lq02hPUitZkYUxi/EbEVuB7
	 xTFj0b0kp1n1m5rKkrkIiU4vlzCacTVoowYd4RGc8GsHXpBycvA4VnWLi1tnX/4bf9Svy
	 W9l/mAJvK8g10OJjszK3wmsGE014rNoebA4UcfsqHohaV833nQHZf20It/cHyypWfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUI8e0Yy;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6190606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 17:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6190606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUI8e0Yy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795971682; x=1827507682;
  h=date:from:to:cc:subject:message-id;
  bh=GQZ9n7AWyuk1AIyNmDZhMOIjR5KubhHJ6a/LzbY26KE=;
  b=FUI8e0Yy1HzCdEvoVxqebmeao4Ktz8hgJ1ng56TPm8FXZWIILwLLc5J6
   IEaj35B9ym+fizHYR+Y8w8BZp2eP7/YJC18kU2fi+PeRIORUqmgR//4Ez
   1YlmlPAIQmyHRxPZ29dHBSibPFZUPGJuL6Ge3wWzD7OAr4UNvXtfjaVd6
   ZWQLT6Kze9X2Z45NRaysNJ0fDEH4IAqTFhDPHoXHKJE6A1FmrSZFop3Uu
   jnCSuInUIJFLWgek47VkW0NtUu7ZIYYnSLHqc1oumW9vAuD5jq8MkoGad
   45HJrFxixkNv5k2dO6sVm1Ld+OUozlPuo1oWCwTRhr5vJj1v6WISnYfiR
   A==;
X-CSE-ConnectionGUID: qniIrViERxOJ6YdP7Yr6Wg==
X-CSE-MsgGUID: dgVZ47soQeqpmzsAfk1ipg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4898404"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4898404"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 09:01:21 -0800
X-CSE-ConnectionGUID: i93mHzGWSAir95fv9bqsEw==
X-CSE-MsgGUID: EqOjHmsAR3GUb8+0DTFRCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13066504"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 29 Nov 2026 09:01:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXiH8-0000000016C-1TD7;
	Sun, 29 Nov 2026 17:01:18 +0000
Date: Sun, 29 Nov 2026 18:01:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 18/24]
 arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed
 to match any schema with compatible: ['st,stw4811-usb']
Message-ID: <20261129175952.37pm3VwY-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-arm-kernel@lists.infradead.org
TO: Linus Walleij <linusw@kernel.org>

Hi Linus,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git b4/ux500-dts-after-powerdomains
head:   5a05110fbed1b17b1a48949b8b1c3b0cbb354e06
commit: 6284fce8cb5d927d9635f9bac896809a35d985d9 [18/24] ARM: dts: ux500: Use valid I2C bus node names
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261129/20261129175952.37pm3VwY-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129175952.37pm3VwY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129175952.37pm3VwY-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: usbmclk@48M (st,nomadik-src-clock): clock-id: b'\x00\x00\x00>' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /src@101e0000/rngcclk@48M: failed to match any schema with compatible: ['st,nomadik-src-clock']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: rngcclk@48M (st,nomadik-src-clock): clock-id: b'\x00\x00\x00?' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /flash@40000000: failed to match any schema with compatible: ['stericsson,fsmc-nand']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-0/stw4811@2d: failed to match any schema with compatible: ['st,stw4811']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-0/stw4811@2d/vmmc: failed to match any schema with compatible: ['st,stw481x-vmmc']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-1/camera@2d: failed to match any schema with compatible: ['st,camera']
   arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-1/stw5095@1a: failed to match any schema with compatible: ['st,stw5095']
>> arch/arm/boot/dts/st/ste-nomadik-s8815.dtb: /i2c-bitbang/stw4811@2d: failed to match any schema with compatible: ['st,stw4811-usb']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
