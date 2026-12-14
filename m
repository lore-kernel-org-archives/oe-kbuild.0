Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269713;
	b=w6+yqC3q+xBkgp0RIsRWIvT7fI7CwNIXJUBoSUdLvr6sA0ZV7FO61CI5tmjppk8Pw18B
	 r6xZUnxV3NGFKTUKbrF59nILi4QYOjxzNdtituhiqPfviRRaH3WkK8xmtQKQ0Q+O7Mlaf
	 7AqGHD9LFIVT8eilZPmAcaKzCPGulsIUhKHTg28ee2qRvbe7wSm+FtPUa89aL16EvHihq
	 xID5sXTcf+sBkJtM16oki9N9nQVwIp1Kw5eNmhNVb3uj1d1F9xEArI+ue9iHS0bkUkvQU
	 JikuakKJlBckdalCO5/cmpw8tT5SPdsioh+W7sJD2j3lsb1w7GkIt9E/3kf93+PigVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269713;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ml8463/CHVbJ8B75sqY8mFZj58W9E77PGJTcjjsAezQ=;
	b=Ps/TBLCnuRQTfi7PwK77gFHQZUEP1IrmkM1XX5c2SkCRs3h/tg4zobwY5BuFBIlsrxyk
	 DQnSdKndsJZT7Ea6yX/56UnT3cxnQguzC8rbHTH6QuCyasXspcBseAeAlQdzVEZSqLyTg
	 FIg9a2XpThCKu96ZWebBhfjifR1dHFa/8VxAMpzZ6zFtIjxW/SPFpqZlLnxajinM6EIE3
	 oLMDAZHzu57w8MYBmv9xDXaPyxSHltiDQ7Q5xDQzppVAAi+lNmdoOmK0eMrNMh1V6CZ7s
	 K4e3b49eVEpZA8FU3/ATLkAASMnYe3S2t/eT36C9z/YpGuZa233OMjOs8JPE7h9aT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XI+Yj5Hd;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE42F606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 17:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE42F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XI+Yj5Hd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797269712; x=1828805712;
  h=date:from:to:cc:subject:message-id;
  bh=Ml8463/CHVbJ8B75sqY8mFZj58W9E77PGJTcjjsAezQ=;
  b=XI+Yj5Hdjj7NUioWNGEK2xIbVpAocEqUQt9QWTEQiimLvbKJmFCNH+Xh
   HmxO5+OBYdPgfM6YPrZEKOcRhRAh04YPhse2cf34no0DG3gF8OIqLGQy/
   Ae9ai2vhYMIDMhjcndPqArZ2s+3BGMqTo0ag7VL2XNO97+6y1C2a2HeOf
   YZpPUCttT5wkJXwPX3dncfbZrj9mSTFN20oDKev5faS5jApF9MOCcs0iu
   gzB6jqSXXZq9mcNtWbpL13bBaZo5HVZuz85+tLCrfD/HJc0ggDfPnWhlJ
   bgDSZ45EUAUKjyG3dtx5a53J4Fa2SNpzRAxVVXZYHy47+CZxnfp+tELnZ
   Q==;
X-CSE-ConnectionGUID: rvpYcEI5SHeI/z+iyVM7LQ==
X-CSE-MsgGUID: QSuHZGE8RrmzJOFsLnle/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6157916"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6157916"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:35:11 -0800
X-CSE-ConnectionGUID: HlYmemAVSiyBqvGiLr6QPw==
X-CSE-MsgGUID: NDQH6r+6REa4iYDOD0d6Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16906862"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 09:35:10 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd9x5-000000002wP-2PYs;
	Mon, 14 Dec 2026 17:35:07 +0000
Date: Mon, 14 Dec 2026 18:34:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [mtd:spi-nor/next 8/11] drivers/mtd/spi-nor/core.c:1235
 spi_nor_prep_and_lock() warn: inconsistent returns '&nor->lock'.
Message-ID: <20261214183245.HqgfOvv3-lkp@intel.com>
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
commit: bccfd0157ca243d8fc92413869a35ba517f83e3d [8/11] mtd: spi-nor: Return early in the non-RWW lock paths
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214183245.HqgfOvv3-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261214183245.HqgfOvv3-lkp@intel.com/

smatch warnings:
drivers/mtd/spi-nor/core.c:1235 spi_nor_prep_and_lock() warn: inconsistent returns '&nor->lock'.

vim +1235 drivers/mtd/spi-nor/core.c

74df43b3f626a35 drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1215  
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1216  int spi_nor_prep_and_lock(struct spi_nor *nor)
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1217  {
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1218  	int ret;
b199489d37b21c5 drivers/mtd/spi-nor/spi-nor.c Huang Shijie  2014-02-24  1219  
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1220  	ret = spi_nor_prep(nor);
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1221  	if (ret)
b199489d37b21c5 drivers/mtd/spi-nor/spi-nor.c Huang Shijie  2014-02-24  1222  		return ret;
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1223  
bccfd0157ca243d drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-11-19  1224  	if (!spi_nor_use_parallel_locking(nor)) {
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1225  		mutex_lock(&nor->lock);
bccfd0157ca243d drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-11-19  1226  		return 0;
bccfd0157ca243d drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-11-19  1227  	}
bccfd0157ca243d drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-11-19  1228  
74df43b3f626a35 drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1229  	ret = wait_event_killable(nor->rww.wait,
74df43b3f626a35 drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1230  				  spi_nor_rww_start_exclusive(nor));
c154dbd28003d8f drivers/mtd/spi-nor/core.c    Miquel Raynal 2023-03-28  1231  
f594a33f9721f08 drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-08-11  1232  	if (ret)
f594a33f9721f08 drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-08-11  1233  		spi_nor_unprep(nor);
f594a33f9721f08 drivers/mtd/spi-nor/core.c    Miquel Raynal 2026-08-11  1234  
b199489d37b21c5 drivers/mtd/spi-nor/spi-nor.c Huang Shijie  2014-02-24 @1235  	return ret;
b199489d37b21c5 drivers/mtd/spi-nor/spi-nor.c Huang Shijie  2014-02-24  1236  }
b199489d37b21c5 drivers/mtd/spi-nor/spi-nor.c Huang Shijie  2014-02-24  1237  

:::::: The code at line 1235 was first introduced by commit
:::::: b199489d37b21c5e294f95bf265acc5dde3fc3a2 mtd: spi-nor: add the framework for SPI NOR

:::::: TO: Huang Shijie <b32955@freescale.com>
:::::: CC: Brian Norris <computersforpeace@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
