Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329407;
	b=Keb3vIhYY8377yBvaBb7KbsjftvXhAorj/e+jKt/Uz7oFYFnLAvRLGyCPDhO0jQ45zDJ
	 37WH0PLWTo9kfdMM6ZXpmzr0UMxWkF35YS+BtIM0CFhGiACOx/hOFbSz7iNTzXjrBISrv
	 21j/C04YLKPG9yPzllxPQd9BgLoAG31pINm9+kGak0zYbBgWxWtUcdgutHnzyNCH4wWPU
	 pEqIaTxol9KLCfetxozIf1jAdW329t1c8GNXDy+v9RURPsHf1rOXhVZhZqRbjTk990jBA
	 OkxGKIpua9rIOQv7PDJdN83JudtN0TEsmH12MAOu9LfS3J+aLtwNZoS6G4FyFY3Q1Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uVLzxD2Gg7PIti2rJi+17CusLHb5flJ6rnHSTBJE1Ac=;
	b=ONw+5DihDwOrblcHfTe+o+9tjw7C2vwzD4xRrVSF5tjI4EqDc85FQhGr1cae/XATO4Ve
	 nMSC8fl8uCbDCdV9GJzZlkhIO3FzbsYqWz41CkBsYkGQyogInMAtdeAJIc30yJyiLnjew
	 m41twntwRqQENAonVU+5ukANIDIGEapYkYY3Z3Mq1qRFJkXrQBnuqjUdng4yJ8vI96lHR
	 2cxzsE0BguFgtK7dYF0pTMznUVPMbSNYP/DH2khfuwoCc6Ugt3IL5Qse7SdvTzJdSDXe+
	 dW66CKtM9bzSUVH1qk5e9l2ZNpXyxV86SYwsxMEBkyhUo97xnMDRrdGKb42jG7rLfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iaz7veqL;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95637606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95637606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iaz7veqL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329407; x=1827865407;
  h=date:from:to:cc:subject:message-id;
  bh=uVLzxD2Gg7PIti2rJi+17CusLHb5flJ6rnHSTBJE1Ac=;
  b=iaz7veqL7E/QXJcFxjsz21Y+NFyxLZNO/DwoTjgWqhUq15JnzSskFKDY
   GLqMvFKn2NMmuEkqJrmcZJpS47uWRZqhgX+iIuesqAqh3//r0TSXgE6WK
   eNczOe7Ebzm9j+e9UI08J0T+GmJxdgStQ1A4Al5uYIwt5m/IjS9lm4fy4
   U03PT9D5oxJnYHxYdyBYT0T9A/4HFQqVSmINK62iyFjcbu25rv2Ob4Lcd
   ixVigMvyJfMECclwCrmoxd1HnVLAI0B1CkcISdO53wocRWuYzoEKAfPIY
   hSGNsu+UryGTar2mnFHmchtS5Eny97d41WemLfb0OBXG2YVyGnYjZv7rq
   g==;
X-CSE-ConnectionGUID: CdH+CYYMRpOJc94ji0cutw==
X-CSE-MsgGUID: lB0LQwKIQPyImXsxi4YPQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5300662"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5300662"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:23:26 -0800
X-CSE-ConnectionGUID: L9cZfaiqQ9+ft5m7PF42mw==
X-CSE-MsgGUID: FH8SFAHlQBe0Zu/O2GVA2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14182452"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 12:23:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDKr-000000003wo-3TwO;
	Thu, 03 Dec 2026 20:23:21 +0000
Date: Thu, 03 Dec 2026 21:23:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: security/tomoyo/tomoyo.c:589:1: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203211427.h8h3rmMd-lkp@intel.com>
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
TO: Puranjay Mohan <puranjay@kernel.org>
CC: "Paul E. McKenney" <paulmck@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a04b2854bedc788d2e1bb421592c2a68633fd036 srcu: Make Tiny call_srcu() safe to call from any context
date:   9 weeks ago
:::::: branch date: 3 hours ago
:::::: commit date: 9 weeks ago
config: sparc64-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203211427.h8h3rmMd-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203211427.h8h3rmMd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a04b2854bedc ("srcu: Make Tiny call_srcu() safe to call from any context")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203211427.h8h3rmMd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/tomoyo/tomoyo.c:589:1: sparse: sparse: Initializer entry defined twice
   security/tomoyo/tomoyo.c:589:1: sparse:   also defined here
>> security/tomoyo/tomoyo.c:589:1: sparse: sparse: Initializer entry defined twice
   security/tomoyo/tomoyo.c:589:1: sparse:   also defined here
--
>> fs/dlm/midcomms.c:217:1: sparse: sparse: Initializer entry defined twice
   fs/dlm/midcomms.c:217:1: sparse:   also defined here
>> fs/dlm/midcomms.c:217:1: sparse: sparse: Initializer entry defined twice
   fs/dlm/midcomms.c:217:1: sparse:   also defined here
--
>> fs/dlm/lowcomms.c:189:1: sparse: sparse: Initializer entry defined twice
   fs/dlm/lowcomms.c:189:1: sparse:   also defined here
>> fs/dlm/lowcomms.c:189:1: sparse: sparse: Initializer entry defined twice
   fs/dlm/lowcomms.c:189:1: sparse:   also defined here

vim +589 security/tomoyo/tomoyo.c

c5e3cdbf2afede Paul Moore 2024-10-03  587  
c5e3cdbf2afede Paul Moore 2024-10-03  588  /* Lock for GC. */
c5e3cdbf2afede Paul Moore 2024-10-03 @589  DEFINE_SRCU(tomoyo_ss);
c5e3cdbf2afede Paul Moore 2024-10-03  590  

:::::: The code at line 589 was first introduced by commit
:::::: c5e3cdbf2afedef77b64229fd0aed693abf0a0c4 tomoyo: revert CONFIG_SECURITY_TOMOYO_LKM support

:::::: TO: Paul Moore <paul@paul-moore.com>
:::::: CC: Paul Moore <paul@paul-moore.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
