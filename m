Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077762;
	b=w9wtF/VXqtQTHGIQDYp4OcoHWnaW36Lt7o1AVmAeWOy6ymGG+UYvRwIkMhTlzhLfmXps
	 iO0dn349Pd+qZVsn7dVqSGUqr0kvrzKnh/0lqcrCaoa5KB0r4DjkJFlo34zG/tBlgIJrJ
	 V6GDp/NMYUEjDWhzmHovW6J9VdzbHd/pG5fLy/EdT3/iZD+FIE9lp+41XWg26a6Ep0/rm
	 YyT+966kuoTMTmeYG6r+3nUIIpHavM11Mhvqa46KhKCPqQ3PqLD0gbepAZQGgzFmt/f4+
	 cEbzPWEHPyjEcQtyt16AVHIedTniJrz5AEeBqrJXjQA9XQZfjB9Moup3qNPMZnozKTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=551OCvrRs5L0xn6trUBYKfAv4ZtOvqP7do5QkpnqPQ8=;
	b=Ah0xKapXnRd0vz5t0gR/7e3qesUfRV0gtK2pJKRpkoZRoFa7laG0c8ylAUSAXLF5td8E
	 dNKhKnLFpwBjJ9g8Z4VAtj646HIh+nBy+xnNN9cEy5DTW7PulwTMx1aS9BMQFCkZaemqv
	 tn6MJLli91IFDdpPOWvehTSQ4blUMwlL/4kUccD7P0rfcoiHD1ChWxK3b3i71LUxbL5je
	 fDdVD5n0PeYmGX8IxVdaxqqOCY1Pt0YvqisKpyORU733NlWQXF12j1sA/kNoNFeYO5bAh
	 q31obd2C7F3UWSga8kXrhBeT1H7yPElewfXuRICkDipKkU3slTdwTXcwfWoMBIennkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noSlGY5X;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D4D606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 22:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noSlGY5X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077762; x=1827613762;
  h=date:from:to:cc:subject:message-id;
  bh=551OCvrRs5L0xn6trUBYKfAv4ZtOvqP7do5QkpnqPQ8=;
  b=noSlGY5X5JEXs0ybpyYOEiBEnVYpqZECyFvxceow0nCvvxRbA4Za2DLV
   MYaCoG74hRM8enQbht9CNvLxHkm5eB1r4t72BuIF35m921EU9beZl1G35
   lkQ28xKx7QDmL0/qoLrxf67IsxELZMcRlJdMLX45619Xjtsfb1UyZ9dKM
   HsfN//jxvO9h7l56BaDHSqh1rwxM96uRJhUNPQgUKMD0HL8MuH4QbCP2B
   ov4El/vqo8nEUhuG4zeWD4vdp88d2H8jUQ1tttGImwT8dOPkWd5ZMYGTk
   9MZWqh91MCg1KU+O/v2C7XzjIY76NB7J9YAnQVLIiLzfde81ssCXcLT3U
   A==;
X-CSE-ConnectionGUID: kLb2Xqo5SE6q3qsPfHkAGw==
X-CSE-MsgGUID: UD+1afMYTre9y1VOl5ZA8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814797"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814797"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:29:21 -0800
X-CSE-ConnectionGUID: n7eKl0kCRKqnWmQcKNZ5yg==
X-CSE-MsgGUID: SBLwXE+FR+OF64O+dfW+Fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13464531"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 14:29:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9s6-000000001Sd-1fiA;
	Mon, 30 Nov 2026 22:29:18 +0000
Date: Mon, 30 Nov 2026 23:28:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/ufs/host/ufs-amd-versal2.c:516:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261130232340.Um4dZPiH-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/ufs/host/ufs-amd-versal2.c:516:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
CC: "Martin K. Petersen" <martin.petersen@oracle.com>
CC: Ajay Neeli <ajay.neeli@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: 769b8b2ffded4cd880669edd83e2952efeeb27f7 scsi: ufs: amd-versal2: Add UFS support for AMD Versal Gen 2 SoC
date:   1 year, 1 month ago
:::::: branch date: 24 hours ago
:::::: commit date: 1 year, 1 month ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130232340.Um4dZPiH-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130232340.Um4dZPiH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769b8b2ffded ("scsi: ufs: amd-versal2: Add UFS support for AMD Versal Gen 2 SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130232340.Um4dZPiH-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/ufs/host/ufs-amd-versal2.c:516:9: sparse: warning: Initializer entry defined twice
   drivers/ufs/host/ufs-amd-versal2.c:520:9: sparse:   also defined here

vim +516 drivers/ufs/host/ufs-amd-versal2.c

769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  514  
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  515  static const struct of_device_id ufs_versal2_pltfm_match[] = {
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21 @516  	{
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  517  		.compatible = "amd,versal2-ufs",
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  518  		.data = &ufs_versal2_hba_vops,
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  519  	},
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  520  	{ },
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  521  };
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  522  MODULE_DEVICE_TABLE(of, ufs_versal2_pltfm_match);
769b8b2ffded4c Sai Krishna Potthuri 2025-10-21  523  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
