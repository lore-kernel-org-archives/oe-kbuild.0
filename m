Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293490;
	b=EKcOGC3/r25nIj8rDgJLQvRci0LP8Hqlxx5qVOAJQyeOEWe9h8A/K6GTf1LNCPuNsB7w
	 yYdFymdiishdHa9Wyio9ozEUwVQhOPYFO28OK2GLNJm3lQ42hgM9K0MVxXsT+ebcbw4R3
	 AcazePAvxMKsZoLSEReEwm7EaX/fx5GbwDDod5O4uTYYK4wwtEvRbLlOcVeC4khvOUqez
	 wZwM1Fizgc7UF2+4KLFIDhGI5LVLiXZmEQGhceDzorAR726oJnW5/pvCT5E3QX2JZmL7d
	 Y/0Fz+MKHBjnkvODNOSlbZDuq/pGkSPp/6gQvLpuMJcxK8UhYY1/7sprLdPRcGiMDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Cf5EyG9/Np+WgA3XB3oXR+5Z4gGU3oyQZalu+lxmJyA=;
	b=bWTyOstAbjg8Su8JO8auNdkCUku2M0y2G9ghQN9QCHP/8RkBhFlzftXQrNz1lXkWABGp
	 S04FPRYeCJFmcQsbZp4cHgTM2vr6Ot4I58qElF9dg+pE8Qe8CYt9xQQhnIT/UwyIqYW8C
	 4LWsy++Maf4j5xZO4tUfW6P8y2jUh+bb+6Boofaa23CPyNxAn1SEXLsdLH3aLcDfiC0vz
	 +wUVi8VOqgp1mGH3XyYNSSjlADWW8rmUqCJQAfQlzFypzEId/aGCwWZO2tV/+M5KKsM2U
	 D2bJfanmhC2lh0s57OGWVKi6EC2BDjG5KEtQ1yldTZbapWZ9ejCYRCFnh1KPLfsyNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRkqd66o;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE09606A339
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 10:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE09606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRkqd66o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293490; x=1827829490;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Cf5EyG9/Np+WgA3XB3oXR+5Z4gGU3oyQZalu+lxmJyA=;
  b=DRkqd66oRHZgjINYTUJbKBScmDnj3IpjVKuZsEv8YdKQ7GHi/tX5t+z0
   M+vZNTb2H46gwLFscVENW7TJypRn6ZkJ+fhwWwm2G2DkL4RF8vHJWde3G
   o5QnwupojIv6cgZR+EyxlSe8IDwh9dhQu3DO43fWsHsHtAGggxQiqwyja
   yayct0o5P1LOl+3d04FZWCyWDoANHU/3AdRky4Y6knFmEjjjuy/3tSVH2
   gHUurOjdZQeA4GqoUpo9xAzx+O2zwz5jfFwhIj3WNUV/t+ZOndLcg+CjM
   BrxttftO9OuBk9rlIQefzaQVEYVplix0b7oMwwNexSHwtDtUbnXwLxgNx
   Q==;
X-CSE-ConnectionGUID: ir6aaOsDTkC70coeVBN4Vg==
X-CSE-MsgGUID: GPtcQvlTRZWzGeZmNFm8MA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5353235"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5353235"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:24:50 -0800
X-CSE-ConnectionGUID: Tat8m64vRrmeVjfiTAOByg==
X-CSE-MsgGUID: pJbOqSBsR967a1azyL2enA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14333272"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 02:24:48 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3zZ-00000001hOj-3LVs;
	Thu, 03 Dec 2026 10:24:45 +0000
Date: Thu, 3 Dec 2026 18:24:03 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v1 2/2] wifi: mt76: add boundary check to array accesses
Message-ID: <20261203181603.SqccV1qy-lkp@intel.com>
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
In-Reply-To: <20261202081806.1297416-2-anthony.liu@mediatek.com>
References: <20261202081806.1297416-2-anthony.liu@mediatek.com>
TO: Anthony Liu <anthony.liu@mediatek.com>
TO: anthony.liu@mediatek.com
CC: Emery.Hsin@mediatek.com
CC: Jb.Tsai@mediatek.com
CC: Leon.Yen@mediatek.com
CC: Litien.Chang@mediatek.com
CC: Quan.Zhou@mediatek.com
CC: Ryder.Lee@mediatek.com
CC: Sean.Wang@mediatek.com
CC: kun.wu@mediatek.com
CC: linux-wireless@vger.kernel.org
CC: lorenzo@kernel.org
CC: nbd@nbd.name

Hi Anthony,

kernel test robot noticed the following build errors:

[auto build test ERROR on wireless-next/main]
[also build test ERROR on wireless/main linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Anthony-Liu/wifi-mt76-add-boundary-check-to-array-accesses/20261202-161806
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git main
patch link:    https://lore.kernel.org/r/20261202081806.1297416-2-anthony.liu%40mediatek.com
patch subject: [PATCH v1 2/2] wifi: mt76: add boundary check to array accesses
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261203/20261203181603.SqccV1qy-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203181603.SqccV1qy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203181603.SqccV1qy-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/net/wireless/mediatek/mt76/mmio.c:6:
>> drivers/net/wireless/mediatek/mt76/mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
   3 errors generated.
--
   In file included from drivers/net/wireless/mediatek/mt76/mt76x0/usb.c:10:
   In file included from drivers/net/wireless/mediatek/mt76/mt76x0/mt76x0.h:20:
   In file included from drivers/net/wireless/mediatek/mt76/mt76x0/../mt76x02.h:12:
>> drivers/net/wireless/mediatek/mt76/mt76x0/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76x0/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76x0/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
   3 errors generated.
--
   In file included from drivers/net/wireless/mediatek/mt76/mt76x2/eeprom.c:9:
   In file included from drivers/net/wireless/mediatek/mt76/mt76x2/mt76x2.h:23:
   In file included from drivers/net/wireless/mediatek/mt76/mt76x2/../mt76x02.h:12:
>> drivers/net/wireless/mediatek/mt76/mt76x2/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76x2/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt76x2/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
   3 errors generated.
--
   In file included from drivers/net/wireless/mediatek/mt76/mt7921/mac.c:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7921/mt7921.h:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7921/../mt792x.h:10:
   In file included from drivers/net/wireless/mediatek/mt76/mt7921/../mt76_connac_mcu.h:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7921/../mt76_connac.h:7:
>> drivers/net/wireless/mediatek/mt76/mt7921/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt7921/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt7921/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
   3 errors generated.
--
   In file included from drivers/net/wireless/mediatek/mt76/mt7925/mac.c:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7925/../mt792x.h:10:
   In file included from drivers/net/wireless/mediatek/mt76/mt7925/../mt76_connac_mcu.h:7:
   In file included from drivers/net/wireless/mediatek/mt76/mt7925/../mt76_connac.h:7:
>> drivers/net/wireless/mediatek/mt76/mt7925/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt7925/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
>> drivers/net/wireless/mediatek/mt76/mt7925/../mt76.h:1364:35: error: use of undeclared identifier 'dev'
    1364 |         if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
         |                                          ^~~
   3 errors generated.


vim +/dev +1364 drivers/net/wireless/mediatek/mt76/mt76.h

f6e1f59885dae5a Lorenzo Bianconi  2021-08-08  1344  
0b82a8e8024b34c Lorenzo Bianconi  2019-09-13  1345  int mt76_queues_read(struct seq_file *s, void *data);
8f410a8bfde5591 Lorenzo Bianconi  2018-09-20  1346  void mt76_seq_puts_array(struct seq_file *file, const char *str,
8f410a8bfde5591 Lorenzo Bianconi  2018-09-20  1347  			 s8 *val, int len);
17f1de56df05122 Felix Fietkau     2017-11-21  1348  
17f1de56df05122 Felix Fietkau     2017-11-21  1349  int mt76_eeprom_init(struct mt76_dev *dev, int len);
c7c682100cec97b Rosen Penev       2025-09-11  1350  int mt76_eeprom_override(struct mt76_phy *phy);
a6342c31ab3b2cf Christian Marangi 2023-10-18  1351  int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int len);
a1f57685fe85167 Christian Marangi 2023-10-18  1352  int mt76_get_of_data_from_nvmem(struct mt76_dev *dev, void *eep,
a1f57685fe85167 Christian Marangi 2023-10-18  1353  				const char *cell_name, int len);
17f1de56df05122 Felix Fietkau     2017-11-21  1354  
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1355  struct mt76_queue *
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1356  mt76_init_queue(struct mt76_dev *dev, int qid, int idx, int n_desc,
2e420b88ca86e33 Lorenzo Bianconi  2023-10-20  1357  		int ring_base, void *wed, u32 flags);
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1358  static inline int mt76_init_tx_queue(struct mt76_phy *phy, int qid, int idx,
2e420b88ca86e33 Lorenzo Bianconi  2023-10-20  1359  				     int n_desc, int ring_base, void *wed,
2e420b88ca86e33 Lorenzo Bianconi  2023-10-20  1360  				     u32 flags)
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1361  {
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1362  	struct mt76_queue *q;
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1363  
7be6fd96d4367b4 Anthony Liu       2026-12-02 @1364  	if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
7be6fd96d4367b4 Anthony Liu       2026-12-02  1365  		return -EINVAL;
7be6fd96d4367b4 Anthony Liu       2026-12-02  1366  
2e420b88ca86e33 Lorenzo Bianconi  2023-10-20  1367  	q = mt76_init_queue(phy->dev, qid, idx, n_desc, ring_base, wed, flags);
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1368  	if (IS_ERR(q))
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1369  		return PTR_ERR(q);
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1370  
91990519298e231 Lorenzo Bianconi  2020-11-11  1371  	phy->q_tx[qid] = q;
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1372  
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1373  	return 0;
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1374  }
b1cb42add6d6056 Lorenzo Bianconi  2020-11-11  1375  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
