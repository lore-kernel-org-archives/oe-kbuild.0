Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183023;
	b=zbXP19aUWywgAXv7tfD67kkyHZ+I9VQaLayc34OO9Q3t8uQ2Y+tvdqtvDnvjBcmvQH2k
	 zFr1hjN5ShWGCUgJbhI53r7Jo+19fLxMjpOilLaAMRRD/fqGaqPmqgqzZLypZjHVSdG6b
	 m0E6kCuDwKDAYwCRcbPuI08y1UzuLwPncSJ631lQasIGhZdfEQjqZcF9+jlqp+W2gsFcw
	 cDrlrp/wOirOHSqLWqdnW7JFI6v67fRtbDved8QJ8Jyr2jRvh23Nm7tdWm2iY11jmLHGG
	 mtsFBb+8TfhZ2SEOc3odre/sNv8d/XIGelxnnb7KwOM7PpSTJce0LCmZRJEktZ6Nu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wDG+5PYXToB491DftDaJ7+lEsg8IwrHhUhu2r637GLQ=;
	b=13V56/U9NwIbw/5BP+y3/7jLSSSE60OnVF+U3l2abH0B4pafhgM5f0YbjCEIWQ5vIHyE
	 Z56CSvNlHWZ1lPabBGqWDNkfJxTkWQLR4/Rp/noMTVaIikYM3Bozqp9CY7tpU2eAQHjwY
	 eBIi9XOo57wKuKdvLbiVNx5sEUwPr/pvEXrSExiyKls7Eq8gU2JdhxXgHdBXxbwAAAo8w
	 TrTVSUw6IwPSNU52e7E+3GmYUEVlRSVpPl6+NRizfcTVCgTPy6hV3vP3PEtRUkz3NeG99
	 CRTX5LtL7lh7WE904Nzcj5aYKIYmFk5z2N3ibZZbRpcmJ7bjgMiXilekwNJkb9TUH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fap0vyqX;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72CD606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 03:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fap0vyqX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183021; x=1827719021;
  h=date:from:to:cc:subject:message-id;
  bh=wDG+5PYXToB491DftDaJ7+lEsg8IwrHhUhu2r637GLQ=;
  b=fap0vyqXu05hAYUQZyNcarW7Bpjjk31/4iPtD6nI5SpP7/DiOFSLuqKj
   zz3G8MC6a5x+sTQLVrc8ajaIoJqiEEUqkp6Luox5li6lSEOV7BOJ1ndrh
   7lMuYJcwuk2jqaT4on1FxHI98LIXw1Elm6xWFK8NCOVWMep1eUFpQuQHz
   8N6NMqY3iwsUfGtD6ckmtyJ3bLuC0REZFTTulsFXAr811fIFCiQcgKHlk
   HHYBdKldQ0HRxU1UJ+kUQ4qpDoazzpWUftQXmFQYW+CU2gL5KyqYmrZvD
   IPLuwXV2pjzgwE/GCGcyr5lT/CVgZD1sCUassmb5o5qySQiNUjkFu6wqw
   g==;
X-CSE-ConnectionGUID: hR2fnoecSSSuO5CWRXUf3w==
X-CSE-MsgGUID: dz4HNNpIRO6wAWQyFDXyQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5125826"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5125826"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:43:41 -0800
X-CSE-ConnectionGUID: Lxm9lF7CRuO0iXSt1ujViw==
X-CSE-MsgGUID: IIywlWGyQQW+OP2ubh9fbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13254521"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 19:43:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbFq-000000002j4-2wKg;
	Wed, 02 Dec 2026 03:43:38 +0000
Date: Wed, 02 Dec 2026 04:43:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [xilinx-xlnx:zynqmp/soc 13/13]
 drivers/firmware/xilinx/zynqmp-core.c:757:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202043928.gzV2jaCx-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/firmware/xilinx/zynqmp-core.c:757:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: git@amd.com
TO: Ronak Jain <ronak.jain@amd.com>
CC: Michal Simek <monstr@monstr.eu>
CC: Jay Buddhabhatti <jay.buddhabhatti@amd.com>

tree:   https://github.com/Xilinx/linux-xlnx zynqmp/soc
head:   bafc431c518cfb180906c53c12558bac700c67dd
commit: bafc431c518cfb180906c53c12558bac700c67dd [13/13] drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: arm64-randconfig-r2311-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202043928.gzV2jaCx-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202043928.gzV2jaCx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202043928.gzV2jaCx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/xilinx/zynqmp-core.c:757:9: sparse: warning: Initializer entry defined twice
   drivers/firmware/xilinx/zynqmp-core.c:758:9: sparse:   also defined here

vim +757 drivers/firmware/xilinx/zynqmp-core.c

bafc431c518cfb Ronak Jain 2026-11-27  753  
bafc431c518cfb Ronak Jain 2026-11-27  754  static const struct of_device_id zynqmp_firmware_of_match[] = {
bafc431c518cfb Ronak Jain 2026-11-27  755  	{.compatible = "xlnx,zynqmp-firmware", .data = &platform_fw_data_zynqmp},
bafc431c518cfb Ronak Jain 2026-11-27  756  	{.compatible = "xlnx,versal-firmware", .data = &platform_fw_data_versal},
bafc431c518cfb Ronak Jain 2026-11-27 @757  	{.compatible = "xlnx,versal-net-firmware", .data = &platform_fw_data_versal_net},
bafc431c518cfb Ronak Jain 2026-11-27  758  	{},
bafc431c518cfb Ronak Jain 2026-11-27  759  };
bafc431c518cfb Ronak Jain 2026-11-27  760  MODULE_DEVICE_TABLE(of, zynqmp_firmware_of_match);
bafc431c518cfb Ronak Jain 2026-11-27  761  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
