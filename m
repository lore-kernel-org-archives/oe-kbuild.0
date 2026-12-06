Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584511;
	b=uGMwr4NmcttBuVrMNJLOqGCc/BGeFLu4bwfkGVNpuki5BF6SA3Rg4kMulbUYKhuC85aY
	 3L2rMamdxFzqdoxAIJRTHNM7yj3GuYsvK11onmgoVMDI4W1/7fX/jjIi5ATIG0R5zpTsy
	 kdWvblA1dAOSS78IGFeVw4oocIP5hADmjnzIYBprfo7xnukTRq87QbuJrQDyemaladbmb
	 lInc88RNSEELYTxQa1eL3Y+s9fUKXxuRGFErHdeSFAZKfobRu+94gXpgiJ+RqmyqRLziD
	 6IdKvEpB81GkydXqn65Es/si/CS29uqNbFX27/AOwxHCcnaUKs2WsOAv70AVDpEmpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584511;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fMTV41O7VmiiY9evxHBuEt/vHu51NC6vSOWJei8wDq4=;
	b=xUY3pgVY60jSVTAYfy+RQRThatP8ahkVt1x2O4MJK78NUGauJqMnjbR7GCdkgFDlCT1j
	 DfrmBMzl51Q5KpGKwskikArn2ZcOEpos7xO6J8usQJJZRhvSNzWXCKMCt+FRNUWH7vVRF
	 WD67DxwFXYgVCGDR4Htcj23X4fjQDtL3uxX/ehv8LUaXuvHtGnTHmScxm3dUc+s7XmEHE
	 8cFXG3OHaNSiZVhI1wVedgiGQgMf+Qm8aYCBtbtRPzGzpbSbQi6Py4rj2qQDj1owfvF3/
	 P1ZJaHEaeF4XBfi22/zNtibzDUf1z8V6Vh4CUAULmSmkimiRoWW/BaUeJLZUVIQnGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CgM0AlQZ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A652606A321
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 19:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A652606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CgM0AlQZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796584510; x=1828120510;
  h=date:from:to:cc:subject:message-id;
  bh=fMTV41O7VmiiY9evxHBuEt/vHu51NC6vSOWJei8wDq4=;
  b=CgM0AlQZWZ2ng/5RBlu6ALT6nzR++Q+SA+WC28NqPDKw/4cOSMhMlaRI
   HJfLXoIpCAlI5Qc+b/FG6gIqFh+AQSyPI78CUeMIGuxg6FUo4sbWPfJeI
   7oVkBA1YbtzIOZovMk3blQMJzqF/nIYVOH+VY8ipucESQtN3wwIkr3A5L
   H5hxu2p+g44df+7cT1Y8OVLoW7NkzxMo6qtTIcJ7JRqsFC5PGSCdoPuIj
   CpFCq4QMo+lRmAaA2kn/ytDMA6Hw68PNlFRTDdOS5c5tE+jiDOY82ArVR
   cVr+Hod86H0mXtMM3z+h+FG+5eh3WCo+PXs4gD+PqNHv9h90JNkciI9Xv
   Q==;
X-CSE-ConnectionGUID: 4m80duiYQPSQHiOWTaZWpA==
X-CSE-MsgGUID: yYzaY+cZQkOlz7JCKB/0vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503090"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503090"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 11:15:09 -0800
X-CSE-ConnectionGUID: Xau93J1ET3GYJrqv78WMMQ==
X-CSE-MsgGUID: mxVkFz1hQRacQTRBD/uUYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14337758"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 06 Dec 2026 11:15:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaHhQ-0000000055u-1bKr;
	Sun, 06 Dec 2026 19:15:04 +0000
Date: Sun, 06 Dec 2026 20:14:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/pci/endpoint/functions/pci-epf-test.c:769:7-27:
 WARNING: Threaded IRQ with no primary handler requested without IRQF_ONESHOT
 (unless it is nested IRQ)
Message-ID: <20261206201136.2MRYF1Zk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Koichiro Den <den@valinux.co.jp>
CC: Bjorn Helgaas <helgaas@kernel.org>
CC: Manivannan Sadhasivam <mani@kernel.org>
CC: Frank Li <Frank.Li@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   55b53566aca7ffffa2b0447ffc02e6b1dabca634
commit: 8fda2dd209d34396cf49504e2c8dd55d182b14bc PCI: endpoint: pci-epf-test: Reuse pre-exposed doorbell targets
date:   7 months ago
:::::: branch date: 62 minutes ago
:::::: commit date: 7 months ago
config: microblaze-randconfig-r2108-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206201136.2MRYF1Zk-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 9.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8fda2dd209d3 ("PCI: endpoint: pci-epf-test: Reuse pre-exposed doorbell targets")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206201136.2MRYF1Zk-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/pci/endpoint/functions/pci-epf-test.c:769:7-27: WARNING: Threaded IRQ with no primary handler requested without IRQF_ONESHOT (unless it is nested IRQ)

vim +769 drivers/pci/endpoint/functions/pci-epf-test.c

eff0c286aa9162 Frank Li                  2025-07-10  731  
eff0c286aa9162 Frank Li                  2025-07-10  732  static void pci_epf_test_enable_doorbell(struct pci_epf_test *epf_test,
eff0c286aa9162 Frank Li                  2025-07-10  733  					 struct pci_epf_test_reg *reg)
eff0c286aa9162 Frank Li                  2025-07-10  734  {
eff0c286aa9162 Frank Li                  2025-07-10  735  	u32 status = le32_to_cpu(reg->status);
eff0c286aa9162 Frank Li                  2025-07-10  736  	struct pci_epf *epf = epf_test->epf;
8fda2dd209d343 Koichiro Den              2026-04-14  737  	struct pci_epf_doorbell_msg *db;
eff0c286aa9162 Frank Li                  2025-07-10  738  	struct pci_epc *epc = epf->epc;
8fda2dd209d343 Koichiro Den              2026-04-14  739  	unsigned long irq_flags;
eff0c286aa9162 Frank Li                  2025-07-10  740  	struct msi_msg *msg;
eff0c286aa9162 Frank Li                  2025-07-10  741  	enum pci_barno bar;
eff0c286aa9162 Frank Li                  2025-07-10  742  	size_t offset;
eff0c286aa9162 Frank Li                  2025-07-10  743  	int ret;
eff0c286aa9162 Frank Li                  2025-07-10  744  
eff0c286aa9162 Frank Li                  2025-07-10  745  	ret = pci_epf_alloc_doorbell(epf, 1);
eff0c286aa9162 Frank Li                  2025-07-10  746  	if (ret)
eff0c286aa9162 Frank Li                  2025-07-10  747  		goto set_status_err;
eff0c286aa9162 Frank Li                  2025-07-10  748  
8fda2dd209d343 Koichiro Den              2026-04-14  749  	db = &epf->db_msg[0];
8fda2dd209d343 Koichiro Den              2026-04-14  750  	msg = &db->msg;
8fda2dd209d343 Koichiro Den              2026-04-14  751  	epf_test->db_bar_programmed = false;
8fda2dd209d343 Koichiro Den              2026-04-14  752  
8fda2dd209d343 Koichiro Den              2026-04-14  753  	if (db->bar != NO_BAR) {
8fda2dd209d343 Koichiro Den              2026-04-14  754  		/*
8fda2dd209d343 Koichiro Den              2026-04-14  755  		 * The doorbell target is already exposed via a platform-owned
8fda2dd209d343 Koichiro Den              2026-04-14  756  		 * fixed BAR
8fda2dd209d343 Koichiro Den              2026-04-14  757  		 */
8fda2dd209d343 Koichiro Den              2026-04-14  758  		bar = db->bar;
8fda2dd209d343 Koichiro Den              2026-04-14  759  		offset = db->offset;
8fda2dd209d343 Koichiro Den              2026-04-14  760  	} else {
8fda2dd209d343 Koichiro Den              2026-04-14  761  		bar = pci_epc_get_next_free_bar(epf_test->epc_features,
8fda2dd209d343 Koichiro Den              2026-04-14  762  						epf_test->test_reg_bar + 1);
eff0c286aa9162 Frank Li                  2025-07-10  763  		if (bar < BAR_0)
eff0c286aa9162 Frank Li                  2025-07-10  764  			goto err_doorbell_cleanup;
8fda2dd209d343 Koichiro Den              2026-04-14  765  	}
8fda2dd209d343 Koichiro Den              2026-04-14  766  
8fda2dd209d343 Koichiro Den              2026-04-14  767  	irq_flags = epf->db_msg[0].irq_flags | IRQF_ONESHOT;
eff0c286aa9162 Frank Li                  2025-07-10  768  
25423cda145f9e Bhanu Seshu Kumar Valluri 2025-10-14 @769  	ret = request_threaded_irq(epf->db_msg[0].virq, NULL,
8fda2dd209d343 Koichiro Den              2026-04-14  770  				   pci_epf_test_doorbell_handler, irq_flags,
eff0c286aa9162 Frank Li                  2025-07-10  771  				   "pci-ep-test-doorbell", epf_test);
eff0c286aa9162 Frank Li                  2025-07-10  772  	if (ret) {
eff0c286aa9162 Frank Li                  2025-07-10  773  		dev_err(&epf->dev,
eff0c286aa9162 Frank Li                  2025-07-10  774  			"Failed to request doorbell IRQ: %d\n",
eff0c286aa9162 Frank Li                  2025-07-10  775  			epf->db_msg[0].virq);
eff0c286aa9162 Frank Li                  2025-07-10  776  		goto err_doorbell_cleanup;
eff0c286aa9162 Frank Li                  2025-07-10  777  	}
eff0c286aa9162 Frank Li                  2025-07-10  778  
eff0c286aa9162 Frank Li                  2025-07-10  779  	reg->doorbell_data = cpu_to_le32(msg->data);
eff0c286aa9162 Frank Li                  2025-07-10  780  	reg->doorbell_bar = cpu_to_le32(bar);
eff0c286aa9162 Frank Li                  2025-07-10  781  
8fda2dd209d343 Koichiro Den              2026-04-14  782  	if (db->bar == NO_BAR) {
8fda2dd209d343 Koichiro Den              2026-04-14  783  		ret = pci_epf_align_inbound_addr(epf, bar,
8fda2dd209d343 Koichiro Den              2026-04-14  784  						 ((u64)msg->address_hi << 32) |
8fda2dd209d343 Koichiro Den              2026-04-14  785  						 msg->address_lo,
8fda2dd209d343 Koichiro Den              2026-04-14  786  						 &epf_test->db_bar.phys_addr,
8fda2dd209d343 Koichiro Den              2026-04-14  787  						 &offset);
eff0c286aa9162 Frank Li                  2025-07-10  788  
eff0c286aa9162 Frank Li                  2025-07-10  789  		if (ret)
e81fa70179aac6 Koichiro Den              2026-02-17  790  			goto err_free_irq;
8fda2dd209d343 Koichiro Den              2026-04-14  791  	}
eff0c286aa9162 Frank Li                  2025-07-10  792  
eff0c286aa9162 Frank Li                  2025-07-10  793  	reg->doorbell_offset = cpu_to_le32(offset);
eff0c286aa9162 Frank Li                  2025-07-10  794  
8fda2dd209d343 Koichiro Den              2026-04-14  795  	if (db->bar == NO_BAR) {
eff0c286aa9162 Frank Li                  2025-07-10  796  		epf_test->db_bar.barno = bar;
eff0c286aa9162 Frank Li                  2025-07-10  797  		epf_test->db_bar.size = epf->bar[bar].size;
eff0c286aa9162 Frank Li                  2025-07-10  798  		epf_test->db_bar.flags = epf->bar[bar].flags;
eff0c286aa9162 Frank Li                  2025-07-10  799  
eff0c286aa9162 Frank Li                  2025-07-10  800  		ret = pci_epc_set_bar(epc, epf->func_no, epf->vfunc_no, &epf_test->db_bar);
eff0c286aa9162 Frank Li                  2025-07-10  801  		if (ret)
e81fa70179aac6 Koichiro Den              2026-02-17  802  			goto err_free_irq;
eff0c286aa9162 Frank Li                  2025-07-10  803  
8fda2dd209d343 Koichiro Den              2026-04-14  804  		epf_test->db_bar_programmed = true;
8fda2dd209d343 Koichiro Den              2026-04-14  805  	}
8fda2dd209d343 Koichiro Den              2026-04-14  806  
eff0c286aa9162 Frank Li                  2025-07-10  807  	status |= STATUS_DOORBELL_ENABLE_SUCCESS;
eff0c286aa9162 Frank Li                  2025-07-10  808  	reg->status = cpu_to_le32(status);
eff0c286aa9162 Frank Li                  2025-07-10  809  	return;
eff0c286aa9162 Frank Li                  2025-07-10  810  
e81fa70179aac6 Koichiro Den              2026-02-17  811  err_free_irq:
e81fa70179aac6 Koichiro Den              2026-02-17  812  	free_irq(epf->db_msg[0].virq, epf_test);
eff0c286aa9162 Frank Li                  2025-07-10  813  err_doorbell_cleanup:
eff0c286aa9162 Frank Li                  2025-07-10  814  	pci_epf_test_doorbell_cleanup(epf_test);
eff0c286aa9162 Frank Li                  2025-07-10  815  set_status_err:
eff0c286aa9162 Frank Li                  2025-07-10  816  	status |= STATUS_DOORBELL_ENABLE_FAIL;
eff0c286aa9162 Frank Li                  2025-07-10  817  	reg->status = cpu_to_le32(status);
eff0c286aa9162 Frank Li                  2025-07-10  818  }
eff0c286aa9162 Frank Li                  2025-07-10  819  

:::::: The code at line 769 was first introduced by commit
:::::: 25423cda145f9ed6ee4a72d9f2603ac2a4685e74 PCI: endpoint: pci-epf-test: Fix sleeping function being called from atomic context

:::::: TO: Bhanu Seshu Kumar Valluri <bhanuseshukumar@gmail.com>
:::::: CC: Manivannan Sadhasivam <mani@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
