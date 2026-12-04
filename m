Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344775;
	b=XNV3EplKfeC3zw8NMPFKAiNKVHi6xwgeYbovQFvrq8BOJ4eHvFPGhmo/zUTFBUiSIOwk
	 cq9ULTmgpX2IkJrGzH11dcr4XlEpill9o/s84HJlaFXwvQpB+H2Fbx+ymA2GqPxWMRtOA
	 xNpffFngJVE69pGE5aEM9Ol8wngmPmAeFFIy/Zqodax4VJt5oSmBJhN9K1EdpzaS42He2
	 229ATjB6JRYdP6g40nxab5IPMMhoSZ57IHfpKXBowmDY4BHcNRGvWrXKF9ZPqtA4EBwag
	 rc2cr051n78UmR0OQjoVxPZuNPlRQoM+Ai1yU8gmVrV4dftBktByT/s4SZiFi6sgv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cvoiTtziclt2/kOUUgk1nfejeRWvKyE0xWytbeRWUjg=;
	b=Lcn+sLiKdFIHWhcTUF/v5V3EC2IBX+Of1n5h/uo+sqfU1OurvbL2Oeg377oWaI0TkM/X
	 Wz/UOSxmCE86DePsvLXH+vYHZqzsmbRh3kh2Xzm3LQXVdACo1Bn2bcWk/eOVvWRNTSVPp
	 HqIONsIEdc/03rV6XHtKpWhXlZITsu60JARdb7qBh9FgnyLxOwKC4pJtEFrftT+Ln/3BC
	 Em+l5JuBe7naEJ85zyeVZvosOnfu6C7myNpb9s9d8eWF4MU0UZqJb84PKeQWAkVMjbwQK
	 pPtEhtWOgOZPKR/Tz7O5ZpouyEqohltINsMIJtte0z/lfNyuRtIUI9jcoP/iTJg3nYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Om4HacFk;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664E4606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Om4HacFk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796344775; x=1827880775;
  h=date:from:to:cc:subject:message-id;
  bh=cvoiTtziclt2/kOUUgk1nfejeRWvKyE0xWytbeRWUjg=;
  b=Om4HacFk2N7vfH9ntAKrP/6qafaDPydTV3QZvOYMrd3FoO2htnX/WWxD
   RDpPXpMkd4i6QD2SFFPw4PwXp/HQyS2U+mw30pV16lL57SmL7/BGtqOpT
   ikgUa7T/o5If0U/HYTYVxm4/AraN5XhPH7tFqQtxKi9k8MAhfNUwdayF2
   0+3gpq2Wg4sYxuQTIaknSHMMS+vLmrgTRBx159YGD8ow/4CPDaGB7ISX7
   ZkjTTEJdcZ1BDNKLeaSyj/F4+FI59usOr2vhHzB6VTlW8goeKF4ItL2le
   VQAvyGxQK0pO0KaLM0zEzb4qukhUm4YNemCH6WnbrddzJrpQhbxQ/Ozxx
   w==;
X-CSE-ConnectionGUID: tjrtapMXSRmf4CppAdgQFg==
X-CSE-MsgGUID: NeSUyIPJT+eNpC9lIWwDEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5317486"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5317486"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:39:35 -0800
X-CSE-ConnectionGUID: yHw5yo37SqiGJRu/awIYZw==
X-CSE-MsgGUID: +b8b1r5gSleYzfZbOVbw9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13732016"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 16:39:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHKm-0000000045j-0Pdj;
	Fri, 04 Dec 2026 00:39:32 +0000
Date: Fri, 04 Dec 2026 01:38:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/scsi/mpt3sas/mpt3sas_hwmon.c:154:13: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204013343.6EoQNfrj-lkp@intel.com>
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
TO: Louis Sautier <sautier.louis@gmail.com>
CC: "Martin K. Petersen" <martin.petersen@oracle.com>
CC: Damien Le Moal <dlemoal@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 8cbaf7b1ab4dd9ced322b6ebf60b079cc3a3d8d2 scsi: mpt3sas: Add hwmon support
date:   5 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 5 months ago
config: alpha-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204013343.6EoQNfrj-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204013343.6EoQNfrj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8cbaf7b1ab4d ("scsi: mpt3sas: Add hwmon support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204013343.6EoQNfrj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/scsi/mpt3sas/mpt3sas_hwmon.c:154:13: sparse: sparse: Initializer entry defined twice
   drivers/scsi/mpt3sas/mpt3sas_hwmon.c:154:13: sparse:   also defined here

vim +154 drivers/scsi/mpt3sas/mpt3sas_hwmon.c

8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  119  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  120  /**
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  121   * mpt3sas_hwmon_register - register an hwmon device for the IOC
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  122   * @ioc: per adapter object
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  123   * Context: sleep.
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  124   *
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  125   * Succeeds without registering when no temperature sensors are present,
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  126   * so cards without thermal monitoring do not expose an empty hwmon node.
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  127   * Paired with mpt3sas_hwmon_unregister() from the driver's remove path.
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  128   *
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  129   * Return: 0 for success, non-zero for failure.
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  130   */
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  131  int mpt3sas_hwmon_register(struct MPT3SAS_ADAPTER *ioc)
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  132  {
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  133  	struct device *parent = &ioc->pdev->dev;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  134  	struct mpt3sas_hwmon *h;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  135  	struct device *hwdev;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  136  	Mpi2ConfigReply_t mpi_reply;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  137  	Mpi2IOUnitPage7_t page;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  138  	int r;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  139  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  140  	r = mpt3sas_config_get_iounit_pg7(ioc, &mpi_reply, &page);
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  141  	if (r)
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  142  		return r;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  143  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  144  	/*
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  145  	 * A page where both *TemperatureUnits are NOT_PRESENT covers
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  146  	 * two cases: cards that genuinely lack sensors, and firmware
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  147  	 * errors that left the page zero-filled (the accessor mirrors
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  148  	 * _config_request() behaviour). Either way: skip registration.
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  149  	 */
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  150  	if (page.IOCTemperatureUnits == MPI2_IOUNITPAGE7_IOC_TEMP_NOT_PRESENT &&
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  151  	    page.BoardTemperatureUnits == MPI2_IOUNITPAGE7_BOARD_TEMP_NOT_PRESENT)
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  152  		return 0;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  153  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01 @154  	h = kzalloc_obj(*h);
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  155  	if (!h)
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  156  		return -ENOMEM;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  157  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  158  	h->ioc = ioc;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  159  	h->ioc_present = page.IOCTemperatureUnits != MPI2_IOUNITPAGE7_IOC_TEMP_NOT_PRESENT;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  160  	h->board_present = page.BoardTemperatureUnits != MPI2_IOUNITPAGE7_BOARD_TEMP_NOT_PRESENT;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  161  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  162  	hwdev = hwmon_device_register_with_info(parent, "mpt3sas", h,
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  163  						&mpt3sas_hwmon_chip_info,
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  164  						NULL);
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  165  	if (IS_ERR(hwdev)) {
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  166  		kfree(h);
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  167  		return PTR_ERR(hwdev);
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  168  	}
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  169  
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  170  	h->hwmon_dev = hwdev;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  171  	ioc->hwmon = h;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  172  	return 0;
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  173  }
8cbaf7b1ab4dd9 Louis Sautier 2026-07-01  174  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
