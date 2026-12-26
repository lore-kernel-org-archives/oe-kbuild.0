Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280839;
	b=YbV7khUbpKyjV5Sb2ImmuYaQ9hv5/tTx+EJBbVQiZ0teNydNPPo+O/60ye8c2zYHS2uI
	 D9bOLP/kDds/0Xsy9xadtIftKEfHio/USPi2FGAyJvbjEm7/ZtKl8L84dJVR6LgF70FlC
	 eqnr/kTMkE6D1eN1ZKO/J0YePwTKp7+3uJNWFw+r3B0AGXiyZtruQj8usPDB8mWvoWtZK
	 kUdhgUJvsjb0pqsL4rmBfqXGT317gUfpsBJX+EPGDgWinbbDTXpUR1vghniYLVADMi6d4
	 yzUZ2JaGLUBUO/e1fsKEf+qm2IVsHEHwH8oajmImgWIk8g3V+VSZFA8okqcDcKGn5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=mfKm1sAl0myIPRp8905eFxjsPeFBPY+VGFhCih1olBM=;
	b=Yplu+7j5RwdWJmFnf1Agx8cVYvuu5LppzpokyWKhlQkLC2/hlC4tfoenMgO/X7Mvb3sY
	 gCk9Y+y9Z2ISWDiC+t6rXiZWHrKOMrlfebs/EIUrvzerTtMXIcMxBra3x+IrWuf1KSOC4
	 6N9gHFLLxMX4XZA/AGO+9aZYAqZe3i/CdJf6I2NEPXdbcBkTisaGckuB6URhJoKQ/bHoH
	 V41Zq1MjbJOT9ZUZpa+gL37RFV3ZzzT09NFL2pr6FwrzhylAGOCX4LHQWEU/Guz/zdCMx
	 ZlbmSjITgo76aE3AxDs0pkKusQGSa5U+MM7eyPW8dTncbNkXNW8LIJwqgBr8gNzeuGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVUo8V+y;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E504606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 10:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E504606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVUo8V+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798280840; x=1829816840;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=mTPjlztXck4691mIjrZ7ZqkPVNb9H/kYsx1NuevxSNI=;
  b=BVUo8V+y6lRnA/0bbCbTTkT/YpMMUlVXslvsZErcSUb+4JiGfA4E9tFK
   OCIxnSBhLeYrAORRQ0QWdp0jhOyl2FzIGKFD4KbGiITj3uc1oHaLEi5K2
   WA/0LgJzs1F7ZoO3du8BAvS4lDgn+pJrcQ62YP+zzRFSSr7YHVn7cNG3g
   OONDMRQmNDlH4XsPxPcwlRIzgA82IidQ8Tll4wGTPihkhVtEkdzV8PbFl
   JOBDarOtiRS7iKVMyrGPek9PQlFeR7zVksDksatn0xDy8QOS9gVu5Txz7
   CVpKG/a4iIIr0mBOdB5M/00M30IRPFv3awLiyUCiLgpJAgj+JMEKMQfek
   w==;
X-CSE-ConnectionGUID: FSD0VPqfQXiO6wIoJ8yxHA==
X-CSE-MsgGUID: dTnj8/fbS0SDHhxTCCGbFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="1134502"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="1134502"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 02:27:19 -0800
X-CSE-ConnectionGUID: nYFcouXfRFy9w5J47C2KYg==
X-CSE-MsgGUID: pwPy2lpuQkuOhFOpK/GxCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="21594015"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 26 Dec 2026 02:27:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhOzb-000000002ux-0wTW;
	Sat, 26 Dec 2026 10:27:15 +0000
Date: Sat, 26 Dec 2026 11:26:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v3 7/9] PCI: Block IOMMU activity during slot and bus
 resets
Message-ID: <20261226112101.zTOORk5Y-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223074336.1022834-8-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-8-jiangtianfeng@linux.alibaba.com>
TO: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
TO: linux-pci@vger.kernel.org
CC: Sourabh Jain <sourabhjain@linux.ibm.com>
CC: "Oliver O'Halloran" <oohall@gmail.com>
CC: Madhavan Srinivasan <maddy@linux.ibm.com>
CC: Michael Ellerman <mpe@ellerman.id.au>
CC: Nicholas Piggin <npiggin@gmail.com>
CC: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
CC: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
CC: Shrikanth Hegde <sshegde@linux.ibm.com>
CC: "Joerg Roedel (AMD)" <joro@8bytes.org>
CC: Will Deacon <will@kernel.org>
CC: Robin Murphy <robin.murphy@arm.com>
CC: Bjorn Helgaas <helgaas@kernel.org>
CC: Lorenzo Pieralisi <lpieralisi@kernel.org>
CC: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
CC: Manivannan Sadhasivam <mani@kernel.org>
CC: Rob Herring <robh@kernel.org>
CC: Niklas Schnelle <schnelle@linux.ibm.com>
CC: Gerd Bayer <gbayer@linux.ibm.com>
CC: Alex Williamson <alex@shazbot.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Suraj Kandpal <suraj.kandpal@intel.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Shuai Xue <xueshuai@linux.alibaba.com>
CC: Kevin Tian <kevin.tian@intel.com>
CC: Simon Song <xinmengs@nvidia.com>
CC: Manish Honap <mhonap@nvidia.com>

Hi Jiangtian,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c912c0c963de8cfd561de2f7711a06eb3a623f6c]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261223-154327
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/20261223074336.1022834-8-jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v3 7/9] PCI: Block IOMMU activity during slot and bus resets
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: powerpc64-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226112101.zTOORk5Y-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261226112101.zTOORk5Y-lkp@intel.com/

smatch warnings:
drivers/pci/pci.c:5859 pci_probe_reset_slot() error: we previously assumed 'slot' could be null (see line 5853)

vim +/slot +5859 drivers/pci/pci.c

090a3c5322e900 Alex Williamson 2013-08-08  5841  
9a3d2b9beefd5b Alex Williamson 2013-08-14  5842  /**
9a3d2b9beefd5b Alex Williamson 2013-08-14  5843   * pci_probe_reset_slot - probe whether a PCI slot can be reset
9a3d2b9beefd5b Alex Williamson 2013-08-14  5844   * @slot: PCI slot to probe
9a3d2b9beefd5b Alex Williamson 2013-08-14  5845   *
9a3d2b9beefd5b Alex Williamson 2013-08-14  5846   * Return 0 if slot can be reset, negative if a slot reset is not supported.
9a3d2b9beefd5b Alex Williamson 2013-08-14  5847   */
9a3d2b9beefd5b Alex Williamson 2013-08-14  5848  int pci_probe_reset_slot(struct pci_slot *slot)
9a3d2b9beefd5b Alex Williamson 2013-08-14  5849  {
3e938f4359a061 Jiangtian Feng  2026-12-23  5850  	int rc;
3e938f4359a061 Jiangtian Feng  2026-12-23  5851  
3e938f4359a061 Jiangtian Feng  2026-12-23  5852  	mutex_lock(&pci_slot_mutex);
3e938f4359a061 Jiangtian Feng  2026-12-23 @5853  	if (slot)
3e938f4359a061 Jiangtian Feng  2026-12-23  5854  		kobject_get(&slot->kobj);
3e938f4359a061 Jiangtian Feng  2026-12-23  5855  	mutex_unlock(&pci_slot_mutex);
3e938f4359a061 Jiangtian Feng  2026-12-23  5856  	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
880f17bce351a7 Jiangtian Feng  2026-12-23  5857  	if (!rc) {
880f17bce351a7 Jiangtian Feng  2026-12-23  5858  		down_read(&pci_bus_sem);
880f17bce351a7 Jiangtian Feng  2026-12-23 @5859  		if (!pci_bus_reset_iommu_supported(slot->bus, slot))
880f17bce351a7 Jiangtian Feng  2026-12-23  5860  			rc = -EOPNOTSUPP;
880f17bce351a7 Jiangtian Feng  2026-12-23  5861  		up_read(&pci_bus_sem);
880f17bce351a7 Jiangtian Feng  2026-12-23  5862  	}
3e938f4359a061 Jiangtian Feng  2026-12-23  5863  	if (slot) {
3e938f4359a061 Jiangtian Feng  2026-12-23  5864  		mutex_lock(&pci_slot_mutex);
3e938f4359a061 Jiangtian Feng  2026-12-23  5865  		kobject_put(&slot->kobj);
3e938f4359a061 Jiangtian Feng  2026-12-23  5866  		mutex_unlock(&pci_slot_mutex);
3e938f4359a061 Jiangtian Feng  2026-12-23  5867  	}
3e938f4359a061 Jiangtian Feng  2026-12-23  5868  	return rc;
9a3d2b9beefd5b Alex Williamson 2013-08-14  5869  }
9a3d2b9beefd5b Alex Williamson 2013-08-14  5870  EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
9a3d2b9beefd5b Alex Williamson 2013-08-14  5871  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
