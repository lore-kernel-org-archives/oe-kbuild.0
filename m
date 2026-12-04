Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351799;
	b=0BhfArAgpa/46i7h/g0amk3eeeq1JenjiI7xBNQXYVPhEF6v+IvJzuDCzNPrvTDRn2AG
	 fqigt4PWuKLUjT50bnEkYdqnehtVsW/QtCk2jT75WoMlnOTWjIA0Kw8uN9W6WKaDjiKHQ
	 EIOttGEj67SdLn/our9ccMqbD/5X/5C/uamg3gL48IQqcOIaLFS8LGbtIs0M+xSatzTcP
	 y0gBzQDan+mVO+7Gvvt/6hYewlhoVsJs0y1sQjuOBepSYhI+T2QdFOWaDhjxtfzqX/Pn0
	 M9OT3eTqwXwsREjmaJVfQPu7A33aVrochedVRte/ctdOzxTvtRrxwhavJAqGJYKqSKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8bcu9XSHv1TETmfG+0m5O9Lw78KVyubCPfWkuDHTHLM=;
	b=bVeWwXCd48uE6uXBDg5TfSX91ofJdl2Dr/5LseKF7N3az1u19JfFKtyeRIoNK6JXVG0x
	 1c4tgSsle0bCOtjIHHYxvRDSOcc9P1dJSAHzTZpcMIHdIiecnvbK/N7sikWTMhRt7gDXt
	 F/AFF6vVgVc7bL6ARN0buL4TrrnAIrWsApXZfLWsw5SHY+Iv5QkqSf91mROf3VUEe6yuK
	 S1JqoNMPbLqZ3WMGkNm0xQK35MKju5AZJSwtCYI3SuuV2WBXmRc2PYVO5uJTZsyg3zayr
	 naldujeP7m/8sRMDUbdNb8xMUd/G7elg1KrcYxnFTW0mN68iHcS2BN/S41ju8vOHqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jf4ZQEZy;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FAF606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jf4ZQEZy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796351800; x=1827887800;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=8bcu9XSHv1TETmfG+0m5O9Lw78KVyubCPfWkuDHTHLM=;
  b=jf4ZQEZyt7HY2vJioSAnFI1jnx7lpL4tHksQ0jG1IE7GsDLm5C2zCMzT
   UTBt370hwDPdMm/LUPGXZDSoTfiRrKBdNH7copsuRxZU8Ep9mZilkbewC
   9n0wJ9v0khPFfPWbL7Q33DJEHnOF7Ozzc6F2pHYmINmtrzh7iMatt5C/i
   cqudxCeT23hePzIF5P54l1QTnRN0O22kCn4HD3Nprqz6MQxryRBVB+5Ij
   kAY2dt3fz4uJRb6flUwDdtWVJA42z55IcbEmW0+ZRlkSouP/pdSCmsRON
   NV1CUgjbiGJFfry4tdm95dcvC6+j1kZ7aclmwL/ckWPmXzs30nED2oKAV
   Q==;
X-CSE-ConnectionGUID: i9Mwi5YUTbG30uQUWdOu5Q==
X-CSE-MsgGUID: fAnW1MzQRa6rSxA/yXWkxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5183062"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5183062"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:36:39 -0800
X-CSE-ConnectionGUID: RoAXN1pbSyeTMKeZJ/N8VA==
X-CSE-MsgGUID: cs0jK1x9RnmluwWB+MQkiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13959484"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 18:36:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJA3-0000000048q-0EGu;
	Fri, 04 Dec 2026 02:36:35 +0000
Date: Fri, 04 Dec 2026 03:35:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/pci/pwrctrl/generic.c:122:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204032907.fooJIDV4-lkp@intel.com>
User-Agent: s-nail v14.9.25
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
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "low confidence static check warning: drivers/p=
ci/pwrctrl/generic.c:122:9: sparse: sparse: Initializer entry defined twice"
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Neil Armstrong <neil.armstrong@linaro.org>
CC: Bjorn Helgaas <helgaas@kernel.org>
CC: Manivannan Sadhasivam <mani@kernel.org>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Hi Neil,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: ff124bbbca1d3a07fa1392ffdbbdeece71f68ece PCI/pwrctrl: generic: Rena=
me pci-pwrctrl-slot as generic
date:   9 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 9 months ago
config: microblaze-randconfig-r2310-20261203 (https://download.01.org/0day-=
ci/archive/20261204/20261204032907.fooJIDV4-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204032907.fooJIDV4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: ff124bbbca1d ("PCI/pwrctrl: generic: Rename pci-pwrctrl-slot as ge=
neric")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204032907.fooJIDV4-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pci/pwrctrl/generic.c:122:9: sparse: sparse: Initializer entry d=
efined twice
   drivers/pci/pwrctrl/generic.c:125:9: sparse:   also defined here

vim +122 drivers/pci/pwrctrl/generic.c

75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 120 =20
e40d16e6c23994 drivers/pci/pwrctrl/slot.c Bjorn Helgaas         2026-01-15 =
 121  static const struct of_device_id slot_pwrctrl_of_match[] =3D {
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
@122  	{
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 123  		.compatible =3D "pciclass,0604",
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 124  	},
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 125  	{ }
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 126  };
e40d16e6c23994 drivers/pci/pwrctrl/slot.c Bjorn Helgaas         2026-01-15 =
 127  MODULE_DEVICE_TABLE(of, slot_pwrctrl_of_match);
75996c92f4de30 drivers/pci/pwrctrl/slot.c Manivannan Sadhasivam 2025-01-16 =
 128 =20

:::::: The code at line 122 was first introduced by commit
:::::: 75996c92f4de309f855471927e6489f5a354cfd4 PCI/pwrctrl: Add pwrctrl dr=
iver for PCI slots

:::::: TO: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
:::::: CC: Krzysztof Wilczy=C5=84ski <kwilczynski@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
