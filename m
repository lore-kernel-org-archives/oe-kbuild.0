Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328805;
	b=wDiD+zU0k1uTrZmi7q+YPzEzCsKhwx7MnJb6Mi66DXOcS3Bh602IGVX32QHSnrNVxgS5
	 G9oO5JKw4Eqn1ac+OH8jFLHcKzccB1Cub6SxoCcMMI4FiYcotnf/aDB23E8aIIeEuCT8l
	 +x3BP2J32w5r0IiKoj9k8vXEmQTBSaRB6oL1VVORrv/JadOFCsjDjtuzlFZOcv73WAnKT
	 U+wUrVZxX9HFzTGE4qKrcTD7yvAoOCLxxetzDujvN/UsKS6DKu5v6VBLBSXpsmKEG2wA9
	 skpnmqCFbFtgpFRRf9sMbp38MoJu2axySfDYGnFxYj1cwVxopZrcxVjrtBtFXsuvKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kFb7faBSA+bWYpgbecTU1N6ClcwnRuYw83+RLJhPD4E=;
	b=R4l+iCaOI62MZ59+Uoyg2/+GVqvZBr0QwmxH6l2VN/EtI0iw0K00XfzXbM8zKWSBcCjS
	 qrMX7qMyDNXQzkrBotrYkSyQMs4Rj3Oz0qqm4xCpkvBLUbHZ56ruerKtlW50+A2RdKguP
	 1Sv9TOWlEpIV21IXmr/6NIO7BJRk/Qi5mD3w+XzGScPKwXqNoC6r57mntQX/39gMlvDKM
	 4DwcuP+y3kOdtZBStpmNth883VTWwkCEtwEl9q46jIrnXVvVOogbWOPxksf1bBn3GzKDE
	 CsZaBiP2+I1ggG+NnSQ4uX3Tj8alDkesCOKClg6jF3rinkL9Sh6un+N/yW6bVy7fTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ILN++WXs;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A672C606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A672C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ILN++WXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328804; x=1827864804;
  h=date:from:to:cc:subject:message-id;
  bh=kFb7faBSA+bWYpgbecTU1N6ClcwnRuYw83+RLJhPD4E=;
  b=ILN++WXsS3MLx1hPMHLiCk6/vj3iu2b0WEGMfzySbl4ysFJwUcklP2QB
   hvdXPPE+T1Z5yMNL54rzwnAkTHXvLuax0Dn5l150hT/yXgSAqdH5dF/8w
   xucYOFnnMlyq4Yvocl8vqJR/gM0W1TJT1qNf9dbIRUgcs0PopiZlhFBHn
   8NMpbiHs4rrmQxWwekPl5BnnmrWgrMdD6Mb3D05YjYh7zMrgD2OYu5svv
   FAqu2bNzlPPhDkK7BRgF6swHV+t4oGZhH5TTU5MAfCFeazBjcqgykOepU
   mxsj68YrqPjv8Iw1e5d/JcDUBFGdUQ5+7eeobFNuSfPngswyLsjHgQbol
   g==;
X-CSE-ConnectionGUID: t0rW8iNOTZOxk+Ti/oXA8w==
X-CSE-MsgGUID: GfxqwL4bRGq5tVwHQujfYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5216345"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5216345"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:13:24 -0800
X-CSE-ConnectionGUID: M7NRKPPrQZyocotxQgCXLA==
X-CSE-MsgGUID: C3C6L3baRN+LaO/QFgv2yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14404428"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 12:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDBB-000000003wJ-1D0A;
	Thu, 03 Dec 2026 20:13:21 +0000
Date: Thu, 03 Dec 2026 21:12:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/intel/idpf/idpf_main.c:377:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203210434.BElO48hd-lkp@intel.com>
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
CC: Paolo Abeni <pabeni@redhat.com>
CC: Sridhar Samudrala <sridhar.samudrala@intel.com>
CC: Simon Horman <horms@kernel.org>
CC: Madhu Chittim <madhu.chittim@intel.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 13068e9d57264d0a86b8195817a01155ba33d230 idpf: add support for IDPF PCI programming interface
date:   1 year, 1 month ago
:::::: branch date: 3 hours ago
:::::: commit date: 1 year, 1 month ago
config: um-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203210434.BElO48hd-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203210434.BElO48hd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 13068e9d5726 ("idpf: add support for IDPF PCI programming interface")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203210434.BElO48hd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/intel/idpf/idpf_main.c:377:9: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/intel/idpf/idpf_main.c:378:9: sparse:   also defined here

vim +377 drivers/net/ethernet/intel/idpf/idpf_main.c

e850efed5e152e6b Phani Burra       2023-08-07  371  
e850efed5e152e6b Phani Burra       2023-08-07  372  /* idpf_pci_tbl - PCI Dev idpf ID Table
e850efed5e152e6b Phani Burra       2023-08-07  373   */
e850efed5e152e6b Phani Burra       2023-08-07  374  static const struct pci_device_id idpf_pci_tbl[] = {
e850efed5e152e6b Phani Burra       2023-08-07  375  	{ PCI_VDEVICE(INTEL, IDPF_DEV_ID_PF)},
e850efed5e152e6b Phani Burra       2023-08-07  376  	{ PCI_VDEVICE(INTEL, IDPF_DEV_ID_VF)},
13068e9d57264d0a Pavan Kumar Linga 2025-11-03 @377  	{ PCI_DEVICE_CLASS(IDPF_CLASS_NETWORK_ETHERNET_PROGIF, ~0)},
e850efed5e152e6b Phani Burra       2023-08-07  378  	{ /* Sentinel */ }
e850efed5e152e6b Phani Burra       2023-08-07  379  };
e850efed5e152e6b Phani Burra       2023-08-07  380  MODULE_DEVICE_TABLE(pci, idpf_pci_tbl);
e850efed5e152e6b Phani Burra       2023-08-07  381  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
