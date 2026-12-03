Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328806;
	b=2hjb5GgYudFWRLEWqqABp/pVWySbtxQbwZR2hMQQ+7YxvPWlrmmG98z8pljhYdsOCcuT
	 MoraLwxgBj4esGqCBd9rxLsM03wUlzeMF8MI0TQy7yyz7T+Renj3E6iQ3b1KjyRIvF1wH
	 kDD4m+ZA1LJoQr26rmdxmYmF35GA9jC9eLiVkFkB/L3kP9z7IwVw3iDN2gfyuU8ptEiAa
	 nTk+vR1lyo/+IvSsSPL5R6JwKKJDhX3aML1SJvTRWTbI7GkE2SnTu5x4hiNOarm4JdBg5
	 OPfqFqIzHwq0mCBFVNeE2YzH/63wddM4B4jn7/P59bHVw+bay0fs9+Qic5YmpSxEk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PUB4xdpRMYoT2gi5a1feEZRtruYWobMkbTe5t2ik8S0=;
	b=Vc/JV3IarzV7PEyoXWWnjMY5EKT5YhJer8CNevIcxVi4uOI/nBsf1lYl0YMoz2Vzqs2T
	 ltbxB9+48dqip0uEakS4qa523w4aj8B2o/IcJVDnObCTmyb13jA0YPiPlDKnnUVwPcr5/
	 vjR4wJ+oQm+AIsEIgkSXIj4dtAF5Zd/buUGcvysQ2pBxTwfmI0svOEm4CSJcZ42trE/tG
	 oQJ6/QE83JtlMvwed350nQ59/YLK2YG0G6kJmihE3iTBFuUD4SYt4D9Owwdt4mlNAtBTN
	 205jvxcU7CkA7B7TsILHbVjSl+bl1I965Zgxydu2O5hT/jzYeMFLwUe02OR+4yUBr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TZ3WiMYt;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F0A606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F0A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TZ3WiMYt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328805; x=1827864805;
  h=date:from:to:cc:subject:message-id;
  bh=PUB4xdpRMYoT2gi5a1feEZRtruYWobMkbTe5t2ik8S0=;
  b=TZ3WiMYtGML4VjI2GuTO7GYXpZA1YEeG0IEDDonGzEQe22RZXF9tP+OE
   wcrNNDgtNtB8YGP6HvoeAbZ9fTuPkK4KaariGKifZyWr691LanUmUH8Qt
   gUL7xc2nb5jR9eqUR+F06YgSgxOiyqS6czjIfXZ7Ueo8rM8GUjZzbpwXL
   R38dCTTy3Qvwu0TOuCxXulN2ImgdeWDq6MVPH6WMUTcCKiTExXdV5LCFU
   Y3REeQT0RvDvL8zDI16oYKzc1s4+gNBnUWukxF4A5DkEHkpkS8uDul1d6
   RxYuxWvZk7JUkf4rrdK32g9kgGK3aB1zjFSXl7OKPQbeiO0NjLmiFI+UE
   w==;
X-CSE-ConnectionGUID: N6nkxzxfQkWJ8J1W7VRmZw==
X-CSE-MsgGUID: e59tPvjXTtWVjJdDiB6w9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5216347"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5216347"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:13:24 -0800
X-CSE-ConnectionGUID: eHhpDP82QpetVgHJZvEPmg==
X-CSE-MsgGUID: D2lQ6Z8rRTuTXdOc5rNEpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14404431"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 12:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDBB-000000003wL-1Q2K;
	Thu, 03 Dec 2026 20:13:21 +0000
Date: Thu, 03 Dec 2026 21:12:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/wiznet/w5100-spi.c:416:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203210200.wScy8y1y-lkp@intel.com>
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
TO: Arnd Bergmann <arnd@arndb.de>
CC: Jakub Kicinski <kuba@kernel.org>

Hi Arnd,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 5e138e0ec32b12d99f639947fc77b4bebda8f6e9 w5100: remove MMIO support
date:   7 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 7 months ago
config: hexagon-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203210200.wScy8y1y-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203210200.wScy8y1y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5e138e0ec32b ("w5100: remove MMIO support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203210200.wScy8y1y-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/wiznet/w5100-spi.c:416:9: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/wiznet/w5100-spi.c:417:9: sparse:   also defined here

vim +416 drivers/net/ethernet/wiznet/w5100-spi.c

35ef7d689d7d54 Akinobu Mita           2016-04-27  412  
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  413  static const struct of_device_id w5100_of_match[] = {
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  414  	{ .compatible = "wiznet,w5100", .data = (const void*)W5100, },
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  415  	{ .compatible = "wiznet,w5200", .data = (const void*)W5200, },
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12 @416  	{ .compatible = "wiznet,w5500", .data = (const void*)W5500, },
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  417  	{ },
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  418  };
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  419  MODULE_DEVICE_TABLE(of, w5100_of_match);
b9dd694eb058b3 Nicolas Saenz Julienne 2019-06-12  420  

:::::: The code at line 416 was first introduced by commit
:::::: b9dd694eb058b30575f73af8950b35ab93a7c65c net: ethernet: wiznet: w5X00 add device tree support

:::::: TO: Nicolas Saenz Julienne <nsaenzjulienne@suse.de>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
