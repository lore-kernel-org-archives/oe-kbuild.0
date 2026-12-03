Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339018;
	b=t1VBC7N2DLxRtFPpp5kDQxmcG+GTaYdAr739ZmYecAFOMVYRCPXhZAhXpDJku4RsPRxT
	 7HToaGOrdX4aOOUoYrq6FSejoCNXCAXxWHLgtMLCZ54mB8Vv/hcRM4rGNMQLEd/kVCbz9
	 viFm/6Fgbo0ur9CFZj2W4B6miIlp65Ej84YPqsUM/fENu3lCyUHa5pKHvo81/5TIE/7uK
	 x1YHiEShv51mqEFW+PiMWnqmZL3aePX4GS1qSDr46a6+AWYMSEpqoh87bWxeMqI5xC3Hf
	 j3MhtXsvgBuiqNFmgCVefYuaN5kKisggiSpFC7fsMBPvtkJLygjNQSglo+z0x+Ce2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JCwlOtpkemBDLSlxwetlCGXiIqEk4JyazVT1gAWrGEQ=;
	b=rjTbwO0Txpv78cD5DVtVo3eQi7CaIn+6dz/9YtkDZUu1sBckX59z86e0jIth9XSOXwi5
	 UFQx4EYCg55dMHl3D8xATs6pXZzLNCTHekO4N7xZHSfvy8fLluZsCExtg2YSsdE6RijVJ
	 +3vByQYp/B/HephotcWju0uIph5DChwhy+9Tj/KTPacCfpHVQKjHi7jNTsnoz6YfFoqYw
	 je1K5bKQ1sZa+ODwtg6j2iS+qI1C6Bm9CBVPd6MHCfhbC2vgXosRzEtDDmkav+3R+vFf/
	 fhinY3LPUttdgKDYnJeCMrLWOd2rhs2fO9p4wFqM04M6Ry0g7RR1XN2yb8y8plog47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fCDSW+Sh;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46583606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46583606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fCDSW+Sh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339011; x=1827875011;
  h=date:from:to:cc:subject:message-id;
  bh=JCwlOtpkemBDLSlxwetlCGXiIqEk4JyazVT1gAWrGEQ=;
  b=fCDSW+ShcuEdpyflIDaS+zrC+AOv2FJmhfSqHmgrCLr0AyBE1LjM9jQ/
   BkKbglLGaLaQQb5xvmEqSG+yfOCAtFdoJLuA/kY0qGv+asun0x8w9QGn/
   uTb+drqE+fBas6TYrRUy8Od6A0pqtVntD/U2x+99FWsE9C24keTiQBfwy
   PoC0GMyKC/4OnF6o5/sNYnFdc91fmcPAsWSs51sqdqVAYD+wZ6lvkGFX5
   MOwI4Lqp2DpJ3gz4o+ESs0ygfG8wcEuy+jeqXwie8mbHLWcsE47nzOuWn
   xJ5J1BWP6/bu+TPiUlpKDVWrkCoCRNE1OZGA8gED7CwjQJWHj/wTu4SwY
   w==;
X-CSE-ConnectionGUID: 7pFeGH0bSDeUsigm+pYz4A==
X-CSE-MsgGUID: WjEtqtH6TCCUUiDTGjNWgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5418592"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5418592"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:03:30 -0800
X-CSE-ConnectionGUID: 4QATznF/SB6jcsaTmvwc4w==
X-CSE-MsgGUID: 2/kUvHTPSiSDTyI0IirfYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15688303"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 15:03:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFpm-0000000041G-3ncN;
	Thu, 03 Dec 2026 23:03:26 +0000
Date: Fri, 04 Dec 2026 00:03:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 4697/15362]
 drivers/phy/aspeed/phy-aspeed-pcie.c:210:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203235154.tNgK8TZd-lkp@intel.com>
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
TO: Jacky Chou <jacky_chou@aspeedtech.com>
CC: Vinod Koul <vkoul@kernel.org>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 256cc8295557c134421d0b48ea37f6c9d4f232fe [4697/15362] phy: aspeed: Add ASPEED PCIe PHY driver
:::::: branch date: 3 hours ago
:::::: commit date: 3 weeks ago
config: s390-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203235154.tNgK8TZd-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203235154.tNgK8TZd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203235154.tNgK8TZd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/phy/aspeed/phy-aspeed-pcie.c:210:9: sparse: sparse: Initializer entry defined twice
   drivers/phy/aspeed/phy-aspeed-pcie.c:214:9: sparse:   also defined here

vim +210 drivers/phy/aspeed/phy-aspeed-pcie.c

256cc8295557c1 Jacky Chou 2026-10-20  204  
256cc8295557c1 Jacky Chou 2026-10-20  205  static const struct of_device_id aspeed_pcie_phy_of_match_table[] = {
256cc8295557c1 Jacky Chou 2026-10-20  206  	{
256cc8295557c1 Jacky Chou 2026-10-20  207  		.compatible = "aspeed,ast2600-pcie-phy",
256cc8295557c1 Jacky Chou 2026-10-20  208  		.data = &pcie_phy_ast2600,
256cc8295557c1 Jacky Chou 2026-10-20  209  	},
256cc8295557c1 Jacky Chou 2026-10-20 @210  	{
256cc8295557c1 Jacky Chou 2026-10-20  211  		.compatible = "aspeed,ast2700-pcie-phy",
256cc8295557c1 Jacky Chou 2026-10-20  212  		.data = &pcie_phy_ast2700,
256cc8295557c1 Jacky Chou 2026-10-20  213  	},
256cc8295557c1 Jacky Chou 2026-10-20  214  	{ },
256cc8295557c1 Jacky Chou 2026-10-20  215  };
256cc8295557c1 Jacky Chou 2026-10-20  216  MODULE_DEVICE_TABLE(of, aspeed_pcie_phy_of_match_table);
256cc8295557c1 Jacky Chou 2026-10-20  217  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
