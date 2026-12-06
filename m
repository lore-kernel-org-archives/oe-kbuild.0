Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=HxjzPwKyaD8NUZFqp2dBia8h1fgBhYwUpErEfNpF/WcYsPOVPk6PhaErie9zmEkO3YQG
	 EPkm8N9C9CsCWxvEM6jfmufarBBn+gl9YxFZfaQq0rHAMEN57fQDevtqBkGecdCWOp/9Z
	 gXzTTOrruXMv6d9APQ1WlpsZ17xPlgm0cRbAHHzfqz1E/d8a+W9e9JgTt7elr4s4xA0nB
	 dZ/YRnHbTn/IBYYte7j1RUnUYV5eigGdeFEO8nwS+2IDPynymhS8QjqEkz1PxIyFba+4O
	 Q45qEKqICr9387egtPZCV6NgVaB3A4MPrApW6rhs1w/SyqGhAxXbtJ8l7uGME7CeptQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=4yBTm+ybTDRpYIaT81JELRGXNey+7rT8WGtNObJyQwg=;
	b=lmxDk7z06/M/NxON2owbHoabQRXxo0Q/XQsIysq36Y+B633WalzEwUfpdm2jGPkuYeSX
	 DchH9CY4p5+/6YOA9+ezsj4qWGpCbRDi+h7b87hEB1CrsdnLG5uaVD6xdMdhZYry+lPL1
	 DmXbraMm8HwkB1wWidcXgREUy7+zopi+KOdlcfwQvOcqwThV25yXpx41fkFN9+0ufc6OZ
	 e6oqvCxD9UGmLUTnNDDvMuV6KqODFTq8+FVf1fj9PS/6VoGbbL/qWK3Rg/8r0s8P0MXK2
	 kTUnL+NPDGEKtxjQCPwGMgYqJ6oWDUHX49onnU6mn/FqK6+ElN73LkJAk/vjGXxLVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IROatqoL;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC87606A321
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IROatqoL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556474; x=1828092474;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=4yBTm+ybTDRpYIaT81JELRGXNey+7rT8WGtNObJyQwg=;
  b=IROatqoLvwNokhhjRvjvpeFrswIXSusSzVwUTzrC5v4Y/AJQU7dxTLb9
   5rFBC7NZOZYi4mvqX9u47RVsTgXNAS8DJxu41FVa7en6VCGog8JPs4n5Q
   wba6SjyyJ0xao2eV0Oo0zvhoJfB5K5jZII9SSDDMDrl4IpgCfoUKQS7tB
   mJG9yBuDcKWp9rvR/ZoM3ZKfRQ3oP//lbyjcCDybzPxcscOJppghojVHf
   Ltq7coVXnj0F0wDw1G3vlVpiIjr/fA0AVXNx8UADqU/ya8q4shQ34L5yO
   BOrHO9pxAiSoOmsm54xbkx/Q3nlyKOZ/+56iHesnk6n4O2bTrM1mI8sIG
   A==;
X-CSE-ConnectionGUID: xBiOi8gASGSQJqaVz38QNg==
X-CSE-MsgGUID: u9vpdiStToegAPovfjMULQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384233"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384233"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: KQ8++mE3SoiejN5+mJxIag==
X-CSE-MsgGUID: fO70ZBVnRFG1QPe/ny0DxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498734"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004si-0iJa;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 6 Dec 2026 12:27:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/2] [v8] gpiolib: remove linux/gpio.h
Message-ID: <20261204091423.8VQ3UEUe-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261123085723.156933-3-arnd@kernel.org>
References: <20261123085723.156933-3-arnd@kernel.org>
TO: Arnd Bergmann <arnd@kernel.org>
TO: Linus Walleij <linusw@kernel.org>
TO: Bartosz Golaszewski <brgl@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>
CC: Dmitry Torokhov <dmitry.torokhov@gmail.com>
CC: Johannes Berg <johannes@sipsolutions.net>
CC: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
CC: Kent Gibson <warthog618@gmail.com>
CC: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
CC: linux-kernel@vger.kernel.org
CC: linux-mips@vger.kernel.org
CC: linux-sh@vger.kernel.org
CC: linux-gpio@vger.kernel.org
CC: linux-wireless@vger.kernel.org

Hi Arnd,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc5]
[cannot apply to brgl/gpio/for-next wireless-next/main wireless/main next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Arnd-Bergmann/gpiolib-turn-off-legacy-interface-by-default/20261123-095722
base:   linus/master
patch link:    https://lore.kernel.org/r/20261123085723.156933-3-arnd%40kernel.org
patch subject: [PATCH 2/2] [v8] gpiolib: remove linux/gpio.h
:::::: branch date: 11 days ago
:::::: commit date: 11 days ago
config: sh-randconfig-2000-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204091423.8VQ3UEUe-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204091423.8VQ3UEUe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204091423.8VQ3UEUe-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/sh/boards/mach-rsk/devices-rsk7203.c: In function 'rsk7203_devices_setup':
>> arch/sh/boards/mach-rsk/devices-rsk7203.c:127:9: error: implicit declaration of function 'gpio_request'; did you mean 'symbol_request'? [-Werror=implicit-function-declaration]
     127 |         gpio_request(GPIO_FN_TXD0, NULL);
         |         ^~~~~~~~~~~~
         |         symbol_request
   cc1: some warnings being treated as errors


vim +127 arch/sh/boards/mach-rsk/devices-rsk7203.c

3787aa112c653b3 arch/sh/boards/renesas/rsk7203/setup.c Paul Mundt  2008-05-19  123  
3787aa112c653b3 arch/sh/boards/renesas/rsk7203/setup.c Paul Mundt  2008-05-19  124  static int __init rsk7203_devices_setup(void)
3787aa112c653b3 arch/sh/boards/renesas/rsk7203/setup.c Paul Mundt  2008-05-19  125  {
7a5c679b52d0647 arch/sh/boards/board-rsk7203.c         Magnus Damm 2008-10-08  126  	/* Select pins for SCIF0 */
7a5c679b52d0647 arch/sh/boards/board-rsk7203.c         Magnus Damm 2008-10-08 @127  	gpio_request(GPIO_FN_TXD0, NULL);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
