Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331327;
	b=Y8UcWwRsZm4yKGXfP3oZIn02Vvni5L5CctoX/4mVfNCx8w2jXdBUaVIpqEaHHMlNOErj
	 B/Mb7SWhUFHoOOfWxoFz6peTaTsM91K683Xl2cgoS6HFlcIBVmLkzbEgVc3ODADsvsKYc
	 hgyFVrdKD4R7TMfndKxpvA1dVZCmVwu4IO6Y+zQGSJ4TR24Rw4OvcZivk8iW5HQZbZCYG
	 /S6NdXvkQXuPH0y11jvs3B1wsxd99tfvwJ6AnAk3RV9aAYW67htSmHgu9acpgAjINtsFD
	 Db0Xe1Ngfo8feHKSGy6bHkMaAV9gorlvYibncUoFr3w1wtTcNTu24KWe5uWOp5x4Chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331327;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eymbku6drKmQ6p2UMH2Ex8h/wZ/+tqbWJQKPsmdXvLQ=;
	b=d8mqi5uUJX7jRXBZPBT05twxjZPhvxSe7x+l6+SRM64fJKkPHO3NMaitul/RVkl8W9fA
	 GPEN+rDCF6DVsuYEXkQ0We5jXhx3HJvlXeYtwEL1ds1HcdLixYaun+de2nqlmVFdNnuX9
	 Iv+CrVN4krPeKYI4BE4GcDkJRLby8uebIwYhGSoM89E3JYfjng4ko/rrTR/V4dhFk8r1G
	 99a5TDIOR5vSeAytx7wq8lsmBN2R+Lg+Sgfm1EsQFh6wnMn7UNhZG4f+gO7iBwcDlcmO+
	 7SgT3UoBHNZ9Vz53cTIFrJlSFv10cSRwYbh3UDRqU+43wJHefKIN70qkLbBf1ngKwyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BuyuuDlL;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB87606A685
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB87606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BuyuuDlL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331328; x=1827867328;
  h=date:from:to:cc:subject:message-id;
  bh=eymbku6drKmQ6p2UMH2Ex8h/wZ/+tqbWJQKPsmdXvLQ=;
  b=BuyuuDlLJohdrk4LemB+h4rsiOd82ZHamzzrsr4lsF9gcYosxuRay2Oh
   gsy54xTqZYxU2pPa0+6YteLzbRMeTIg8Nk2VdUXEcG0PjCxM0Dz6gt83o
   3sn1+PdJK2KZKih66mVs74Af600GFlbjUTbhYMQFXflqEhfad4atuU3ug
   J6HIgJ6bLDzcEtwzTdhmOto7QPF56ppk4zYIMRF7UpWgmvLOe0fJXHDhD
   d2Xptfm4AzWLFWkgs87K/M8I1nwNOQBSv8g/4xbty3Kz4msAj1or30JAi
   pXYOjjZH/i8PjOn4Va1CohnuHzxn23T4u6LEyvw5dwzahIN11J5xnsgbj
   A==;
X-CSE-ConnectionGUID: 8v7fLjlKRuW/tNd2IVJ9Cw==
X-CSE-MsgGUID: UOAM7IA8SGOsxmxJLjRo5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5242355"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5242355"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:55:26 -0800
X-CSE-ConnectionGUID: jFBSiaHpSdyZhxAy/M8Vjw==
X-CSE-MsgGUID: 5eHbRWp4TmmNpnIoDHXZGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14035837"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 12:55:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDpq-000000003xU-1W96;
	Thu, 03 Dec 2026 20:55:22 +0000
Date: Thu, 03 Dec 2026 21:54:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8520/14229]
 drivers/phy/airoha/phy-an7581-pcie.c:1274:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203215148.0vkBKGrB-lkp@intel.com>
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
TO: Christian Marangi <ansuelsmth@gmail.com>
CC: Vinod Koul <vkoul@kernel.org>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 27f22b201fe3c313e88b2256646b2513ab22e0b2 [8520/14229] phy: move and rename Airoha PCIe PHY driver to dedicated directory
:::::: branch date: 30 hours ago
:::::: commit date: 10 days ago
config: powerpc64-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203215148.0vkBKGrB-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203215148.0vkBKGrB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203215148.0vkBKGrB-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/phy/airoha/phy-an7581-pcie.c:1274:9: sparse: sparse: Initializer entry defined twice
   drivers/phy/airoha/phy-an7581-pcie.c:1275:9: sparse:   also defined here

vim +1274 drivers/phy/airoha/phy-an7581-pcie.c

d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1272  
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1273  static const struct of_device_id airoha_pcie_phy_of_match[] = {
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15 @1274  	{ .compatible = "airoha,en7581-pcie-phy" },
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1275  	{ /* sentinel */ }
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1276  };
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1277  MODULE_DEVICE_TABLE(of, airoha_pcie_phy_of_match);
d7d2818b93837d drivers/phy/phy-airoha-pcie.c Lorenzo Bianconi 2024-06-15  1278  

:::::: The code at line 1274 was first introduced by commit
:::::: d7d2818b93837def4a33f92da2e64c3a2752c47e phy: airoha: Add PCIe PHY driver for EN7581 SoC.

:::::: TO: Lorenzo Bianconi <lorenzo@kernel.org>
:::::: CC: Vinod Koul <vkoul@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
