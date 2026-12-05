Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464561;
	b=UjonI61qBWOe0UyXfLCKIycFXmbFm9TcpQZmsJz/5rJZ2oOuQDVLjrl9aYJ0PpcoJldW
	 hkLfGFixB32vcmAa12hk9ew2CiE7nffJQNpR7SvOy46Jrml0WFvqX0RTyho4o9Wz2TkRm
	 6UtrUgO34UWO97uG5YU3yeaMuD0qelv4CSX4CwvdFcl4pwgM7iTZqARN6TejOa7eZTKaC
	 WxCNTsPUZEA6Bz3n0nzqY8tJrfkjkOQt9qQ/7bk1ncadIrPXfNsB0vuNbDc7DlgOE87wK
	 pzSzdahOAzgHfzSAZO49vKwL26Xo7K0wsfj226/ruFFsRenTFb68szWPh5I8DAHg6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Ng6JOW0QMSDFh0nNBt9goIBUdYaaXiV0eqdtYTUcvss=;
	b=T3oAlVICs5OcA5GV7v56/pxYKw/nEimPqmUaXzWPDW4/A+54lhbAAl/veUKrwgA88/6b
	 GQNvDr/uY72lAE/LEqk9KdTeH4sp8ITDorXE0XILV84fypZKxL8asguYLZ2Q94+hm9aV/
	 suEmDlSEtdUbuv5d6sDj3ya0F5tpbOtbtiDIV1UUJmGIhQ03HInYQcWybqeX/SBEHk1Gb
	 nPU5rF35dKLnz6OAHisLt4Z6fsp9hlxu3XC3DSs5XnQbIs1gxriNFynP8E8MOkOL3SrPH
	 VfVLulccbeWa+rZVVKhTYp9HaQxpdSnG8S/c9aTYH24iwuY+Pwzd4yxKSKzRTuAIBEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJyHdTyU;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF810606A322
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF810606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJyHdTyU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464561; x=1828000561;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Ng6JOW0QMSDFh0nNBt9goIBUdYaaXiV0eqdtYTUcvss=;
  b=LJyHdTyUcu/WS70GLJSoebsDvharrjihmUGyFA+kniZNLtMQsqgiX+vX
   TScLb+ayTYG5wM4IqP9xlySbqY95KwxqTtt+zbqX7CaY+lk+w7Wuy9rIa
   qkUhZs7mq1CSw0CRYk0u3LzDwWePL1KeWGHjbi5+f6M0LPwIdX/lM7PzE
   xljmHHgn1DQGo9OgqgXCvTfgG2aNijvxiBeshfOfeN+azoz8CIqylUTh5
   NNXymz7V5X3l8fAJw1nEjnZWeOdRf4BVBLEMec5wAYsGdWzfeGfID4YdB
   UcLBq4Kh+PpWZmv6E0J0yVI7mnl6wULHgC5MR/sPWXqSb3IcOH4GmgAtm
   A==;
X-CSE-ConnectionGUID: XIsmvyGcQ/aqvZB0FUc5XA==
X-CSE-MsgGUID: sAP8Ugc0TP2TparLbKydUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457041"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457041"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: XctIVRq+StC/BrSdHmFDkQ==
X-CSE-MsgGUID: Ejg7FmoLRdC9jw+mv2iWJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169160"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m1u-02sA;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:41 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261205093229.sWt9L6g7-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: jani.nikula@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205093229.sWt9L6g7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205093229.sWt9L6g7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205093229.sWt9L6g7-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/i915/display/intel_cdclk.c:285:2: error: call to undeclared function 'pci_bus_read_config_word'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     285 |         pci_bus_read_config_word(pdev->bus,
         |         ^
   drivers/gpu/drm/i915/display/intel_cdclk.c:285:2: note: did you mean 'pci_read_config_word'?
   include/linux/pci.h:2162:1: note: 'pci_read_config_word' declared here
    2162 | _PCI_NOP_ALL(read, *)
         | ^
   include/linux/pci.h:2160:5: note: expanded from macro '_PCI_NOP_ALL'
    2160 |                                 _PCI_NOP(o, word, u16 x) \
         |                                 ^
   include/linux/pci.h:2155:20: note: expanded from macro '_PCI_NOP'
    2155 |         static inline int pci_##o##_config_##s(struct pci_dev *dev, \
         |                           ^
   <scratch space>:86:1: note: expanded from here
      86 | pci_read_config_word
         | ^
   1 error generated.
--
>> drivers/gpu/drm/i915/display/intel_rom.c:88:2: error: call to undeclared function 'pci_unmap_rom'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      88 |         pci_unmap_rom(rom->pdev, rom->oprom);
         |         ^
>> drivers/gpu/drm/i915/display/intel_rom.c:101:15: error: call to undeclared function 'pci_map_rom'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                      ^
>> drivers/gpu/drm/i915/display/intel_rom.c:101:13: error: incompatible integer to pointer conversion assigning to 'void *' from 'int' [-Wint-conversion]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                    ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   3 errors generated.
--
>> drivers/gpu/drm/i915/display/intel_vga.c:31:6: error: call to undeclared function 'pci_bus_read_config_word'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      31 |         if (pci_bus_read_config_word(pdev->bus, PCI_DEVFN(0, 0),
         |             ^
   drivers/gpu/drm/i915/display/intel_vga.c:31:6: note: did you mean 'pci_read_config_word'?
   include/linux/pci.h:2162:1: note: 'pci_read_config_word' declared here
    2162 | _PCI_NOP_ALL(read, *)
         | ^
   include/linux/pci.h:2160:5: note: expanded from macro '_PCI_NOP_ALL'
    2160 |                                 _PCI_NOP(o, word, u16 x) \
         |                                 ^
   include/linux/pci.h:2155:20: note: expanded from macro '_PCI_NOP'
    2155 |         static inline int pci_##o##_config_##s(struct pci_dev *dev, \
         |                           ^
   <scratch space>:21:1: note: expanded from here
      21 | pci_read_config_word
         | ^
   1 error generated.
--
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:9: error: call to undeclared function 'pci_iomap_range'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |                ^
   drivers/gpu/drm/i915/display/intel_display_device.c:1534:9: note: did you mean 'pcim_iomap_range'?
   include/linux/pci.h:2567:15: note: 'pcim_iomap_range' declared here
    2567 | void __iomem *pcim_iomap_range(struct pci_dev *pdev, int bar,
         |               ^
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:7: error: incompatible integer to pointer conversion assigning to 'void *' from 'int' [-Wint-conversion]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |              ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/gpu/drm/i915/display/intel_display_device.c:1542:2: error: call to undeclared function 'pci_iounmap'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1542 |         pci_iounmap(pdev, addr);
         |         ^
   drivers/gpu/drm/i915/display/intel_display_device.c:1542:2: note: did you mean 'pcim_iounmap'?
   include/linux/pci.h:2563:6: note: 'pcim_iounmap' declared here
    2563 | void pcim_iounmap(struct pci_dev *pdev, void __iomem *addr);
         |      ^
   3 errors generated.


vim +/pci_iomap_range +1534 drivers/gpu/drm/i915/display/intel_display_device.c

69d439818fe501e Matt Roper  2023-05-23  1524  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1525  static const struct intel_display_device_info *
1a6330df069f90b Jani Nikula 2024-11-11  1526  probe_gmdid_display(struct intel_display *display, struct intel_display_ip_ver *ip_ver)
12e6f6dc78e4f4a Matt Roper  2023-05-23  1527  {
1a6330df069f90b Jani Nikula 2024-11-11  1528  	struct pci_dev *pdev = to_pci_dev(display->drm->dev);
fdf531b80345aa0 Jani Nikula 2024-05-22  1529  	struct intel_display_ip_ver gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1530  	void __iomem *addr;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1531  	u32 val;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1532  	int i;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1533  
d1dc0c08e251728 Jani Nikula 2026-05-05 @1534  	addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
12e6f6dc78e4f4a Matt Roper  2023-05-23  1535  	if (!addr) {
1a6330df069f90b Jani Nikula 2024-11-11  1536  		drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1537  			"Cannot map MMIO BAR to read display GMD_ID\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1538  		return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1539  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1540  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1541  	val = ioread32(addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23 @1542  	pci_iounmap(pdev, addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1543  
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1544  	if (val == 0) {
1a6330df069f90b Jani Nikula 2024-11-11  1545  		drm_dbg_kms(display->drm, "Device doesn't have display\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1546  		return NULL;
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1547  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1548  
08b970ab01c94e9 Uma Shankar 2026-02-05  1549  	gmd_id.ver = REG_FIELD_GET(GMD_ID_DISPLAY_ARCH_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1550  	gmd_id.rel = REG_FIELD_GET(GMD_ID_DISPLAY_RELEASE_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1551  	gmd_id.step = REG_FIELD_GET(GMD_ID_DISPLAY_STEP, val);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1552  
fdf531b80345aa0 Jani Nikula 2024-05-22  1553  	for (i = 0; i < ARRAY_SIZE(gmdid_display_map); i++) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1554  		if (gmd_id.ver == gmdid_display_map[i].ver &&
fdf531b80345aa0 Jani Nikula 2024-05-22  1555  		    gmd_id.rel == gmdid_display_map[i].rel) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1556  			*ip_ver = gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1557  			return gmdid_display_map[i].display;
fdf531b80345aa0 Jani Nikula 2024-05-22  1558  		}
fdf531b80345aa0 Jani Nikula 2024-05-22  1559  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1560  
1a6330df069f90b Jani Nikula 2024-11-11  1561  	drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1562  		"Unrecognized display IP version %d.%02d; disabling display.\n",
fdf531b80345aa0 Jani Nikula 2024-05-22  1563  		gmd_id.ver, gmd_id.rel);
ae6daede02d2a31 Jani Nikula 2024-05-22  1564  	return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1565  }
12e6f6dc78e4f4a Matt Roper  2023-05-23  1566  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
