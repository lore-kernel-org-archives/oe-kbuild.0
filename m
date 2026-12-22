Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929625;
	b=DC07pcbk3vB8XzJSPF2ht9MS3MH/bfLuLw0CtC0lgVj8CYLGlKheXcGNGJbHCYdfsK3a
	 tR2xfClhAi0mks02h32oJA9u/tRuYSVruMcRNCy+LXRCwlEHyy59UAZfoWfM4hCGOfnL5
	 w37vIv00qrmesSjTK+1Z9Y9LFMEJsFolHucaFGC2xktvOp2gTP7c3mE9FnU0GZW6dX9x5
	 FHBMyWcyLseXba/I+3JwKy8zQFJDj5GXqEcZslZbG1FY/QbY/Q92C8gMG8cspPHZ6PA2M
	 KJVoPQwrimsueiHQDUIEqxZb1ZvJPQrbSg2QtkdPWzGqrbIS8pKDPHqabmbxwZzsMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929625;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fnmZ8sSXXJVYqbPGHhiPbNjfllBSTp+fvWxgdFuRoJA=;
	b=HnRw9Wkh3apdTtAq7oI0xw2x/65rbd1avkafCK04ZvPrI6H2AP1t6NaN/rbNm/0LpUwG
	 5fNTRsOD5yH6XXjU3hIzpzatKkBdPkqqywB3aCmb5D4bqgHAI1EEshbiXcVKtuwL6zz13
	 nzWPRcMCCIj7/DhXm5TiEjWkSb5mAi3INvXkkYGPOyfQCwd9CVUxJhxqpeTMtzurMNck/
	 ONrz2VQmYN4zseCO2qR/Dhx3BdVLsmhCDzFIDn9WvP6edn10zLxwOH5t0nY7GM2kO2pC3
	 2xcYrKNAvWAwFb4igJ8XSgjyuIpfAmJk8buR+xS+m+w0Bs4oLRn/m+QVMhpojAjV/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a9Fl8Pw5;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F9606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 08:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C40F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a9Fl8Pw5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797929625; x=1829465625;
  h=date:from:to:cc:subject:message-id;
  bh=fnmZ8sSXXJVYqbPGHhiPbNjfllBSTp+fvWxgdFuRoJA=;
  b=a9Fl8Pw5pWHorYKiIBEtlLP6VJkYEUEFrgG5I3wXu/AHJPczNoAweIpv
   8af8x/K2ypAsXf/sVSnBEgiyLjgA1M/KLBToL5scouqQwPBh2kehIk+it
   a5vnLp8WiRMxPvCjHO1YiFLCYVhvqCP2+ofuLpqiC6zBpckSrpiUG6yaC
   uK8hvXSS1zL9vd0nK4fjk5wfIprhD6rT87dDJ6e9LY9YKZSy18TikYo5W
   nxTVX4QvjsLNx5EkSpk8yw5E4BdTAUPcz1UBs+5mBpVGVV7spsMgvptZ+
   8nK5S0y7r2pYETflvwtt0ZNCTqCohiw4YF8AEyXEdM3HizUBe+qOPGqA0
   g==;
X-CSE-ConnectionGUID: YM0a8NgAQRaZyqpH3HGt0w==
X-CSE-MsgGUID: RqHJWd+5QrWvrV8rvKq8pw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6992832"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6992832"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:53:45 -0800
X-CSE-ConnectionGUID: CR0d296pTeiQrSnCdODssw==
X-CSE-MsgGUID: PkBR6AhiTQu8mAPsw1dW3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16761608"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 22 Dec 2026 00:53:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvcr-000000000jl-22UZ;
	Tue, 22 Dec 2026 08:53:41 +0000
Date: Tue, 22 Dec 2026 09:52:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/usb/typec/hd3ss3220.c:221:37-39: opportunity for
 str_enable_disable(on)
Message-ID: <20261222095024.7YWZbugm-lkp@intel.com>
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
TO: Xu Rao <raoxu@uniontech.com>
CC: Heikki Krogerus <heikki.krogerus@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 10ff55ff552b3bf1dadba03fcc430ea205fa2761 usb: typec: hd3ss3220: fix VBUS regulator error message
date:   4 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 4 months ago
config: sparc64-randconfig-r2111-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222095024.7YWZbugm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 10ff55ff552b ("usb: typec: hd3ss3220: fix VBUS regulator error message")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261222095024.7YWZbugm-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/usb/typec/hd3ss3220.c:221:37-39: opportunity for str_enable_disable(on)

vim +221 drivers/usb/typec/hd3ss3220.c

642b1017dc4371 Heikki Krogerus 2019-11-04  206  
27fbc19e52b9a7 Jan Remmet      2026-01-15  207  static void hd3ss3220_regulator_control(struct hd3ss3220 *hd3ss3220, bool on)
27fbc19e52b9a7 Jan Remmet      2026-01-15  208  {
27fbc19e52b9a7 Jan Remmet      2026-01-15  209  	int ret;
27fbc19e52b9a7 Jan Remmet      2026-01-15  210  
b3f9d6e491fda7 Jan Remmet      2026-02-06  211  	if (regulator_is_enabled(hd3ss3220->vbus) == on)
b3f9d6e491fda7 Jan Remmet      2026-02-06  212  		return;
b3f9d6e491fda7 Jan Remmet      2026-02-06  213  
27fbc19e52b9a7 Jan Remmet      2026-01-15  214  	if (on)
27fbc19e52b9a7 Jan Remmet      2026-01-15  215  		ret = regulator_enable(hd3ss3220->vbus);
27fbc19e52b9a7 Jan Remmet      2026-01-15  216  	else
27fbc19e52b9a7 Jan Remmet      2026-01-15  217  		ret = regulator_disable(hd3ss3220->vbus);
27fbc19e52b9a7 Jan Remmet      2026-01-15  218  
27fbc19e52b9a7 Jan Remmet      2026-01-15  219  	if (ret)
27fbc19e52b9a7 Jan Remmet      2026-01-15  220  		dev_err(hd3ss3220->dev,
10ff55ff552b3b Xu Rao          2026-08-12 @221  			"vbus regulator %s failed: %d\n", on ? "enable" : "disable", ret);
27fbc19e52b9a7 Jan Remmet      2026-01-15  222  }
27fbc19e52b9a7 Jan Remmet      2026-01-15  223  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
