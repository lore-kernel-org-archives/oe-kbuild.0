Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871870;
	b=WtXfVg6wHLkkWRYHoaGnXQIGY4tNiZoCYE8hBl3OcY5niQKI0x90PywQPEJmIOmKY2R/
	 qHPe7Q06o2Z5fC2Sllp0E08VUW34YeBWJZiggf2HAG/1muB/rkiax8T1LInG+zVqtM0yt
	 N5SPlpxpt4N47giuf4pepwN81bBNW9keo0aE1eNACe10CR/BrtqNm7/42s5BJ7oADWnxQ
	 +yPkdSU9mJNCFpa4fMthSCq3ZUfxbCGikidnzylyAgjfvV9ORufPWnV4S1AO6umrjWkU0
	 AJcr4sC+y8HrKR9knbrHQcw9toH+Cig2q/zaZvNjnPYAErNrxkV/CU/ohfDmnC1wX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871870;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NupK8jtR93mQ+cXyymnjcc7BHreZBthtEiXp5+dvqfY=;
	b=lNvvbKoM2h6F6lJDSRTB0FOfazBgSaqbcIzcjITlSpIVo4EE4aS6qHO6U40g1H7mEGc0
	 rbiUuKwcMMwFZPaxkxdczN/kdkzbiJUuwQxjOHRbT5izjTp1n6uez0FffaUI10UWi0/a8
	 eodNmMRXyZuBUws6p5+FSEJbrz32GZjzpvOI2aU6nOKn3PK90ZZgLOzxbcauhyjeB5CGD
	 mpmbd6Eb8/LP+l5IzgZPNYZAyixFp9p8XTgM2N18R+18cWtW3ypX284Ky9XfuWGs8imfd
	 v/WfROZqv3P9wNTK84Aaq6JsYxEnaYx4UqsnqFqM1gEVetknjmvsPYe5rjPYDRDGvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fsOMZJ46;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3905E606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 16:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3905E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fsOMZJ46
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871870; x=1829407870;
  h=date:from:to:cc:subject:message-id;
  bh=NupK8jtR93mQ+cXyymnjcc7BHreZBthtEiXp5+dvqfY=;
  b=fsOMZJ4642i/6eDuHJE6c8ntHZYnyXKrcvZq6Vkwzswj7TQfSKoHtybd
   YBtZyKZ37T4XZrmpvE3rJbTwYJJghl7UOlEf+4ssgxlU9CqV8bC3Y4Y68
   WY3ZiZNTLwt44pm3Xz3zwH3ETNyJ4BedHDJ+KN8R/Nfdsp/VIRbZEz7x7
   ZVoUMPMwPufLk4MrRpbvVlda8hmwyXNgVK9b5BsavTmL+gciqP0N0b/yX
   KaATGcET0h4YOb78papjPUVNARP20qHe5ukTrYStod5ZutJfvFTuxERCI
   gTxcozL5VOXBxLLfI4C2JyV+8erJ00d6xnkJ5wNN5OuzrlfPTkCzuZpDk
   w==;
X-CSE-ConnectionGUID: msZfI7ixRyKcF3+pv4yJlQ==
X-CSE-MsgGUID: stYc6kE/SJqXGK2u1T3j1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6930025"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6930025"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:51:09 -0800
X-CSE-ConnectionGUID: PNZLpragQMesH91XeLRZig==
X-CSE-MsgGUID: /njtDxGkTqGPXcoo8RJc3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18556055"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 08:51:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfgbI-000000000S3-3ShU;
	Mon, 21 Dec 2026 16:51:04 +0000
Date: Mon, 21 Dec 2026 17:51:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android14-5.15 1/1]
 drivers/pci/endpoint/functions/pci-epf-vntb.c:1316 epf_ntb_bind() warn:
 missing error code 'ret'
Message-ID: <20261221175103.sjBJvSjX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   e685717503b81a558df76453bf20a225257df7ee
commit: e2b6ef72b7aea9d7d480d2df499bcd1c93247abb [1/1] PCI: endpoint: Support NTB transfer between RC and EP
:::::: branch date: 7 hours ago
:::::: commit date: 2 years, 9 months ago
config: i386-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221175103.sjBJvSjX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221175103.sjBJvSjX-lkp@intel.com/

smatch warnings:
drivers/pci/endpoint/functions/pci-epf-vntb.c:1316 epf_ntb_bind() warn: missing error code 'ret'

vim +/ret +1316 drivers/pci/endpoint/functions/pci-epf-vntb.c

e2b6ef72b7aea9d Frank Li 2022-02-22  1269  
e2b6ef72b7aea9d Frank Li 2022-02-22  1270  /**
e2b6ef72b7aea9d Frank Li 2022-02-22  1271   * epf_ntb_bind() - Initialize endpoint controller to provide NTB functionality
e2b6ef72b7aea9d Frank Li 2022-02-22  1272   * @epf: NTB endpoint function device
e2b6ef72b7aea9d Frank Li 2022-02-22  1273   *
e2b6ef72b7aea9d Frank Li 2022-02-22  1274   * Initialize both the endpoint controllers associated with NTB function device.
e2b6ef72b7aea9d Frank Li 2022-02-22  1275   * Invoked when a primary interface or secondary interface is bound to EPC
e2b6ef72b7aea9d Frank Li 2022-02-22  1276   * device. This function will succeed only when EPC is bound to both the
e2b6ef72b7aea9d Frank Li 2022-02-22  1277   * interfaces.
e2b6ef72b7aea9d Frank Li 2022-02-22  1278   */
e2b6ef72b7aea9d Frank Li 2022-02-22  1279  static int epf_ntb_bind(struct pci_epf *epf)
e2b6ef72b7aea9d Frank Li 2022-02-22  1280  {
e2b6ef72b7aea9d Frank Li 2022-02-22  1281  	struct epf_ntb *ntb = epf_get_drvdata(epf);
e2b6ef72b7aea9d Frank Li 2022-02-22  1282  	struct device *dev = &epf->dev;
e2b6ef72b7aea9d Frank Li 2022-02-22  1283  	int ret;
e2b6ef72b7aea9d Frank Li 2022-02-22  1284  
e2b6ef72b7aea9d Frank Li 2022-02-22  1285  	if (!epf->epc) {
e2b6ef72b7aea9d Frank Li 2022-02-22  1286  		dev_dbg(dev, "PRIMARY EPC interface not yet bound\n");
e2b6ef72b7aea9d Frank Li 2022-02-22  1287  		return 0;
e2b6ef72b7aea9d Frank Li 2022-02-22  1288  	}
e2b6ef72b7aea9d Frank Li 2022-02-22  1289  
e2b6ef72b7aea9d Frank Li 2022-02-22  1290  	ret = epf_ntb_init_epc_bar(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1291  	if (ret) {
e2b6ef72b7aea9d Frank Li 2022-02-22  1292  		dev_err(dev, "Failed to create NTB EPC\n");
e2b6ef72b7aea9d Frank Li 2022-02-22  1293  		goto err_bar_init;
e2b6ef72b7aea9d Frank Li 2022-02-22  1294  	}
e2b6ef72b7aea9d Frank Li 2022-02-22  1295  
e2b6ef72b7aea9d Frank Li 2022-02-22  1296  	ret = epf_ntb_config_spad_bar_alloc(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1297  	if (ret) {
e2b6ef72b7aea9d Frank Li 2022-02-22  1298  		dev_err(dev, "Failed to allocate BAR memory\n");
e2b6ef72b7aea9d Frank Li 2022-02-22  1299  		goto err_bar_alloc;
e2b6ef72b7aea9d Frank Li 2022-02-22  1300  	}
e2b6ef72b7aea9d Frank Li 2022-02-22  1301  
e2b6ef72b7aea9d Frank Li 2022-02-22  1302  	ret = epf_ntb_epc_init(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1303  	if (ret) {
e2b6ef72b7aea9d Frank Li 2022-02-22  1304  		dev_err(dev, "Failed to initialize EPC\n");
e2b6ef72b7aea9d Frank Li 2022-02-22  1305  		goto err_bar_alloc;
e2b6ef72b7aea9d Frank Li 2022-02-22  1306  	}
e2b6ef72b7aea9d Frank Li 2022-02-22  1307  
e2b6ef72b7aea9d Frank Li 2022-02-22  1308  	epf_set_drvdata(epf, ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1309  
e2b6ef72b7aea9d Frank Li 2022-02-22  1310  	pci_space[0] = (ntb->vntb_pid << 16) | ntb->vntb_vid;
e2b6ef72b7aea9d Frank Li 2022-02-22  1311  	pci_vntb_table[0].vendor = ntb->vntb_vid;
e2b6ef72b7aea9d Frank Li 2022-02-22  1312  	pci_vntb_table[0].device = ntb->vntb_pid;
e2b6ef72b7aea9d Frank Li 2022-02-22  1313  
e2b6ef72b7aea9d Frank Li 2022-02-22  1314  	if (pci_register_driver(&vntb_pci_driver)) {
e2b6ef72b7aea9d Frank Li 2022-02-22  1315  		dev_err(dev, "failure register vntb pci driver\n");
e2b6ef72b7aea9d Frank Li 2022-02-22 @1316  		goto err_bar_alloc;
e2b6ef72b7aea9d Frank Li 2022-02-22  1317  	}
e2b6ef72b7aea9d Frank Li 2022-02-22  1318  
e2b6ef72b7aea9d Frank Li 2022-02-22  1319  	vpci_scan_bus(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1320  
e2b6ef72b7aea9d Frank Li 2022-02-22  1321  	return 0;
e2b6ef72b7aea9d Frank Li 2022-02-22  1322  
e2b6ef72b7aea9d Frank Li 2022-02-22  1323  err_bar_alloc:
e2b6ef72b7aea9d Frank Li 2022-02-22  1324  	epf_ntb_config_spad_bar_free(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1325  
e2b6ef72b7aea9d Frank Li 2022-02-22  1326  err_bar_init:
e2b6ef72b7aea9d Frank Li 2022-02-22  1327  	epf_ntb_epc_destroy(ntb);
e2b6ef72b7aea9d Frank Li 2022-02-22  1328  
e2b6ef72b7aea9d Frank Li 2022-02-22  1329  	return ret;
e2b6ef72b7aea9d Frank Li 2022-02-22  1330  }
e2b6ef72b7aea9d Frank Li 2022-02-22  1331  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
