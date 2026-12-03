Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339020;
	b=b+GokBSMVBhCFpVzSMH9ZVL2xHJWyjLxH1Q3nPS1ggFoFtuH1ePrML8UyJQHcFQRTIkh
	 YPeeanC9A5THr+SabWK52YDi3ofskL6S304v/4vJiBdXcqTIQzF42FkjhhHk5r54hclMe
	 Y6rt7zYTCd8EsDXe0twxLNFOaMGNJMKwBAN9kQN2rpqssFXFuDBq4a3ONYsvSR3WXamRu
	 ud+5b0/wBkbE2uI2Ldys6AymQhaFXxAkyfDU9zTiZpWLCQUesEkPu5JhxUnCZtaPXJrc6
	 7ozwXeJ9ODACzSeBbaJ6EJwdhb9T4UqljKed7q0lY8E6VailesCeWTtm2qiWqvT3VnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6bdEO5ChZcAQBt/AX2YfPp2NXjhjiJyvUv6zUHfAmhs=;
	b=SrbDMMCHHwoDSjra2+Z/DnB8ybxuj6Cma1Qw+y9bUrwLRDaKkpVWe4cLBlDLsWAEJeQr
	 +BEU1YQOigRc0D7+VzxA3CiFcLG5qd76iQOq17tbmFZ2RlLRe1/Oj/DVYWHJncLzy9bys
	 hNgED8260FXaZSF2d3IUS8unUFAKJ4mgqvGZydi07GfF1Crxs33gmrlmLGmXmGuPzC8RG
	 4LqrbPDwlXyar2l5FcpBui086L0CqK99Zn6VhKnwMddoo0NKnvxw9pjAAxyDDHJWQGdaj
	 1i74NBkwQsWnDSJiWW2yMrBQR6PSyexKn1X6hIO1AT8RoJM1KO+IzDMmbFrn5iqq/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L6HIYXQA;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BC9606A332
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BC9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L6HIYXQA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339019; x=1827875019;
  h=date:from:to:cc:subject:message-id;
  bh=6bdEO5ChZcAQBt/AX2YfPp2NXjhjiJyvUv6zUHfAmhs=;
  b=L6HIYXQAU7oJ1kkq6mJwthQOt3uO7t8+PaW0WhrAzYvADJ4KebzwLrLD
   wBM7lC5DPSQiBurt9k4OtU6oW0Ac9EPu3y0JSCl/xn/OrA4Of+SPM4sIn
   04GHOHTVYvqOgmx3gPfmn7NSzWhqT/Xjis+dQhbGMW5/J/JobTdF2Esjc
   y7Z5LBDyy+Uh6YaZwNw4Ut+/U4kAswL9LX5tBsiLVXpJHNB6lXwtvneAs
   rW93TH6HntsGe9owpFAeSoMXHnzzZT0x3njXy+Q8qWNrymxKmvKoc2w90
   0yKzlN1XrkW6LbleJGhT6moekm6HzGvGlVY18fjpTxStzqc7SqICTyD1d
   g==;
X-CSE-ConnectionGUID: fR2Z5ONGRyKER9gX4UcGzw==
X-CSE-MsgGUID: yf5emVqMSDaduaDGcZrueg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5333309"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5333309"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:03:30 -0800
X-CSE-ConnectionGUID: Kw++tG1iSQm9h6JmC6sX0Q==
X-CSE-MsgGUID: OPC3ZUSYRQqjjSSuHROW3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14117549"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 15:03:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFpn-0000000041O-09oT;
	Thu, 03 Dec 2026 23:03:27 +0000
Date: Fri, 04 Dec 2026 00:03:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/regulator/max77675-regulator.c:1038:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261204000130.mksX37H9-lkp@intel.com>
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
TO: Joan Na <joan.na@analog.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 9e92c559d49d6fb903af17a31a469aac51b1766d regulator: max77675: Add MAX77675 regulator driver
date:   12 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 12 months ago
config: microblaze-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204000130.mksX37H9-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204000130.mksX37H9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9e92c559d49d ("regulator: max77675: Add MAX77675 regulator driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204000130.mksX37H9-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/regulator/max77675-regulator.c:1038:9: sparse: sparse: Initializer entry defined twice
   drivers/regulator/max77675-regulator.c:1039:9: sparse:   also defined here

vim +1038 drivers/regulator/max77675-regulator.c

9e92c559d49d6f Joan Na 2025-12-07  1036  
9e92c559d49d6f Joan Na 2025-12-07  1037  static const struct of_device_id __maybe_unused max77675_of_match[] = {
9e92c559d49d6f Joan Na 2025-12-07 @1038  	{ .compatible = "adi,max77675", },
9e92c559d49d6f Joan Na 2025-12-07  1039  	{ }
9e92c559d49d6f Joan Na 2025-12-07  1040  };
9e92c559d49d6f Joan Na 2025-12-07  1041  MODULE_DEVICE_TABLE(of, max77675_of_match);
9e92c559d49d6f Joan Na 2025-12-07  1042  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
