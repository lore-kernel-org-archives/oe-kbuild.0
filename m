Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=yE+SFAUlmEgR6RQchn3x1Kh+O5eRaCrpUOPrX2uCBQ4eCCGVGGYmi+ijZe+vGLaDumYs
	 qKyxfSB1MP/cFZVl9tFgeWLqtS8+ms5PXimc7vZqIKShXBSd6K08ulRz/mMMO90L466Up
	 H2rd00sX7wHtvCncOX/xjHmUxmOfBhC23XgajYh/mfHGmAnNav0PKGbb+fmNVbz1Si6DS
	 QyAlcueGDUzaEkQ5i++33MmntYT3NiqQJxZLAm9nfSZTYrtqGORAqhcBRusdJXswJIxIO
	 qtifNSRF0cYsId5V8LEb3SjqAsoUJHutbk/S5NrdZxhkcy2z+eo/9ptGYZwteccyJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+hkZieCYAn6MQOzOl7/j4l5ixwHhLtRJkcxyBqSmk3c=;
	b=Qwmg1LeFwUAOu1/zZ4Y/lZAPvV8UM3ziXIepIpmKC5MpVD0E4jJv2JnjU/pouDivubzw
	 3T5nJNDUYcLFBUJkw/HxDnEP/ERJDFp2+VMre65CO49oLeXM55NVWwUVbHAvdJtOeODCP
	 lOO5XIjo8/94HPpIN9V71WAr/+EP0PWEbzlbJE2ZQrEIBx1KjfIhCJyfdUArm3oFFAGJF
	 i0/psEDdJILBQHADUfZQlEAmI4t4MmJqE/9Xd3rWhh2bCt5XD9Ez6tUuB2/HCatVQ/3Q7
	 wtdpNiaModUZwJ4pMIVAqf53DVHHPvXRStNFzAfxyUFdvET99aUskX/wzcaMfJsdsSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iixdme68;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4E1606A33E
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iixdme68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556601; x=1828092601;
  h=date:from:to:cc:subject:message-id;
  bh=+hkZieCYAn6MQOzOl7/j4l5ixwHhLtRJkcxyBqSmk3c=;
  b=iixdme68mnYx05BZ6kaB7A0C6Z1dKQO0um7ya199zvQ6sKNfovP3eac5
   Q2Y4Hj6DiT7IBsZ7IrpFtkCyFxTIpqezZ+iW8FPxoMDjYTd3KZyhWu9Mn
   ZisinL8Q1L4HbTC8akR83YaUDMbpek1gDnNA1f5EzmSZQ/MnC23xnDB5z
   GlSt7Dhvxd1wW+H3zBndcfiKIYAK26TgdLP/dlaKDiEhalmm5A5URC4tJ
   9QLDCntY2HexjMrYGajo7sKVRHnpg0Rj5ydVgWqXvTa0GX69XtspXw/kH
   PnoGPMCooWszYJn3uZeiUdIu+8y8Ezv1aK+62rEc+XUz2ahR37odusWEq
   w==;
X-CSE-ConnectionGUID: yY7zV2/URs2K5AfFXJ8PWw==
X-CSE-MsgGUID: tn0FSv7uQ8KXaaAlCX+GVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455602"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455602"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: y+Zyo2f3TgqvdE/efZ6bUA==
X-CSE-MsgGUID: iZOvkubcQHmUT7300LbsXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693653"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004z8-2mi3;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [mips-linux:mips-next 39/62]
 arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: watchdog@100d0030
 (loongson,ls7a-wdt): compatible:0: 'loongson,ls7a-wdt' is not one of
 ['loongson,ls1b-wdt', 'loongson,ls1c-wdt', 'loongson,ls2k0300-wdt']
Message-ID: <20261205214125.aIhyGek4-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-mips@vger.kernel.org
TO: Rong Zhang <rongrong@oss.cipunited.com>
CC: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
CC: Jiaxun Yang <jiaxun.yang@flygoat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mips/linux.git mips-next
head:   da9099470a6f50142bdeecec6cd8922e58286fa3
commit: 68105468cc70a57cd8de17c0859435bde18d5bd6 [39/62] MIPS: Loongson64: dts: ls7a-pch: Add watchdog node
:::::: branch date: 46 minutes ago
:::::: commit date: 11 hours ago
config: mips-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205214125.aIhyGek4-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205214125.aIhyGek4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205214125.aIhyGek4-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: / (loongson,loongson64c-4core-ls7a): 'model' is a required property
   	from schema $id: http://devicetree.org/schemas/root-node.yaml
>> arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: watchdog@100d0030 (loongson,ls7a-wdt): compatible:0: 'loongson,ls7a-wdt' is not one of ['loongson,ls1b-wdt', 'loongson,ls1c-wdt', 'loongson,ls2k0300-wdt']
   	from schema $id: http://devicetree.org/schemas/watchdog/loongson,ls1x-wdt.yaml
>> arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: watchdog@100d0030 (loongson,ls7a-wdt): compatible: ['loongson,ls7a-wdt', 'loongson,ls2k0300-wdt'] is too long
   	from schema $id: http://devicetree.org/schemas/watchdog/loongson,ls1x-wdt.yaml
>> arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: /bus@10000000/watchdog@100d0030: failed to match any schema with compatible: ['loongson,ls7a-wdt', 'loongson,ls2k0300-wdt']
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@4,0:interrupts:0:0: 49 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@4,0:interrupts:0: [49, 4] is too long
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ehci@4,1:interrupts:0:0: 48 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ehci@4,1:interrupts:0: [48, 4] is too long
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64c_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@5,0:interrupts:0:0: 51 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
--
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: / (loongson,loongson64g-4core-ls7a): 'model' is a required property
   	from schema $id: http://devicetree.org/schemas/root-node.yaml
>> arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: watchdog@100d0030 (loongson,ls7a-wdt): compatible:0: 'loongson,ls7a-wdt' is not one of ['loongson,ls1b-wdt', 'loongson,ls1c-wdt', 'loongson,ls2k0300-wdt']
   	from schema $id: http://devicetree.org/schemas/watchdog/loongson,ls1x-wdt.yaml
>> arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: watchdog@100d0030 (loongson,ls7a-wdt): compatible: ['loongson,ls7a-wdt', 'loongson,ls2k0300-wdt'] is too long
   	from schema $id: http://devicetree.org/schemas/watchdog/loongson,ls1x-wdt.yaml
>> arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: /bus@10000000/watchdog@100d0030: failed to match any schema with compatible: ['loongson,ls7a-wdt', 'loongson,ls2k0300-wdt']
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@4,0:interrupts:0:0: 49 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@4,0:interrupts:0: [49, 4] is too long
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ehci@4,1:interrupts:0:0: 48 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ehci@4,1:interrupts:0: [48, 4] is too long
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml
   arch/mips/boot/dts/loongson/loongson64g_4core_ls7a.dtb: pci@1a000000 (loongson,ls7a-pci): ohci@5,0:interrupts:0:0: 51 is not one of [1, 2, 3, 4]
   	from schema $id: http://devicetree.org/schemas/pci/loongson.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
