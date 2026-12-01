Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167087;
	b=quaMcf3TRORiv0jZ+5kteWLXdI/TxyOjwO/+TfS/FS169kTA9BYLodHchIgYKDa7J0CA
	 xfeqsGLcTSSLSuD8kc/ceVtifArwig5gLLSgeiC3PxB6youOgX2qnC+JJd8ccjW8CBeF8
	 sIFSjgLO7rVqrVWo3c4I0+5pURMkzW8NdAQv0OlULr70r5J8U96pZrVS11yFUKyNvimU5
	 uPBfh1gbJM/MtrCSpMto4p7vfdzd5Lov/VX7SI0Ml6vkmayUTynUfUo8ShYqf0ml6Zghm
	 1jEGiC+WN+L5HNZmNLHumy7BuOqqgtJa+Z0L3/XNTXmi7dlmvSUkPao5l4BqQeevNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167087;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OiaFOMV90ODAka4KcvBDEIyBYe3Bs3c+mi0iwrlL/dk=;
	b=REbRpGEFQVp84Od+F8YYIpoHGd2k2GsHojZjrupLZvJ5ax0+YZ7lVdmvDhKqvsn0MhlL
	 I3C22pWLvHPZVkGM8UPC3EzCiHhFhiSVDKI08aBRcVvycWQ+KBdeIsLA9rmOYrqyC1Rt5
	 rXNMRot7Z97mEYehzd08E+Wrh2kuPvg503IvBODjjEIvO2A80pD+Xb2nQ8UnYxhilYj4z
	 py8c8LCv3mZmrjgo5xuERvfoKPvJnzEiNKcYzAnugv2ygfuKDQlRuqyGumNrnmiXcZqxj
	 UFLBKl6VcoKtUuJ0gJwOvA8333QYabvfFI6/cI3NgaJTKAWbnivMElRl8UfL+vWRZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K7jxOhNw;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9648606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9648606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K7jxOhNw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796167087; x=1827703087;
  h=date:from:to:cc:subject:message-id;
  bh=OiaFOMV90ODAka4KcvBDEIyBYe3Bs3c+mi0iwrlL/dk=;
  b=K7jxOhNwp06F1YSgTOOpa9WRjNMbGGI2PrzEhQicUfJ7lvCyyFVxK/Sv
   TWfi4ixnN7qe4emQOIMXi/QQcUa2//kJJmYBBgjgAm7p0brVG2aSTHikW
   eX/N5c2iCRiIx8wcb+beaDsBfmWO2TeJ/YTzUz/WQxqsCPjudNXCfcxnB
   iAXR3BUxmazqixzmjq1Ujsv1UhSfWk7d03FktYGiUBwbVttzM63CjY9Ru
   YCqZsnp0EurHYL6ypR/m3uawhLi9YTTMEHY8Fn9p+GGjEi2EC5r/RcIXq
   CC/mtxN7QQ7yvtJoW+7F2jt69S2af4ea2YVd4s/uKRzFt5EfVlD7W+80X
   A==;
X-CSE-ConnectionGUID: KrY6M8/CQMiJDLVpF9Qg6Q==
X-CSE-MsgGUID: 2eWaet5cTPug3zqr9EkGsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974038"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4974038"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:18:06 -0800
X-CSE-ConnectionGUID: LJSfQLuiR7eCphyt4Cu9oA==
X-CSE-MsgGUID: F0V7+0hNSp+sJVSLCp26KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13466827"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 15:18:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYX6p-000000002WC-2EJQ;
	Tue, 01 Dec 2026 23:18:03 +0000
Date: Wed, 02 Dec 2026 00:17:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/renesas/rcar-du/rcar_dsc.c:135:9: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261202001548.TkovZgDS-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/gpu/drm/renesas/rcar-du/rcar_dsc.c:135:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Marek Vasut <marek.vasut+renesas@mailbox.org>
CC: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
CC: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: c217ce005b2328996ab29d25483a7490beb8c249 drm/rcar-du: dsc: Add rudimentary Renesas R-Car V4H DSC driver
date:   3 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 3 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202001548.TkovZgDS-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202001548.TkovZgDS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c217ce005b23 ("drm/rcar-du: dsc: Add rudimentary Renesas R-Car V4H DSC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202001548.TkovZgDS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/renesas/rcar-du/rcar_dsc.c:135:9: sparse: warning: Initializer entry defined twice
   drivers/gpu/drm/renesas/rcar-du/rcar_dsc.c:136:9: sparse:   also defined here

vim +135 drivers/gpu/drm/renesas/rcar-du/rcar_dsc.c

c217ce005b2328 Marek Vasut 2026-09-07  133  
c217ce005b2328 Marek Vasut 2026-09-07  134  static const struct of_device_id rcar_dsc_of_table[] = {
c217ce005b2328 Marek Vasut 2026-09-07 @135  	{ .compatible = "renesas,r8a779g0-dsc" },
c217ce005b2328 Marek Vasut 2026-09-07  136  	{}
c217ce005b2328 Marek Vasut 2026-09-07  137  };
c217ce005b2328 Marek Vasut 2026-09-07  138  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
