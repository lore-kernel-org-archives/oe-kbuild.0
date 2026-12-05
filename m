Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491830;
	b=5E8eMU40lsa9aGh5es1mfcS1+ik1duO5m+KSl2RPWknLsLXkEAVclivPuuFEUo7gtVUm
	 YsarGW+fMRP7b6S/yxrOQ/uU/z2vA6ekxHForA823aDWNO7eJUK6PXni7++Qvu/OA2lzF
	 Cq4/7TQzyOeSTC+zcPzHqcQm8uHTgWBQF3I8ja0hcFxNJx88gu3MzSzwjz2k7UOQj6uNs
	 P9U+vDzTO5nOhIz6V+39zjVOaBA5LxFVZT34wrw4pFS9s8XZIRo8uAgYfs86NLfzTSqEC
	 LjLw544swNptGOGKugvh1lBpgINx+AldNwTVBoO7jikw38HGZVnar9Fh4qLswkUMfNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491830;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=BoisxmFZ8sN+p5lcLKE+XmJQltelVmUtKxQQeD8mEnM=;
	b=D5BofOR9StHLX4QnXrXWpEekLDpD0ULwqd6KOC1lNQtOyyXf5LabsosQlHpOOZc3ZWZ3
	 ZdZzAVbp8Kr+eRugXpbUrPSXRJiDYFtV2+6OFS+hRHovnarqKYW1PNwPzi3GoE5eQDXiC
	 zFLncY74yujbyLbdaErsf+1o/vUv8igB8uTvJPU3mMOZI386hONYPA1ePgPeO321PQwGh
	 6u6/iBaQZho+n14VgfjGnZ6XKLHBeTgvXOTg6Zop/6ZfKgzU44q8XEDVGjENmPMOq8qoQ
	 eUXkqUvWkbNR1W93bBA0WktLthzjzsg4Epp9f+236OhALR9NbCdnzOEP4F19j/N49Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jSAZ69Mo;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29959606A336
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29959606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jSAZ69Mo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796491829; x=1828027829;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BoisxmFZ8sN+p5lcLKE+XmJQltelVmUtKxQQeD8mEnM=;
  b=jSAZ69MovOhnv65xaRLog1PGSeaP5mGrPttyu5rKq8vhfLUyuwUMrpsO
   pu8no62iIVxh/C3H67oIFXbrTpHhojA55sYrHcXikz2MvX16tppHipf1W
   XJFHyHUJTqhg1DN8SfHuHg/OFguUB0c4LHlqu/Om3Z52J/7DdhTknH9g3
   Y1KEPBSmRgsxSXlE1zoK3T/Z6sUCer94T1BvBglo4QCSqgpGN5telEsyS
   Mc7pqAAlzxJKZG54apAPnEH1ueUzThMWQQKxK7OBZEcMKfrHWP1x5xAzE
   zzgYRvFWjCRKj5T4VAuf0/mwj2Z4aOWhIlq1GBuNw90JGTNsQvah+52Pt
   g==;
X-CSE-ConnectionGUID: 9Ha39gEdS0KrUA05VURnKg==
X-CSE-MsgGUID: uulNEsx+SDOFz89HqER42A==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5463974"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5463974"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 09:30:28 -0800
X-CSE-ConnectionGUID: 9eVyr6/6TDueq/Qwplp0GA==
X-CSE-MsgGUID: FMC3TRe4RV+zxr0ojnJy0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5792691"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 05 Dec 2026 09:30:27 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZtab-00000001mfb-1kxm;
	Sat, 05 Dec 2026 17:30:25 +0000
Date: Sun, 6 Dec 2026 01:30:02 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261206012713.ECFGptVg-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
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
config: m68k-allyesconfig (https://download.01.org/0day-ci/archive/20261206/20261206012713.ECFGptVg-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206012713.ECFGptVg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206012713.ECFGptVg-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_cdclk.c: In function 'i85x_get_cdclk':
>> drivers/gpu/drm/i915/display/intel_cdclk.c:285:9: error: implicit declaration of function 'pci_bus_read_config_word'; did you mean 'pci_read_config_word'? [-Wimplicit-function-declaration]
     285 |         pci_bus_read_config_word(pdev->bus,
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
         |         pci_read_config_word
--
   drivers/gpu/drm/i915/display/intel_rom.c: In function 'pci_free':
>> drivers/gpu/drm/i915/display/intel_rom.c:88:9: error: implicit declaration of function 'pci_unmap_rom' [-Wimplicit-function-declaration]
      88 |         pci_unmap_rom(rom->pdev, rom->oprom);
         |         ^~~~~~~~~~~~~
   drivers/gpu/drm/i915/display/intel_rom.c: In function 'intel_rom_pci':
>> drivers/gpu/drm/i915/display/intel_rom.c:101:22: error: implicit declaration of function 'pci_map_rom'; did you mean 'pcie_caps_reg'? [-Wimplicit-function-declaration]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                      ^~~~~~~~~~~
         |                      pcie_caps_reg
>> drivers/gpu/drm/i915/display/intel_rom.c:101:20: error: assignment to 'void *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                    ^
--
   drivers/gpu/drm/i915/display/intel_vga.c: In function 'intel_vga_decode_is_enabled':
>> drivers/gpu/drm/i915/display/intel_vga.c:31:13: error: implicit declaration of function 'pci_bus_read_config_word'; did you mean 'pci_read_config_word'? [-Wimplicit-function-declaration]
      31 |         if (pci_bus_read_config_word(pdev->bus, PCI_DEVFN(0, 0),
         |             ^~~~~~~~~~~~~~~~~~~~~~~~
         |             pci_read_config_word


vim +285 drivers/gpu/drm/i915/display/intel_cdclk.c

7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  268  
d34927acff91501 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2024-09-06  269  static void i85x_get_cdclk(struct intel_display *display,
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  270  			   struct intel_cdclk_config *cdclk_config)
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  271  {
d34927acff91501 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2024-09-06  272  	struct pci_dev *pdev = to_pci_dev(display->drm->dev);
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  273  	u16 hpllcc = 0;
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  274  
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  275  	/*
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  276  	 * 852GM/852GMV only supports 133 MHz and the HPLLCC
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  277  	 * encoding is different :(
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  278  	 * FIXME is this the right way to detect 852GM/852GMV?
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  279  	 */
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  280  	if (pdev->revision == 0x1) {
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  281  		cdclk_config->cdclk = 133333;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  282  		return;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  283  	}
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  284  
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07 @285  	pci_bus_read_config_word(pdev->bus,
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  286  				 PCI_DEVFN(0, 3), HPLLCC, &hpllcc);
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  287  
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  288  	/* Assume that the hardware is in the high speed state.  This
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  289  	 * should be the default.
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  290  	 */
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  291  	switch (hpllcc & GC_CLOCK_CONTROL_MASK) {
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  292  	case GC_CLOCK_133_200:
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  293  	case GC_CLOCK_133_200_2:
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  294  	case GC_CLOCK_100_200:
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  295  		cdclk_config->cdclk = 200000;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  296  		break;
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  297  	case GC_CLOCK_166_250:
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  298  		cdclk_config->cdclk = 250000;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  299  		break;
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  300  	case GC_CLOCK_100_133:
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  301  		cdclk_config->cdclk = 133333;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  302  		break;
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  303  	case GC_CLOCK_133_266:
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  304  	case GC_CLOCK_133_266_2:
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  305  	case GC_CLOCK_166_266:
0bb94e03834eaa9 drivers/gpu/drm/i915/display/intel_cdclk.c Ville Syrjälä 2020-01-20  306  		cdclk_config->cdclk = 266667;
49cd97a35d9041b drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  307  		break;
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  308  	}
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  309  }
7ff89ca2135814d drivers/gpu/drm/i915/intel_cdclk.c         Ville Syrjälä 2017-02-07  310  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
