Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228783;
	b=BDiHUC4Kf3wUdT6m1OhwyX/ZkK50tgVNcg0NgJOJiY+D0olvWFCOUrn+ns0vAHlDDhqf
	 kmVeR2Eh+kTosmGxDST75X013jsAID3lJ3X6KY7jXyDFLaC5ew0O1HEREWZGnNkMYALdF
	 YRkILO5QxLOLdxSiNUZ+wIQXe0gN0s3dGRKaZIFvtT+BnzRwMJwvJWUOdgk0aXDW89F+m
	 UAzd5TvhU3QCixLZd0LE/dDcFUwjI62SPCuLC7M3Xf0Fsx3Az+u5D+N6h4odTIWzPpAgl
	 juO8QCaAa8zwIfgQRnOd5lAi6dqaancLgvalO09m65GiaX5ROsQ82KVs/lUkBtHcq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z02rEQyT9dHfGFKF6DqaMViMNPYshnctOrz3PLd4iAU=;
	b=ryrMjoT9lb9LuWObtDnB153BABNZcX01IBDyynqLPkGglNx/R8Q9DovZJK4CpRJypmy0
	 MQYos8RkbVjO/2tjJTUzcGYVR3zSdVx1Dga6BkvsrW271Bp3yALY2E64KvXNJiesAuewH
	 hdkPYxejtK2S1ag4x9VjyavebnA7zshfu5XY2xx32Z9Us2+5RXSANirR2EvEnNoHSqvFS
	 wpLyPU7uY1OudYiTqg5mfN2Wk4BJBnMXelkuiRJleNCWIZit4loAuMh1/e0BaB3CRYK/j
	 phJHVtW+oH7iafWZZ0gRBrWY5il55do6EhqE0xnSBsulCply33OErdLA/D2tViWIysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RkOf+E+F;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FD5606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 16:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RkOf+E+F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796228783; x=1827764783;
  h=date:from:to:cc:subject:message-id;
  bh=z02rEQyT9dHfGFKF6DqaMViMNPYshnctOrz3PLd4iAU=;
  b=RkOf+E+F8ANV/Ee/gUFR1wo1gKzDlLG8FD5Z9NHn2asDfQ8AXx/qq4QI
   WcO4+JL7i/dvgoCgdEP6K4Hbr70ztTPGrNeh4a02bR6SnA4OXIoYvG88j
   nd9NJ/DIT5pI1eLK/ySuHUG6I2an00iJgrkNrfLT+xJ2i8I4OKpdfEzKL
   FTEftzIk6B53C6nIzowunfrnjiJbpuBvLfIbukSEj9uTEwfnPyZsOz2LB
   LKlZqM5PpHxicHQ9iFpxiXJgEEvdmaJs+3B0TXTmIjEbEFO1nSG7mbwhA
   qF7wjD2hIy7PM6lLpyhX/C8K9kwuIwIBsYAkUild1f7LrfFoFYN6/QRaQ
   Q==;
X-CSE-ConnectionGUID: xRg+TBFaReyc0N0Buji0rA==
X-CSE-MsgGUID: qr79pz+URNCGwl+RbujWyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204518"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204518"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:26:22 -0800
X-CSE-ConnectionGUID: kPv5OavESfyUSzbdeptWqQ==
X-CSE-MsgGUID: roMHn6NnQxu/2hKj/wl+2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5039020"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Dec 2026 08:26:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYn9n-0000000034o-06WT;
	Wed, 02 Dec 2026 16:26:11 +0000
Date: Wed, 02 Dec 2026 17:25:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 13374/13776]
 drivers/gpu/drm/imx/dcif/dcif-drv.c:231:9: sparse: warning: Initializer entry
 defined twice
Message-ID: <20261202172134.IYXttQlY-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/gpu/drm/imx/dcif/dcif-drv.c:231:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sandor Yu <sandor.yu@nxp.com>
CC: Luca Ceresoli <luca.ceresoli@bootlin.com>
CC: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 28f286b0dfa9610d4ee2447415e964e8bc603056 [13374/13776] drm/imx: Add support for i.MX94 DCIF
:::::: branch date: 78 minutes ago
:::::: commit date: 30 hours ago
config: csky-randconfig-r2302-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202172134.IYXttQlY-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202172134.IYXttQlY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202172134.IYXttQlY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/imx/dcif/dcif-drv.c:231:9: sparse: warning: Initializer entry defined twice
   drivers/gpu/drm/imx/dcif/dcif-drv.c:232:9: sparse:   also defined here

vim +231 drivers/gpu/drm/imx/dcif/dcif-drv.c

28f286b0dfa9610 Sandor Yu 2026-11-20  229  
28f286b0dfa9610 Sandor Yu 2026-11-20  230  static const struct of_device_id dcif_dt_ids[] = {
28f286b0dfa9610 Sandor Yu 2026-11-20 @231  	{ .compatible = "nxp,imx94-dcif" },
28f286b0dfa9610 Sandor Yu 2026-11-20  232  	{ /* sentinel */ }
28f286b0dfa9610 Sandor Yu 2026-11-20  233  };
28f286b0dfa9610 Sandor Yu 2026-11-20  234  MODULE_DEVICE_TABLE(of, dcif_dt_ids);
28f286b0dfa9610 Sandor Yu 2026-11-20  235  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
