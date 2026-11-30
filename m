Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022477;
	b=gLPa90ILJjBKMxF7g5eFstB58M2m1oimV8upTdr1AJZiQEiejWro4GdSXEfd7Yug6Ng/
	 wbtqyih47l6fTXtgzLLENB/TBz5L78FlVXu3qxL+PzAbxR0KUCT25ItZGsCP4hedHSGHR
	 1nFv+HpRLisDk0EJQc/PVCtKST2nBlYbUWkcCUuBsPQNZHmtJUGs0+Gi0ZeM9iqJY5ASh
	 e0VuAMHlBAocjsz7OIF04/EkzEtNvhcM0bBCgOQAPcXjKHf9iYViyviipzUYoMWE3RBk8
	 2FJYeA3prOxlcnSFDNXauCT7+ONB1vMhxzYntHi0nnGdaJH7GxtvJAdvBtWf6Rf/fzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R8S4cJBAxm5TKBJn7W4Hy1m68oG/oDy2cjp2GE4Ynw8=;
	b=ro+G2A5yQbMLrsfLQNMh0Zzh533to6OB/2z/CN7+l47hfaOldEhYyEzS6GGSU6c7DQ73
	 LPUC3oJqHLV2ZTIvYjB0ra2i/ytJBVNoY/4Yp67JLeaPXEaIAI/VWU+8xtTUCYZMno59Z
	 vSu97eBf3ijOr4IfnGgD1PE0Zg5YOPKPQP4w4Za2DJZHSm6N/hHaCy42mWDe/69yn3Me0
	 1OPISWeFfFu8KPtYEtoIZpSw4bDHZTyH9KX+QbDgbh92d8jMiozW+c4AQ4r/SOdynORbP
	 6t6lUGicBEcmkBcA5IyBmBBNRI44OmgxhcOgGMPr8mi8gpkr7VvGuzRtz+ITK6yQ/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PoqeqSuW;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4769606A33D
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 07:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4769606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PoqeqSuW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022476; x=1827558476;
  h=date:from:to:cc:subject:message-id;
  bh=R8S4cJBAxm5TKBJn7W4Hy1m68oG/oDy2cjp2GE4Ynw8=;
  b=PoqeqSuWndg9/jh/ywl5ArfHwytIl1xcFr7z1FjML9k0o+zq88eHM3xc
   xm9ZdqNqcvhKf9VlYKqy6oUlvqKCXWa+bBdc80FmzV7Hyhy70Z0DHx/JE
   erij19CYKyHuXUuzXkWhlllzmbHEXjOcdubUMYTmIjIFC7i+WhHjHHJnX
   JOOjsmnoMFERdTZoglExV/5E5365OItBenD+Djkxb9BZcs33pobvgGGZz
   1m0ynrP+hfnX7/TK0B44TaF3qZD5xC8SzsdTukjjfB9y3Niw6fWsqFp6j
   VRGzhwsRrVP8MvoNEXruO2Ut9IwXebaFRpRiHNuKFUdj5CalHgUWDZfj7
   g==;
X-CSE-ConnectionGUID: 0Bo47wZZRayvTg+2/0Qpqg==
X-CSE-MsgGUID: r09LDF4tQue6obStn7t6DA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4728056"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4728056"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:55 -0800
X-CSE-ConnectionGUID: b8pzlcQSQ9SFyE2jr9gJRA==
X-CSE-MsgGUID: JzjjH0DNSgK7/i5zmX6WWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13396062"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 29 Nov 2026 23:07:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXvUN-000000001J8-3I2Y;
	Mon, 30 Nov 2026 07:07:51 +0000
Date: Mon, 30 Nov 2026 08:07:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/240-isp 12/104]
 drivers/media/platform/apple/avd/avd-av1.c:115:33: error: implicit
 declaration of function 'FIELD_PREP'
Message-ID: <20261130080109.Fr4JfXq4-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: sofus <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

Hi sofus,

FYI, the error/warning still remains.

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: af81002d6674818b48f855da796c69b52322b45a [12/104] media: apple: avd: add av1 support
:::::: branch date: 16 hours ago
:::::: commit date: 4 weeks ago
config: s390-randconfig-2004-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130080109.Fr4JfXq4-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130080109.Fr4JfXq4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130080109.Fr4JfXq4-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/media/platform/apple/avd/avd-av1.c:27:
   drivers/media/platform/apple/avd/avd-av1.c: In function 'set_refs':
>> drivers/media/platform/apple/avd/avd-av1.c:115:33: error: implicit declaration of function 'FIELD_PREP' [-Werror=implicit-function-declaration]
     115 | #define AV1_GM_TYPE(v)          FIELD_PREP(GENMASK(31, 30), v)
         |                                 ^~~~~~~~~~
   drivers/media/platform/apple/avd/avd-inst.h:195:41: note: in definition of macro 'push'
     195 | #define push(inst, name) push(avd, ctx, inst)
         |                                         ^~~~
   drivers/media/platform/apple/avd/avd-av1.c:315:30: note: in expansion of macro 'AV1_GM_TYPE'
     315 |                         push(AV1_GM_TYPE(gm->type[ref_idx]) |
         |                              ^~~~~~~~~~~
   drivers/media/platform/apple/avd/avd-av1.c: In function 'set_header':
   drivers/media/platform/apple/avd/avd-av1.c:586:47: warning: suggest parentheses around arithmetic in operand of '|' [-Wparentheses]
     586 |                         frame->upscaled_width - 1, "upscaled_width");
         |                         ~~~~~~~~~~~~~~~~~~~~~~^~~
   drivers/media/platform/apple/avd/avd-inst.h:195:41: note: in definition of macro 'push'
     195 | #define push(inst, name) push(avd, ctx, inst)
         |                                         ^~~~
   cc1: some warnings being treated as errors


vim +/FIELD_PREP +115 drivers/media/platform/apple/avd/avd-av1.c

af81002d6674818 sofus 2026-08-02  113  
af81002d6674818 sofus 2026-08-02  114  #define AV1_GM_VALID(v)		FIELD_PREP(BIT(30), !!(v))
af81002d6674818 sofus 2026-08-02 @115  #define AV1_GM_TYPE(v)		FIELD_PREP(GENMASK(31, 30), v)
af81002d6674818 sofus 2026-08-02  116  #define AV1_GM_PARAM0(v)	FIELD_PREP(GENMASK(29, 15), v)
af81002d6674818 sofus 2026-08-02  117  #define AV1_GM_PARAM1(v)	FIELD_PREP(GENMASK(14, 0), v)
af81002d6674818 sofus 2026-08-02  118  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
