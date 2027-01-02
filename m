Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860843;
	b=qRhFYeKRK78FKt+QJZhDYvmUFdd62O2x4RvyFqitsIlcVc0Y7AiMj0M+T76kbyXg7tuQ
	 nlSAkkSxMBXH6gcSXmSQqZ5hsYe4J3csimpTmo1xTrsjfOIcV/tqrM25Pm8ZKfVlHgqmt
	 OH2mpjNdIKfW5wPlnGALC2uCMAaqBSNLtqgdmWa1kU+33ptGQCDsJg9kRQp3UbnIS7U/V
	 T3PqTS3BkGfZY2E1MQD7Pl9IxGfpeqO91JCz6sIlTcL/Y5Iho2DENbl+x2Yl5OrvYwhw5
	 vZqaN8RjhXnFAGLoCn3Jt2OXuX9Fw3eVSL+eREQ0zd/AF3LWSEa+YQAKRCaqW0oR1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7N47pU36AVI08KQIsDbWX8j6nRoKfLue6y9KOh8yOr8=;
	b=EFAQ1GD88ScqPSrf2HiA8mi1O8Oc/hYhGJx76YPLPIV0MEH9WZezq9vgEZvnltFUxqAh
	 U8mFClxEnBeqt63ucRVhV2m2m5IkYfp1Se7fd7pI4xJVx6MKv1HG8c78N6Ao8uzv0/Ya7
	 S9Nm/P7zIGIJEi1NlCzBz/PG47geO453swCFBFF30Q+D/bAPnb492xabL+5jHzEx4PGAV
	 wPvtc+MhwIBLrjcInNG6Z0pXVBPSJjNJJU8LGIksbcCTK2ApIBCHIf36aWw7n2ojTWrCB
	 RRrOcoXbRw9wf4BRGMAqLQJ9KfSm7ir2U5KG5PDIaRyNVaz+kD3ypiv+1/hpnIieSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BB63rWga;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE40606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 03:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BB63rWga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798860843; x=1830396843;
  h=date:from:to:cc:subject:message-id;
  bh=7N47pU36AVI08KQIsDbWX8j6nRoKfLue6y9KOh8yOr8=;
  b=BB63rWgaigOu3dG4XkbwTE9mkBDkfUXI7shi2cTZcCIPdOBDbrYRAP88
   KutK7ITkxkgPNGNhL96bBOV/gfZxzOUk96PD77CAH4KS2iQ6lQ7MwpDaM
   nrsOdr7AZwHlqNcDm6NiqPgWMbEs9UJzsnniUJ7YvhbmEC1vrWrNqQSPK
   IPXfzHR29xsnliKBlYPF4ygPA4vvq3WiPksRno5+spNZ6nw6A/2zyljgT
   CbUEBAwkNDKaaW7BmZNDVzrPIntOJUl9HQLEaMu0Q4awcb1Z8Z0VZqRDn
   aGdIDhLvgwkJhyZyQ61rU8uL6cI93Iq42KuffUS+LYyDQhNwFPaS5wCUC
   A==;
X-CSE-ConnectionGUID: dMJh8WXKSa2m2lrq8qCtgA==
X-CSE-MsgGUID: NrVoHabIRIWuBVODHnGtDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7614343"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7614343"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:34:03 -0800
X-CSE-ConnectionGUID: grOEns0cS42j6KWAnUlB7g==
X-CSE-MsgGUID: Zn1Z4C7RQY6bZDWJVjVKfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21490958"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 01 Jan 2027 19:34:01 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjpsV-0000000018B-2eXC;
	Sat, 02 Jan 2027 03:33:59 +0000
Date: Sat, 02 Jan 2027 04:33:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-w-bpi-r2-4.14:pr/239]
 drivers/net/ethernet/sfc/efx_cxl.c:77:undefined reference to
 `devm_cxl_probe_mem'
Message-ID: <20270102042847.wXkWu1kh-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Frank Wunderlich <frank-w@public-files.de>

Hi Alejandro,

FYI, the error/warning still remains.

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: 0418860ef2ca8ab4e696ce3913fd76660c881c0e sfc: obtain and map cxl range using devm_cxl_probe_mem
date:   6 months ago
:::::: branch date: 2 days ago
:::::: commit date: 6 months ago
config: x86_64-randconfig-2101-20270101 (https://download.01.org/0day-ci/archive/20270102/20270102042847.wXkWu1kh-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102042847.wXkWu1kh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0418860ef2ca ("sfc: obtain and map cxl range using devm_cxl_probe_mem")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102042847.wXkWu1kh-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: vmlinux.o: in function `efx_cxl_init':
>> drivers/net/ethernet/sfc/efx_cxl.c:77:(.text+0x1b7f539): undefined reference to `devm_cxl_probe_mem'


vim +77 drivers/net/ethernet/sfc/efx_cxl.c

a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  16  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  17  int efx_cxl_init(struct efx_probe_data *probe_data)
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  18  {
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  19  	struct efx_nic *efx = &probe_data->efx;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  20  	struct pci_dev *pci_dev = efx->pci_dev;
0418860ef2ca8ab Alejandro Lucero 2026-06-30  21  	struct range cxl_pio_range;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  22  	struct efx_cxl *cxl;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  23  	u16 dvsec;
08699796dabf6f6 Alejandro Lucero 2026-06-30  24  	int rc;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  25  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  26  	/* Is the device configured with and using CXL? */
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  27  	if (!pcie_is_cxl(pci_dev))
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  28  		return 0;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  29  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  30  	dvsec = pci_find_dvsec_capability(pci_dev, PCI_VENDOR_ID_CXL,
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  31  					  PCI_DVSEC_CXL_DEVICE);
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  32  	if (!dvsec) {
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  33  		pci_info(pci_dev, "CXL_DVSEC_PCIE_DEVICE capability not found\n");
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  34  		return 0;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  35  	}
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  36  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  37  	pci_dbg(pci_dev, "CXL_DVSEC_PCIE_DEVICE capability found\n");
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  38  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  39  	/* Create a cxl_dev_state embedded in the cxl struct using cxl core api
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  40  	 * specifying no mbox available.
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  41  	 */
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  42  	cxl = devm_cxl_dev_state_create(&pci_dev->dev, CXL_DEVTYPE_DEVMEM,
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  43  					pci_get_dsn(pci_dev), dvsec,
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  44  					struct efx_cxl, cxlds, false);
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  45  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  46  	if (!cxl)
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  47  		return -ENOMEM;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  48  
08699796dabf6f6 Alejandro Lucero 2026-06-30  49  	rc = cxl_pci_setup_regs(pci_dev, CXL_REGLOC_RBI_COMPONENT,
08699796dabf6f6 Alejandro Lucero 2026-06-30  50  				&cxl->cxlds.reg_map);
08699796dabf6f6 Alejandro Lucero 2026-06-30  51  	if (rc) {
08699796dabf6f6 Alejandro Lucero 2026-06-30  52  		pci_err(pci_dev, "No component registers\n");
08699796dabf6f6 Alejandro Lucero 2026-06-30  53  		return rc;
08699796dabf6f6 Alejandro Lucero 2026-06-30  54  	}
08699796dabf6f6 Alejandro Lucero 2026-06-30  55  
08699796dabf6f6 Alejandro Lucero 2026-06-30  56  	if (!cxl->cxlds.reg_map.component_map.hdm_decoder.valid) {
08699796dabf6f6 Alejandro Lucero 2026-06-30  57  		pci_err(pci_dev, "Expected HDM component register not found\n");
08699796dabf6f6 Alejandro Lucero 2026-06-30  58  		return -ENODEV;
08699796dabf6f6 Alejandro Lucero 2026-06-30  59  	}
08699796dabf6f6 Alejandro Lucero 2026-06-30  60  
08699796dabf6f6 Alejandro Lucero 2026-06-30  61  	if (!cxl->cxlds.reg_map.component_map.ras.valid) {
08699796dabf6f6 Alejandro Lucero 2026-06-30  62  		pci_err(pci_dev, "Expected RAS component register not found\n");
08699796dabf6f6 Alejandro Lucero 2026-06-30  63  		return -ENODEV;
08699796dabf6f6 Alejandro Lucero 2026-06-30  64  	}
08699796dabf6f6 Alejandro Lucero 2026-06-30  65  
08699796dabf6f6 Alejandro Lucero 2026-06-30  66  	/* Set media ready explicitly as there are neither mailbox for checking
08699796dabf6f6 Alejandro Lucero 2026-06-30  67  	 * this state nor the CXL register involved, both not mandatory for
08699796dabf6f6 Alejandro Lucero 2026-06-30  68  	 * type2.
08699796dabf6f6 Alejandro Lucero 2026-06-30  69  	 */
08699796dabf6f6 Alejandro Lucero 2026-06-30  70  	cxl->cxlds.media_ready = true;
08699796dabf6f6 Alejandro Lucero 2026-06-30  71  
230284c1b1654d9 Alejandro Lucero 2026-06-30  72  	if (cxl_set_capacity(&cxl->cxlds, EFX_CTPIO_BUFFER_SIZE)) {
230284c1b1654d9 Alejandro Lucero 2026-06-30  73  		pci_err(pci_dev, "dpa capacity setup failed\n");
230284c1b1654d9 Alejandro Lucero 2026-06-30  74  		return -ENODEV;
230284c1b1654d9 Alejandro Lucero 2026-06-30  75  	}
230284c1b1654d9 Alejandro Lucero 2026-06-30  76  
0418860ef2ca8ab Alejandro Lucero 2026-06-30 @77  	cxl->cxlmd = devm_cxl_probe_mem(&cxl->cxlds, &cxl_pio_range);
0418860ef2ca8ab Alejandro Lucero 2026-06-30  78  	if (IS_ERR(cxl->cxlmd)) {
0418860ef2ca8ab Alejandro Lucero 2026-06-30  79  		pci_err(pci_dev, "CXL accel memdev creation failed\n");
0418860ef2ca8ab Alejandro Lucero 2026-06-30  80  		return PTR_ERR(cxl->cxlmd);
0418860ef2ca8ab Alejandro Lucero 2026-06-30  81  	}
0418860ef2ca8ab Alejandro Lucero 2026-06-30  82  
0418860ef2ca8ab Alejandro Lucero 2026-06-30  83  	cxl->ctpio_cxl = ioremap_wc(cxl_pio_range.start,
0418860ef2ca8ab Alejandro Lucero 2026-06-30  84  				    range_len(&cxl_pio_range));
0418860ef2ca8ab Alejandro Lucero 2026-06-30  85  	if (!cxl->ctpio_cxl) {
0418860ef2ca8ab Alejandro Lucero 2026-06-30  86  		pci_err(pci_dev, "CXL ioremap region (%pra) failed\n",
0418860ef2ca8ab Alejandro Lucero 2026-06-30  87  			&cxl_pio_range);
0418860ef2ca8ab Alejandro Lucero 2026-06-30  88  		return -ENOMEM;
0418860ef2ca8ab Alejandro Lucero 2026-06-30  89  	}
0418860ef2ca8ab Alejandro Lucero 2026-06-30  90  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  91  	probe_data->cxl = cxl;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  92  
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  93  	return 0;
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  94  }
a3fc56b12e3acc0 Alejandro Lucero 2026-06-30  95  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
