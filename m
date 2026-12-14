Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273973;
	b=mZwRMbRoICVA6Xqo0gB/HY+xlbYNdzvkNBmBxiSkx1O94miQNnRp0LuuNIQpAdApduy7
	 0gIpFTeiIrd9l/M6xL1K6grWDA3eNUImznPK9hFAhzr7ZI514x/DxcXB5GykBua9MSTOx
	 l2O0k+kHIFWt+rRC3zOcXfWVzwlsglDsTwri9szyVNTL6FlBbr3scmY5lCrjxjaH5+FeU
	 U6UKMJDB/V9mgkBg9Xka2nTgZMKUIRRPHhnhPOi+QWeuIBjgrLVls/Me+lWonLqsePUsF
	 C7DsVk4gttjoXmb9YLqCBu1eyAdlBjHMTuV1OSC6ABF3RIsu4CY8dpMiS1ia8ZWcrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HchJ684P1mgu1Btg5/sezwjuemAy9rcUoWFEeTu6p40=;
	b=1EokU7RTiUXBbZz6/B7yHgR5YQPJgEta5IDRasNp3AOtmrrUD9FNnD8Imdml8Dcbj9Cb
	 2pGXqwma2W/7T8TwKUs7TsE8WpnIGyOaCCW0NJMlKNXSOzFtYIsr5E6gc/cDj3yqI9Dhl
	 Ru575TRTYycHlsxRycmtTxX/jvZ/NhOEySasmEWqkm7BYOxbedjuHDc3DzUnTXa2B97A5
	 IkKRlRW6swiJDMsXCaM1/pveM6x9lEfWEL+oIKKpT5PBXIEnEL7Jkv3Bq+ickTwKiPfP/
	 nCR4xTPYZ3CQzx2pnGAtPNmVQdoOiId+huLTunEyBK+tHOeeC9/w5eCZpQdFvspwTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nsWkOMy/";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8A606A321
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 18:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsWkOMy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273973; x=1828809973;
  h=date:from:to:cc:subject:message-id;
  bh=HchJ684P1mgu1Btg5/sezwjuemAy9rcUoWFEeTu6p40=;
  b=nsWkOMy/j2HXdJlm8z0t94vzI+HaeVOj76n0jMGkEdVnyK0arow728xv
   h6kf0FSkRIfZPfJS/F8WJlovUJ5dYQc0wCHnVAG73kl0aOCySfEB2Xrtg
   S9EWZvE9UX3sFOSKu3E4A/WaRtl99UTcFRSg6jEN7OG+tAkNNbGAHsbGf
   2Gz6AE+nXgNaJ9/l/0ylqRdX1P9KkYc6ZW4LewhZ/a1FJq+BJK4Fn1odQ
   QDeuoCO5SaLKAQckWoKe2WLry5e22Nw4Aq9zkQTIpv5Gl7DWsP/8q3x4v
   y3deLxK5pQeUfOsMpnGyplgwvOIk8ys9N8KVk1SI/39siTyBiTltfE47Z
   w==;
X-CSE-ConnectionGUID: Bh3pKQEkQ4KkzerWQXu9fQ==
X-CSE-MsgGUID: CdjcygCEQJGqENYrpZ9KzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6237179"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6237179"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:46:12 -0800
X-CSE-ConnectionGUID: DgzNjvXyRq2rLFErnKJ5Fg==
X-CSE-MsgGUID: 8eEPa8YQRQaDI/rxYIfXkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16641994"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 10:46:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdB3o-000000002wl-2VJC;
	Mon, 14 Dec 2026 18:46:08 +0000
Date: Mon, 14 Dec 2026 19:46:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [mtd:spi-nor/next 9/11] drivers/mtd/spi-nor/core.c:1314
 spi_nor_prep_and_lock_pe() warn: inconsistent returns '&nor->lock'.
Message-ID: <20261214194301.alz1uhhY-lkp@intel.com>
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
TO: Miquel Raynal <miquel.raynal@bootlin.com>
CC: Michael Walle <mwalle@kernel.org>

Hi Miquel,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git spi-nor/next
head:   ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
commit: 0200fbcb46516ec5a434fb0bc9e19575a4d7d0c1 [9/11] mtd: spi-nor: Factorize out the bank mask derivation
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214194301.alz1uhhY-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261214194301.alz1uhhY-lkp@intel.com/

New smatch warnings:
drivers/mtd/spi-nor/core.c:1314 spi_nor_prep_and_lock_pe() warn: inconsistent returns '&nor->lock'.
drivers/mtd/spi-nor/core.c:1381 spi_nor_prep_and_lock_rd() warn: inconsistent returns '&nor->lock'.

Old smatch warnings:
drivers/mtd/spi-nor/core.c:1249 spi_nor_prep_and_lock() warn: inconsistent returns '&nor->lock'.

vim +1314 drivers/mtd/spi-nor/core.c

74df43b3f626a35 Miquel Raynal 2023-03-28  1294  
e96d4605b024495 Miquel Raynal 2023-03-28  1295  static int spi_nor_prep_and_lock_pe(struct spi_nor *nor, loff_t start, size_t len)
e96d4605b024495 Miquel Raynal 2023-03-28  1296  {
e96d4605b024495 Miquel Raynal 2023-03-28  1297  	int ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1298  
e96d4605b024495 Miquel Raynal 2023-03-28  1299  	ret = spi_nor_prep(nor);
e96d4605b024495 Miquel Raynal 2023-03-28  1300  	if (ret)
e96d4605b024495 Miquel Raynal 2023-03-28  1301  		return ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1302  
bccfd0157ca243d Miquel Raynal 2026-11-19  1303  	if (!spi_nor_use_parallel_locking(nor)) {
e96d4605b024495 Miquel Raynal 2023-03-28  1304  		mutex_lock(&nor->lock);
bccfd0157ca243d Miquel Raynal 2026-11-19  1305  		return 0;
bccfd0157ca243d Miquel Raynal 2026-11-19  1306  	}
bccfd0157ca243d Miquel Raynal 2026-11-19  1307  
74df43b3f626a35 Miquel Raynal 2023-03-28  1308  	ret = wait_event_killable(nor->rww.wait,
74df43b3f626a35 Miquel Raynal 2023-03-28  1309  				  spi_nor_rww_start_pe(nor, start, len));
e96d4605b024495 Miquel Raynal 2023-03-28  1310  
f594a33f9721f08 Miquel Raynal 2026-08-11  1311  	if (ret)
f594a33f9721f08 Miquel Raynal 2026-08-11  1312  		spi_nor_unprep(nor);
f594a33f9721f08 Miquel Raynal 2026-08-11  1313  
74df43b3f626a35 Miquel Raynal 2023-03-28 @1314  	return ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1315  }
e96d4605b024495 Miquel Raynal 2023-03-28  1316  
e96d4605b024495 Miquel Raynal 2023-03-28  1317  static void spi_nor_unlock_and_unprep_pe(struct spi_nor *nor, loff_t start, size_t len)
e96d4605b024495 Miquel Raynal 2023-03-28  1318  {
74df43b3f626a35 Miquel Raynal 2023-03-28  1319  	if (!spi_nor_use_parallel_locking(nor)) {
e96d4605b024495 Miquel Raynal 2023-03-28  1320  		mutex_unlock(&nor->lock);
74df43b3f626a35 Miquel Raynal 2023-03-28  1321  	} else {
74df43b3f626a35 Miquel Raynal 2023-03-28  1322  		spi_nor_rww_end_pe(nor, start, len);
74df43b3f626a35 Miquel Raynal 2023-03-28  1323  		wake_up(&nor->rww.wait);
74df43b3f626a35 Miquel Raynal 2023-03-28  1324  	}
e96d4605b024495 Miquel Raynal 2023-03-28  1325  
e96d4605b024495 Miquel Raynal 2023-03-28  1326  	spi_nor_unprep(nor);
e96d4605b024495 Miquel Raynal 2023-03-28  1327  }
e96d4605b024495 Miquel Raynal 2023-03-28  1328  
e96d4605b024495 Miquel Raynal 2023-03-28  1329  /* Internal locking helpers for read operations */
74df43b3f626a35 Miquel Raynal 2023-03-28  1330  static bool spi_nor_rww_start_rd(struct spi_nor *nor, loff_t start, size_t len)
74df43b3f626a35 Miquel Raynal 2023-03-28  1331  {
74df43b3f626a35 Miquel Raynal 2023-03-28  1332  	struct spi_nor_rww *rww = &nor->rww;
0200fbcb46516ec Miquel Raynal 2026-11-19  1333  	unsigned int banks;
74df43b3f626a35 Miquel Raynal 2023-03-28  1334  
03e7bb864d9a9ef Tudor Ambarus 2025-02-11  1335  	guard(mutex)(&nor->lock);
74df43b3f626a35 Miquel Raynal 2023-03-28  1336  
74df43b3f626a35 Miquel Raynal 2023-03-28  1337  	if (rww->ongoing_io || rww->ongoing_rd)
03e7bb864d9a9ef Tudor Ambarus 2025-02-11  1338  		return false;
74df43b3f626a35 Miquel Raynal 2023-03-28  1339  
0200fbcb46516ec Miquel Raynal 2026-11-19  1340  	banks = spi_nor_banks_mask(nor, start, len);
0200fbcb46516ec Miquel Raynal 2026-11-19  1341  	if (rww->used_banks & banks)
03e7bb864d9a9ef Tudor Ambarus 2025-02-11  1342  		return false;
74df43b3f626a35 Miquel Raynal 2023-03-28  1343  
0200fbcb46516ec Miquel Raynal 2026-11-19  1344  	rww->used_banks |= banks;
74df43b3f626a35 Miquel Raynal 2023-03-28  1345  	rww->ongoing_io = true;
74df43b3f626a35 Miquel Raynal 2023-03-28  1346  	rww->ongoing_rd = true;
74df43b3f626a35 Miquel Raynal 2023-03-28  1347  
03e7bb864d9a9ef Tudor Ambarus 2025-02-11  1348  	return true;
74df43b3f626a35 Miquel Raynal 2023-03-28  1349  }
74df43b3f626a35 Miquel Raynal 2023-03-28  1350  
74df43b3f626a35 Miquel Raynal 2023-03-28  1351  static void spi_nor_rww_end_rd(struct spi_nor *nor, loff_t start, size_t len)
74df43b3f626a35 Miquel Raynal 2023-03-28  1352  {
74df43b3f626a35 Miquel Raynal 2023-03-28  1353  	struct spi_nor_rww *rww = &nor->rww;
74df43b3f626a35 Miquel Raynal 2023-03-28  1354  
03e7bb864d9a9ef Tudor Ambarus 2025-02-11  1355  	guard(mutex)(&nor->lock);
74df43b3f626a35 Miquel Raynal 2023-03-28  1356  
0200fbcb46516ec Miquel Raynal 2026-11-19  1357  	rww->used_banks &= ~spi_nor_banks_mask(nor, start, len);
74df43b3f626a35 Miquel Raynal 2023-03-28  1358  	rww->ongoing_io = false;
74df43b3f626a35 Miquel Raynal 2023-03-28  1359  	rww->ongoing_rd = false;
74df43b3f626a35 Miquel Raynal 2023-03-28  1360  }
74df43b3f626a35 Miquel Raynal 2023-03-28  1361  
e96d4605b024495 Miquel Raynal 2023-03-28  1362  static int spi_nor_prep_and_lock_rd(struct spi_nor *nor, loff_t start, size_t len)
e96d4605b024495 Miquel Raynal 2023-03-28  1363  {
e96d4605b024495 Miquel Raynal 2023-03-28  1364  	int ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1365  
e96d4605b024495 Miquel Raynal 2023-03-28  1366  	ret = spi_nor_prep(nor);
e96d4605b024495 Miquel Raynal 2023-03-28  1367  	if (ret)
e96d4605b024495 Miquel Raynal 2023-03-28  1368  		return ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1369  
bccfd0157ca243d Miquel Raynal 2026-11-19  1370  	if (!spi_nor_use_parallel_locking(nor)) {
e96d4605b024495 Miquel Raynal 2023-03-28  1371  		mutex_lock(&nor->lock);
bccfd0157ca243d Miquel Raynal 2026-11-19  1372  		return 0;
bccfd0157ca243d Miquel Raynal 2026-11-19  1373  	}
bccfd0157ca243d Miquel Raynal 2026-11-19  1374  
74df43b3f626a35 Miquel Raynal 2023-03-28  1375  	ret = wait_event_killable(nor->rww.wait,
74df43b3f626a35 Miquel Raynal 2023-03-28  1376  				  spi_nor_rww_start_rd(nor, start, len));
e96d4605b024495 Miquel Raynal 2023-03-28  1377  
f594a33f9721f08 Miquel Raynal 2026-08-11  1378  	if (ret)
f594a33f9721f08 Miquel Raynal 2026-08-11  1379  		spi_nor_unprep(nor);
f594a33f9721f08 Miquel Raynal 2026-08-11  1380  
74df43b3f626a35 Miquel Raynal 2023-03-28 @1381  	return ret;
e96d4605b024495 Miquel Raynal 2023-03-28  1382  }
e96d4605b024495 Miquel Raynal 2023-03-28  1383  

:::::: The code at line 1314 was first introduced by commit
:::::: 74df43b3f626a3594a4de50556048852bf2753f7 mtd: spi-nor: Enhance locking to support reads while writes

:::::: TO: Miquel Raynal <miquel.raynal@bootlin.com>
:::::: CC: Tudor Ambarus <tudor.ambarus@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
