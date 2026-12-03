Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318594;
	b=BYFME3o+tTIYUefCks3xi+v+GwTHYCzEvMQWFsDhAIj7Ec98v+NEo24RT9UrFV2aTwiJ
	 FJNc4N/AIfcnGppqCONIY+xjrXapvqmg8ZLY9Bbk19BOd+BqjMRUHXBHRsth2AGQtfK8z
	 wLu7IUqQ6K3B6sXzn2YMfEFKHI35nD6zkEYhUbMpjPbcZigMY3LkGXAcrkLIwE3UExal9
	 bhN1aZ9VnjVT4Nwitvsm70OjleT0gugcXabhMsMc//vb2kuq++mmCsMRAP0W3GY07LBML
	 zpyj6xj493UVYS4qcHxSesUuVQtVnTmPCFHJkUQASIbzuhHgjqXPZLELzbjEdt2zZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mWIcL9B0oh+1psBM4X6ouyx99FbhTnQjDy0frpaNHvo=;
	b=2wPdrHK4/kPEuwGbqjob9CflhKdFkEpMEObkQInK/PvZUPRej5Mp5Of0X9wqjmxUc3zt
	 fFVTnv0+PjSVXbEgEJPO0eL4kdRYAD2AMYfw8I9TQUh9KafYa2fGJh2QKkRs7K1f1znc/
	 bBy3XlTNPCRpxpwPLcUtPPrBwOg7z+0Yd342xnIzxhNKq9gqng2ni5Ci/HQLBfs17xbgT
	 FeOZT0cKvfhaIEjE/YQzGe/BfLKYlb3Ek4wxh69ud+WQnmW6RXIrWcskFepGdjLojhGAd
	 /FNyYWePac+k9MLVLdw/R+jz5qojIUELE4PmbNBBD6uemo3R2ApxJ+sq7At+ALXA/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IOkL5XEG;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C501606A683
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C501606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IOkL5XEG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318594; x=1827854594;
  h=date:from:to:cc:subject:message-id;
  bh=mWIcL9B0oh+1psBM4X6ouyx99FbhTnQjDy0frpaNHvo=;
  b=IOkL5XEGnKP/Q6qjaEbZXCOCnRgwTXEBlljzG9zz+vmrZlN2BdsLDFzC
   IaLOvZQCyjnvgFaslFlIIVzwiofZOQPPdtApa4dfoyOSlWFq40n/RqyeD
   b6aEVd6j6KcdwXdDzOF+Mgg1LjU1g2c0G9bcsYOgO0M/1agEdamiH6c6r
   Q82Q6BANsjJfw6EMBBHhxvdE+pW+Ri+Ti1swhE45yHTLfeJDhjh2wdjGn
   NSvDFex7+AQsrKLp0WlZc6YbiX2F0nNQjRJEKJSLXDnP4S6DSHte43qIZ
   oplAkqphPY1Z9Zb3LHul4NqzcJA4w7d3G9GWgn2nCEMR3gBJ13pZgko/F
   w==;
X-CSE-ConnectionGUID: fCmleWlISdCGn7d82DHIfA==
X-CSE-MsgGUID: tKvNXNfTTYqdAK14UJcw2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5194305"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5194305"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:23:13 -0800
X-CSE-ConnectionGUID: MJ4LUB2PRUCgar+hFIxFzw==
X-CSE-MsgGUID: zyP0GIHkQ3i180axr7Kn5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13691155"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 09:23:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAWT-000000003qU-2oHO;
	Thu, 03 Dec 2026 17:23:09 +0000
Date: Thu, 03 Dec 2026 18:22:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/ti/vpe/vip.c:3651:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203181523.zkjgTAbK-lkp@intel.com>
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
TO: Dale Farnsworth <dale@farnsworth.org>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Benoit Parrot <bparrot@ti.com>
CC: Sukrut Bellary <sbellary@baylibre.com>
CC: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: fc2873aa4a21355593b55eb49ff534d31f81c584 media: ti: vpe: Add the VIP driver
date:   11 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 11 months ago
config: powerpc64-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203181523.zkjgTAbK-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203181523.zkjgTAbK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203181523.zkjgTAbK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/ti/vpe/vip.c:3651:9: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/ti/vpe/vip.c:3654:9: sparse:   also defined here

vim +3651 drivers/media/platform/ti/vpe/vip.c

fc2873aa4a21355 Dale Farnsworth 2025-12-24  3648  
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3649  #if defined(CONFIG_OF)
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3650  static const struct of_device_id vip_of_match[] = {
fc2873aa4a21355 Dale Farnsworth 2025-12-24 @3651  	{
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3652  		.compatible = "ti,dra7-vip",
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3653  	},
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3654  	{},
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3655  };
fc2873aa4a21355 Dale Farnsworth 2025-12-24  3656  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
