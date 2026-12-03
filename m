Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319194;
	b=mu2kqnYFwgY10RoRStKMYMFqH+3xaG4pjr5iMyQrj0WS/IGM0l/v0gFvc7GFpXPFrjtA
	 FYkqqAt27etrOk0CfnFlgiv0fyVJ0qTw+nP6kzwsbA6ggIdXhE7mq6jyqjEUvWtS+4Yp4
	 DCcHTztxXuYyjvNsEY8Hlt7OVrHVb+0rnu1qRVwyvAd6Xh+cpi9UkCSG/PeRqDKqpIAaZ
	 kK1/l3Xq5ztHur0c/TYCD0p1dR7WMULHPUrNHgz7WbfwLuUpjAwfeMxUJMrLa2oEjkvj4
	 c41debqfsv+rd9UaJIagRl9hi/oqUTXN/6o+m9uTq5JbUcjHnxgr4VAsF/wp4VHRf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6UvPL7d+sZfmw5nTdTQk8wHHtnHZdAx2O3dM0PrdmQE=;
	b=zc6XivJz28eMSQw8hvWxQNMt8QPptMTIesIO2Zwuh7xEH6nNLVAjnVMMqnCj0SfBH3D6
	 llLpcrLeG9aO/7hSj+7VMdf/bRPBWIMGVESJvtFsa4Mj5TM2uTNOxhdB5GCm33DbdjHZ7
	 5Pp8PVIPIEqoyb09qU/+rfZ/XLajiVH+J5l7CecWJqkVYgcZEGkopco8x69BtC3lZIvnm
	 7zh7wkqY/ukQulqTldPwiilHg9Eqmk6g13tc7aG2ERzD281psxtKpK8Hqfqa4Pt1o6drw
	 uscuWoKsdt8/8Oi25iFWtc8kDrBgTvr5DvwFuLEqOZZZ0xrOB8aaQXiQSFOZmnpyD8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BauXzRGx;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29330606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29330606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BauXzRGx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319194; x=1827855194;
  h=date:from:to:cc:subject:message-id;
  bh=6UvPL7d+sZfmw5nTdTQk8wHHtnHZdAx2O3dM0PrdmQE=;
  b=BauXzRGxmEWHLzZweeGADakSqCVV4hZsnoqqhYl7b3nzvzUsDXT52Tiv
   WIbv87YWKyXNcfonCDmn6SHLzpbzIj7RP7+MLFKmDPmEBNhYKmOMQIpmz
   2omaYD2YJDxzdXr8AUUTzM2tXLH954UqAM6iT/l//fw+a0VRwLFaEEO7y
   LjQYr7LiKM+VycH7rdnOiBpUWHguq/wBpldVeH/4DW5T8IyFvg4bx+lOx
   rExvPdP9bag/Xw7exzg+9oaPfiik7GDEE7QJy+OpLisGGdk3MyRnRHJLp
   5T1vvtr+op0Ys824SjTWtjH5IgRO0YsiXYTaAb+sk0eREHa/VzPyXkvJ1
   Q==;
X-CSE-ConnectionGUID: eNE14GMTT6Sd72zX8A9zsw==
X-CSE-MsgGUID: sEYhm0JOSRuhoJxX27GN7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5187603"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5187603"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:33:13 -0800
X-CSE-ConnectionGUID: I3RKZFxKQSmNxxm9gylSMw==
X-CSE-MsgGUID: 12KB4fISTiyiBfHhXxesGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15830294"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 09:33:12 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAgA-000000003qb-2Hgz;
	Thu, 03 Dec 2026 17:33:10 +0000
Date: Thu, 03 Dec 2026 18:33:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/dsa/lantiq/mxl-gsw1xx.c:713:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203183022.tT56vevP-lkp@intel.com>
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
TO: Daniel Golle <daniel@makrotopia.org>
CC: Jakub Kicinski <kuba@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 22335939ec907cca26be41f10f6cc01f0df8b0e9 net: dsa: add driver for MaxLinear GSW1xx switch family
date:   1 year, 1 month ago
:::::: branch date: 16 hours ago
:::::: commit date: 1 year, 1 month ago
config: parisc-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203183022.tT56vevP-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203183022.tT56vevP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 22335939ec90 ("net: dsa: add driver for MaxLinear GSW1xx switch family")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203183022.tT56vevP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/dsa/lantiq/mxl-gsw1xx.c:713:9: sparse: sparse: Initializer entry defined twice
   drivers/net/dsa/lantiq/mxl-gsw1xx.c:714:9: sparse:   also defined here

vim +713 drivers/net/dsa/lantiq/mxl-gsw1xx.c

22335939ec907c Daniel Golle 2025-11-03  703  
22335939ec907c Daniel Golle 2025-11-03  704  /*
22335939ec907c Daniel Golle 2025-11-03  705   * GSW125 is the industrial temperature version of GSW120.
22335939ec907c Daniel Golle 2025-11-03  706   * GSW145 is the industrial temperature version of GSW140.
22335939ec907c Daniel Golle 2025-11-03  707   */
22335939ec907c Daniel Golle 2025-11-03  708  static const struct of_device_id gsw1xx_of_match[] = {
22335939ec907c Daniel Golle 2025-11-03  709  	{ .compatible = "maxlinear,gsw120", .data = &gsw12x_data },
22335939ec907c Daniel Golle 2025-11-03  710  	{ .compatible = "maxlinear,gsw125", .data = &gsw12x_data },
22335939ec907c Daniel Golle 2025-11-03  711  	{ .compatible = "maxlinear,gsw140", .data = &gsw140_data },
22335939ec907c Daniel Golle 2025-11-03  712  	{ .compatible = "maxlinear,gsw141", .data = &gsw141_data },
22335939ec907c Daniel Golle 2025-11-03 @713  	{ .compatible = "maxlinear,gsw145", .data = &gsw140_data },
22335939ec907c Daniel Golle 2025-11-03  714  	{ /* sentinel */ },
22335939ec907c Daniel Golle 2025-11-03  715  };
22335939ec907c Daniel Golle 2025-11-03  716  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
