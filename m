Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321117;
	b=uQCTdQpdTuuNBU8pbw9RthIUhKAdCym6fORA1xApW2WhjrpuqeZQcGaFe1FTETuYYpbQ
	 HAhVzz8CK/qbV8BRYPuuhzDIRr8QMoKUm+bAiEDcslp5fza3qAEO7CyKezrScGk/tVIw2
	 eN1TkiDQ1h2ph+V6s+hXS6mHPT42I1127oHqjMjgQ1TnHrwDlKNaZ14/0SNrHrwsS/6Yx
	 A5dxZq4W3B+GNnBPvnpkOaafeNzcVJgaG/DkikDvBBcp+u97s0bh+dWnL5ZHb2mZwej+u
	 DyUSNonXQ9+3OPdrc+2HFcG4T91kgLwy8o2gYePGdct3Z0HTgQ4dEAqIeDghf1NmHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321117;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=e9EsIHHAGz/Ne/bndah5KQaamyu+72+fZ9t2dFmeJVE=;
	b=z9KzXENCcEsJq7EraAlAAHB3HXhpHAJe8JwKtkCL4XHL0Ee3L/rw+/JqAhW63BvFUFHg
	 4+PXsBC19aKxwn07AWMUsTE64XE2LQ5thDzv1LSzxxTX7TahDN8BzEFUP6UiPJ6zoptZt
	 00cclUUTb1Al22/2trr/QDkwo20HxHbo0MlivNEKFJcOFGz42d7suL1dq/zGJ003MpCYI
	 LS3UBNKRfPXz0Zuc0kLuqxBZ+6aFiuz+HRzJLU+o2dq8x0NwTBxKWvSNT+iIZQW4V2kpm
	 XgFRONpyDP1FaTrSMGtAoBQvcFwjO7K0d4liKO1hFdTIPwVzc5ys9i0OR1rPKXAhSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYYZf4Yz;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA28C606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA28C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYYZf4Yz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796321117; x=1827857117;
  h=date:from:to:cc:subject:message-id;
  bh=e9EsIHHAGz/Ne/bndah5KQaamyu+72+fZ9t2dFmeJVE=;
  b=eYYZf4YzTLhFIlgM1e47MDGyiqzGzizGT4nqPRXSvaIfUu+ukCF4xHdY
   Xtfhs+ruQVfgE1EV1vLjkbFV18eKSLwPZkjIwxTIAbcCUjoER8qHJLBXJ
   bYzpgK1r0TzXzT9qZnOK47nZYa6MaX6ajdIeiYitlDAwTszck74DkWiQP
   tI6CX+77PxQldMVtZF3onfPiIzNyQwl6eVnJRWd68KlpMyUcI4SNs6OWJ
   imDxbv62U5/EYJMFuGRF3Z6OkL166VJjgHHx892DeyUKZfFq72rFuHD0A
   1QVYapiwHZm5T9hV4dfPsY7ihZDG+nQxx1BADXy4faa3YHw4eM6ck2jjd
   w==;
X-CSE-ConnectionGUID: PeZ9yFeSTtSAHsboPCKNfQ==
X-CSE-MsgGUID: Hv1DqgjfSGC9xiFxGENQ1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5191050"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5191050"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:05:15 -0800
X-CSE-ConnectionGUID: ezN0OPsXRpSN0IABNoQ1WQ==
X-CSE-MsgGUID: TYAO6u03T4iuRlYc+8c8kA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14043762"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 10:05:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBBA-000000003rj-3UmK;
	Thu, 03 Dec 2026 18:05:12 +0000
Date: Thu, 03 Dec 2026 19:05:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/soc/ti/wkup_m3_ipc.c:747:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203190039.hVIvzAnn-lkp@intel.com>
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
TO: Andrew Davis <afd@ti.com>
CC: Mathieu Poirier <mathieu.poirier@linaro.org>
CC: Beleswar Padhi <b-padhi@ti.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 957cf58a19c3687b9af4f81794849e1ab5379d1b remoteproc: Add compile testing for additional TI drivers
date:   3 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 3 months ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203190039.hVIvzAnn-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203190039.hVIvzAnn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 957cf58a19c3 ("remoteproc: Add compile testing for additional TI drivers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203190039.hVIvzAnn-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/soc/ti/wkup_m3_ipc.c:747:9: sparse: sparse: Initializer entry defined twice
   drivers/soc/ti/wkup_m3_ipc.c:748:9: sparse:   also defined here

vim +747 drivers/soc/ti/wkup_m3_ipc.c

7a872b6fb7fdc4 Keerthy      2018-07-04  744  
cdd5de500b2c90 Dave Gerlach 2015-09-22  745  static const struct of_device_id wkup_m3_ipc_of_match[] = {
cdd5de500b2c90 Dave Gerlach 2015-09-22  746  	{ .compatible = "ti,am3352-wkup-m3-ipc", },
cdd5de500b2c90 Dave Gerlach 2015-09-22 @747  	{ .compatible = "ti,am4372-wkup-m3-ipc", },
cdd5de500b2c90 Dave Gerlach 2015-09-22  748  	{},
cdd5de500b2c90 Dave Gerlach 2015-09-22  749  };
cdd5de500b2c90 Dave Gerlach 2015-09-22  750  MODULE_DEVICE_TABLE(of, wkup_m3_ipc_of_match);
cdd5de500b2c90 Dave Gerlach 2015-09-22  751  

:::::: The code at line 747 was first introduced by commit
:::::: cdd5de500b2c90d5181ebc963826019a0a4234ba soc: ti: Add wkup_m3_ipc driver

:::::: TO: Dave Gerlach <d-gerlach@ti.com>
:::::: CC: Tony Lindgren <tony@atomide.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
