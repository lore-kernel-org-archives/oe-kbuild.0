Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629718;
	b=oZmVkobaE65/YEv8gxzB7oXBZl4HshiRUJ64+vDoe+Cph9FX5QQrYe2vfJRVPVX7YkjB
	 g5u1tRluGaw+I6RiOkLqzBJMoYX9KYmoKQwenwcqPaK4Wa+AZQLYyUlYJ09+5cI5UUbkn
	 JgOw7eQdzH+qUZ+yYzez5tYxDOqimd4MLLHzRZwvZn4CxIoBeMQwwwFKuj6kOByecbnWv
	 MD1jLYyaJyLw/ZGB3OwlXa9B+Tp+HwUQN9NLcXrbNEISVw0qScrNwZSZmOJ7aNwcqo/zz
	 QI5pFVyOAv3PJ08HkMmFZn0Y3E8InoBV7Uh+CgnORlPI9eweSa3/RmtMOKzJNtZurtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jt9jsNS+Asjj6aPf5qjXV4aP+6XdB8+5qhwNyFUMs/w=;
	b=O68kNDsxw6xbM3OMQU/vV7orGeoSUHfhpdpHlCquXv44WDUwRCfkAxsgorYtE1su7r02
	 oP1GPGNTQ58DtEQLyZCbfRY2DUzP+UxTOtUwOxpXSV3Ta4ugjAUjIX+xKJpYZO6/uaJXz
	 q5hGczRaZLK0/RBV3WqllC29uZQs/3mIKw2S4AJW8TVNpH1SRR3YDYi1ywQQYHMyhplsv
	 ObJzEXAbmir/5iCn2plKsfmHyCMl+l1xYJXQRlmfdJmUnnASU5B+fTWl67EzuPtxVHl2G
	 AsMz3+4YIEXIolG94sAqlbSwDJDmC4/uUHHnkQczXX8pHPC9aEqV2ULRcFuH7NKXOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuQbqLYw;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26D3606A682
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 07:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26D3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuQbqLYw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629718; x=1828165718;
  h=date:from:to:cc:subject:message-id;
  bh=jt9jsNS+Asjj6aPf5qjXV4aP+6XdB8+5qhwNyFUMs/w=;
  b=QuQbqLYw1ArmP7zSDJVDEmmEwiUgduOP/Pkp7htRvrBJzXK4gJE/prD8
   wbENTVsbIfMImEAV5h8xwPOxyzwle01YHbLC9FS5msRPJFma9mCs8i92y
   HLi6WcAKyediBwc/9mhTeBtGcUYL1dYtKqlkRT/E4hkGhn99w7+78xQ9h
   lRa/Eb4jEoEQItRRenVRqBKrPCcri8UK5AQchZB7jwGKPyvJXEiZWc7aa
   549YEq33Hr5HjTRKt9xkW3WWURvy/G3KHAuoAPKWpL7693kWte0/3EHFi
   hCssPoNW3BzKsBA6+LXq8MDbEo4uNsNNUQLs00ErGjXgsmA0U9F9DmhfC
   g==;
X-CSE-ConnectionGUID: PweRQkXMS9KNYdHjm7DNHQ==
X-CSE-MsgGUID: aib6x2tHRA6GqpadtFG1/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5390926"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5390926"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:48:38 -0800
X-CSE-ConnectionGUID: gMuapsi8QR2hMGRWwERv3Q==
X-CSE-MsgGUID: oK6AG5FvTMy5ObcuSBr/GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14531696"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 06 Dec 2026 23:48:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaTSc-000000005Pe-1Mnw;
	Mon, 07 Dec 2026 07:48:34 +0000
Date: Mon, 07 Dec 2026 08:48:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [nbd168-wireless:mt76 43/108]
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h:884
 mt7996_wtbl_sta_limit() warn: signedness bug returning '(-26)'
Message-ID: <20261207084320.cwtMUsrX-lkp@intel.com>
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
TO: Felix Fietkau <nbd@nbd.name>

tree:   https://github.com/nbd168/wireless mt76
head:   07b9638ec2cb817327f1ef13e1cb1e5e56de743d
commit: dfe034b05b032ef7f1fd52e9bb4a52802e043f9a [43/108] wifi: mt76: mt7996: keep station wcids out of the duplicate WTBL range
:::::: branch date: 12 hours ago
:::::: commit date: 3 days ago
config: xtensa-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261207/20261207084320.cwtMUsrX-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261207084320.cwtMUsrX-lkp@intel.com/

smatch warnings:
drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h:884 mt7996_wtbl_sta_limit() warn: signedness bug returning '(-26)'
drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h:878 mt7996_dup_wtbl_base() warn: signedness bug returning '(-80)'
drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h:878 mt7996_dup_wtbl_base() warn: signedness bug returning '(-80)'

vim +884 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h

434825404eff25 Shayne Chen   2023-01-31  875  
dfe034b05b032e Felix Fietkau 2026-11-25  876  static inline u16 mt7996_dup_wtbl_base(struct mt7996_dev *dev)
dfe034b05b032e Felix Fietkau 2026-11-25  877  {
dfe034b05b032e Felix Fietkau 2026-11-25 @878  	return min_t(u16, MT7996_WTBL_STA + 1, 0x400) - MT7996_DUP_WTBL_NUM;
dfe034b05b032e Felix Fietkau 2026-11-25  879  }
dfe034b05b032e Felix Fietkau 2026-11-25  880  
dfe034b05b032e Felix Fietkau 2026-11-25  881  static inline u16 mt7996_wtbl_sta_limit(struct mt7996_dev *dev)
dfe034b05b032e Felix Fietkau 2026-11-25  882  {
dfe034b05b032e Felix Fietkau 2026-11-25  883  	if (is_mt7990(&dev->mt76))
dfe034b05b032e Felix Fietkau 2026-11-25 @884  		return MT7996_WTBL_STA;
dfe034b05b032e Felix Fietkau 2026-11-25  885  
dfe034b05b032e Felix Fietkau 2026-11-25  886  	return mt7996_dup_wtbl_base(dev);
dfe034b05b032e Felix Fietkau 2026-11-25  887  }
dfe034b05b032e Felix Fietkau 2026-11-25  888  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
