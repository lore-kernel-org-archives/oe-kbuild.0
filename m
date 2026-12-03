Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339019;
	b=EwrCjzPX2kOPHA2Yb7xB/Em/QZeucU1D7/TLTkhpLHs9Rmq0OlC3+oj4xG8sege0LQVM
	 xx574lcXqeMMiV2/R0UVCNHICbbrJlfJtqDveHIidwM6/D2gd248JcrfWahNDW+mH/xG1
	 w5MO+9sUPV9zwXFv8dnae5bOZ14iVqjj2fHgwwVvqjl/EN4/d8fQcicUIItluzVQznNoi
	 ftmaYpykne2koSeIJN+pI/q/eQZvmgNJs/r7AauvP1Gl4jPPCldruReymvRpPMmc+U9zh
	 qWbi11DxR/m2bs4lbM8eoMf6LHU0faDx8TtGSSjbLMEKcio1RdJesYroKR/NIGVslHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339019;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mG/5x3rBHc/FjaTIQ2UIG2919eDjF+z42YMO4k+MRA4=;
	b=dbvh8BPacGucHIkxsBmm2t68HVHs16bQb/fRlhGzkWoXIqmyX4QNUecZGrP+XIS1kBPz
	 fioyQOn7ZaVw1+H591B7ZaOMMI3E7R/WF9REljcJO+CGcDMrjR7y0GchQFUKC7wDBQ4I8
	 1oRVus8aNjacBhEPM6Qog1wAYrYlNKv8cTdbKOm3wmAQZF67joBsZFSfSi8CCYu/FIJJe
	 BAnHNfmhd+RnfyC+7biyKCtw+IlG51Dvldm5sY1BVjXESYXarBU7D+ZxzOiNCfsnGBSB1
	 cbWPZ9XgHBd+bI1yVeAoN9ZXfrSmOg9QvpPq7FqnY+kDTWDjUtuYRd5f1DcvU8/5CYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVlRY8+i;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85B9606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVlRY8+i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339019; x=1827875019;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=mG/5x3rBHc/FjaTIQ2UIG2919eDjF+z42YMO4k+MRA4=;
  b=BVlRY8+iEn3he+4nYX62mschRd0DKM1KqqlmgUXEK07Q2mU0R6G4J5+0
   roNXYCeLHiDs7ILTSPsic+ALIlkQZSziIQCg2OSZe5eU06g59mjzdLBpj
   GBUB17/64hwbtJAkRXvj+ZQGddH929iDl79mckQQOMxxkIuJf00EW4K/r
   pb1VBYYDqymI8bNJq0MpSGczYCOEg1HIuQSsnxbqSg3ftroxHGhIv26GZ
   2Y5fCjk4x3YLszfYWuu4XgkRXqvgQCktF3sqaQFXvsfGng2AmVzJxNV+T
   zz6nnlwrYu7WZTsK6Y/dm8Y6IoTn26JQBB66LXKjvp6azOP6cmrjYAQbD
   w==;
X-CSE-ConnectionGUID: Pt/soRfsRb+OjohigMXzlg==
X-CSE-MsgGUID: d2bC2RTiTA69VRt97R9xLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5333310"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5333310"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:03:30 -0800
X-CSE-ConnectionGUID: tnhxcUfBRlGy7WEr6wxHOg==
X-CSE-MsgGUID: TFKTNWvXTGyC9U5/dhyRLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14117551"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 15:03:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFpm-0000000041J-40BK;
	Thu, 03 Dec 2026 23:03:26 +0000
Date: Fri, 04 Dec 2026 00:03:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/minisforum-um780xtx.c:50:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203235842.VbMaIZcL-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Sebasti=C3=A1n Peyrott" <speyrott@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 182534c3fe456ed553e0cecc23f7135f1723906d hwmon: Add Minisforum UM78=
0 XTX EC monitoring and fan control
date:   7 weeks ago
:::::: branch date: 6 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/a=
rchive/20261203/20261203235842.VbMaIZcL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203235842.VbMaIZcL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 182534c3fe45 ("hwmon: Add Minisforum UM780 XTX EC monitoring and f=
an control")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203235842.VbMaIZcL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/minisforum-um780xtx.c:50:9: sparse: sparse: Initializer en=
try defined twice
   drivers/hwmon/minisforum-um780xtx.c:60:9: sparse:   also defined here

vim +50 drivers/hwmon/minisforum-um780xtx.c

182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  48 =20
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  49  static const struct d=
mi_system_id um780xtx_dmi_table[] =3D {
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01 @50  	{
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  51  		.matches =3D {
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  52  			DMI_EXACT_MATCH(DM=
I_SYS_VENDOR,
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  53  					"Micro Computer =
(HK) Tech Limited"),
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  54  			DMI_EXACT_MATCH(DM=
I_PRODUCT_NAME, "Venus series"),
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  55  			DMI_EXACT_MATCH(DM=
I_BOARD_VENDOR,
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  56  					"Shenzhen Meigao=
 Electronic Equipment Co.,Ltd"),
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  57  			DMI_EXACT_MATCH(DM=
I_BOARD_NAME, "F7BSD"),
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  58  		},
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  59  	},
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  60  	{ }
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  61  };
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  62  MODULE_DEVICE_TABLE(d=
mi, um780xtx_dmi_table);
182534c3fe456e Sebasti=C3=A1n Peyrott 2026-09-01  63 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
