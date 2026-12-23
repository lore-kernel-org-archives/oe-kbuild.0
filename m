Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063782;
	b=2RgyDGQGwgAft8dqW8BMK71aTKL90YVoyuaUNWXQVACfQ+ExWPxFuAxoTXeEr8IZNTgB
	 iSaa8jk2sRbl6prsq7omJrPPHSPx6uaC0rcJTQS76WwZMeiWAWljav3RG7wwhshWd6Vt1
	 RUI0siPwE1RDUwT97oG8mpv7+sWZRpZ0Df2wJG0TKeqHaI52kNEKegMxl+GNFKi/G1ccK
	 V6TINy2cABR4YGiR85oNPp70lQoYvYGXxHwIVtY4xEMOHLmvLxpmSMgxrYB1jUbY0x5KO
	 GJB5oL7BY7tzV2bAjVAyf9jbf+/ohV6siNb41S27poHtwb5T0dWfHOkkibZljKq1Mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063782;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+Ln1vPr0gFdsqgHmGiArO+4Za59kyQEeq7fxmEDGjWY=;
	b=5sa3bKEWuLQ9NsYOgbHmnekafTyqB86VVksbyzUIsqIRd51ErCdOglNfOmhLHk/Lqzt9
	 yJZb2GT7HOXk4o+AxN+kMLH81czqrcMyhSr7vmkxN+m4lH/uMqRZ52SUWgRXptZZ/CE/4
	 Ir3C7J6rEDduZ5FI8i8QWuzpF7flMHVsmS5uj5wur1GVKcV1wNSRWrCh70gBJS3FuC+rK
	 KFWTRv0dh9jwVeMN0hwR1NJ4V+J64884LLofuPMiMbfaxg6BZ36XC5i/MnUbE5rPGJbpr
	 bsZv5goD0wsAWPwIkw+Glbb0r/PHby2/Jk7Dy9tP53K9M6jX89D7kpWHf+HERLxEXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PrYSy2iY;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8544E606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 22:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8544E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PrYSy2iY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798063782; x=1829599782;
  h=date:from:to:cc:subject:message-id;
  bh=+Ln1vPr0gFdsqgHmGiArO+4Za59kyQEeq7fxmEDGjWY=;
  b=PrYSy2iYiDfa1gP+g2CHWnB8/4BVEBbI2a4siNs/yzh1uwciSyBiuxYt
   Y9nasaOkh1T/Pbar9mi54w/pcvfgHdUEVxEWA/zRPO8RePVBdYhNxm2uq
   FEJPpYitMAra6fUqgWQnB3h8cXiz5A3VIWRds6FR5YlZsUEpFBjr40S5k
   dmpyjHmImmXt8VkZyQ9f0Mn+yBziNdQZ3sNEKfNX8NcOA+H7HfMXFwOQu
   xCCwZNS3kIzpz08NT/chne5WTa+av8Zwk5LSEwBS9hUN0TIoIt+Xln5Ur
   OQB88ZrM62ZlQ5amF9INOR1OpD+rXN7SCDVlpc5zvu+1YbEjTBgniJ4Ya
   w==;
X-CSE-ConnectionGUID: k3bw4kkgSaO+XNtTxCXong==
X-CSE-MsgGUID: h5kqsX65SYa1cEfuptxr/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7184307"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7184307"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:09:42 -0800
X-CSE-ConnectionGUID: JWeKRH9ESDWFAqwqITY9mg==
X-CSE-MsgGUID: pDWO+eyPR7WH2uNfmW/MEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19112294"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 23 Dec 2026 14:09:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgUWf-000000001Ux-442S;
	Wed, 23 Dec 2026 22:09:37 +0000
Date: Wed, 23 Dec 2026 23:08:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android13-5.15 2/2]
 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c:11209:41: warning: left
 shift of negative value
Message-ID: <20261223230755.Dm6uwj99-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   f0804c70c8ba1d2b6e84a49c7d7c0e04be05e37b
commit: dc88d019ea6936e6219d23f9d839ca4267510257 [2/2] Kbuild: move to -std=gnu11
:::::: branch date: 28 hours ago
:::::: commit date: 4 weeks ago
config: arm64-randconfig-2006-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223230755.Dm6uwj99-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223230755.Dm6uwj99-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223230755.Dm6uwj99-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c: In function 'bnx2x_54618se_config_init':
>> drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c:11209:41: warning: left shift of negative value [-Wshift-negative-value]
      vars->eee_status &= ~SHMEM_EEE_1G_ADV <<
                                            ^~
--
   In file included from include/linux/swab.h:5,
                    from include/uapi/linux/byteorder/little_endian.h:14,
                    from include/linux/byteorder/little_endian.h:5,
                    from arch/arm64/include/uapi/asm/byteorder.h:23,
                    from include/asm-generic/bitops/le.h:7,
                    from arch/arm64/include/asm/bitops.h:29,
                    from include/linux/bitops.h:35,
                    from include/linux/kernel.h:13,
                    from include/linux/list.h:9,
                    from include/linux/module.h:12,
                    from net/netfilter/xt_hashlimit.c:13:
   net/netfilter/xt_hashlimit.c: In function 'maskl':
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:118:32: note: in definition of macro '__swab32'
     (__builtin_constant_p((__u32)(x)) ? \
                                   ^
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:19:12: note: in definition of macro '___constant_swab32'
     (((__u32)(x) & (__u32)0x000000ffUL) << 24) |  \
               ^
   include/uapi/linux/byteorder/little_endian.h:40:43: note: in expansion of macro '__swab32'
    #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
                                              ^~~~~~~~
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:20:12: note: in definition of macro '___constant_swab32'
     (((__u32)(x) & (__u32)0x0000ff00UL) <<  8) |  \
               ^
   include/uapi/linux/byteorder/little_endian.h:40:43: note: in expansion of macro '__swab32'
    #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
                                              ^~~~~~~~
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:21:12: note: in definition of macro '___constant_swab32'
     (((__u32)(x) & (__u32)0x00ff0000UL) >>  8) |  \
               ^
   include/uapi/linux/byteorder/little_endian.h:40:43: note: in expansion of macro '__swab32'
    #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
                                              ^~~~~~~~
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:22:12: note: in definition of macro '___constant_swab32'
     (((__u32)(x) & (__u32)0xff000000UL) >> 24)))
               ^
   include/uapi/linux/byteorder/little_endian.h:40:43: note: in expansion of macro '__swab32'
    #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
                                              ^~~~~~~~
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~
>> net/netfilter/xt_hashlimit.c:610:33: warning: left shift of negative value [-Wshift-negative-value]
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                                    ^~
   include/uapi/linux/swab.h:120:12: note: in definition of macro '__swab32'
     __fswab32(x))
               ^
   include/linux/byteorder/generic.h:134:21: note: in expansion of macro '__cpu_to_be32'
    #define ___htonl(x) __cpu_to_be32(x)
                        ^~~~~~~~~~~~~
   include/linux/byteorder/generic.h:139:18: note: in expansion of macro '___htonl'
    #define htonl(x) ___htonl(x)
                     ^~~~~~~~
   net/netfilter/xt_hashlimit.c:610:13: note: in expansion of macro 'htonl'
     return l ? htonl(ntohl(a) & ~0 << (32 - l)) : 0;
                ^~~~~


vim +11209 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c

5c107fda9698bba drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2012-09-13  11033  
3e19d1f2654ffd0 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Kees Cook    2019-11-14  11034  static void bnx2x_54618se_config_init(struct bnx2x_phy *phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11035  				      struct link_params *params,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11036  				      struct link_vars *vars)
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11037  {
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11038  	struct bnx2x *bp = params->bp;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11039  	u8 port;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11040  	u16 autoneg_val, an_1000_val, an_10_100_val, fc_val, temp;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11041  	u32 cfg_pin;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11042  
52c4d6c4b543574 drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11043  	DP(NETIF_MSG_LINK, "54618SE cfg init\n");
d231023eb17134e drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-06-20  11044  	usleep_range(1000, 2000);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11045  
8f73f0b97208d9e drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2012-04-03  11046  	/* This works with E3 only, no need to check the chip
2f751a805e35dcf drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2011-11-28  11047  	 * before determining the port.
2f751a805e35dcf drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2011-11-28  11048  	 */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11049  	port = params->port;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11050  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11051  	cfg_pin = (REG_RD(bp, params->shmem_base +
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11052  			offsetof(struct shmem_region,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11053  			dev_info.port_hw_config[port].e3_cmn_pin_cfg)) &
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11054  			PORT_HW_CFG_E3_PHY_RESET_MASK) >>
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11055  			PORT_HW_CFG_E3_PHY_RESET_SHIFT;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11056  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11057  	/* Drive pin high to bring the GPHY out of reset. */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11058  	bnx2x_set_cfg_pin(bp, cfg_pin, 1);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11059  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11060  	/* wait for GPHY to reset */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11061  	msleep(50);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11062  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11063  	/* reset phy */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11064  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11065  			 MDIO_PMA_REG_CTRL, 0x8000);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11066  	bnx2x_wait_reset_complete(bp, phy, params);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11067  
8f73f0b97208d9e drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2012-04-03  11068  	/* Wait for GPHY to reset */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11069  	msleep(50);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11070  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11071  
5c107fda9698bba drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2012-09-13  11072  	bnx2x_54618se_specific_func(phy, params, PHY_INIT);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11073  	/* Flip the signal detect polarity (set 0x1c.0x1e[8]). */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11074  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11075  			MDIO_REG_GPHY_SHADOW,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11076  			MDIO_REG_GPHY_SHADOW_AUTO_DET_MED);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11077  	bnx2x_cl22_read(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11078  			MDIO_REG_GPHY_SHADOW,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11079  			&temp);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11080  	temp |= MDIO_REG_GPHY_SHADOW_INVERT_FIB_SD;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11081  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11082  			MDIO_REG_GPHY_SHADOW,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11083  			MDIO_REG_GPHY_SHADOW_WR_ENA | temp);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11084  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11085  	/* Set up fc */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11086  	/* Please refer to Table 28B-3 of 802.3ab-1999 spec. */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11087  	bnx2x_calc_ieee_aneg_adv(phy, params, &vars->ieee_fc);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11088  	fc_val = 0;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11089  	if ((vars->ieee_fc & MDIO_COMBO_IEEE0_AUTO_NEG_ADV_PAUSE_ASYMMETRIC) ==
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11090  			MDIO_COMBO_IEEE0_AUTO_NEG_ADV_PAUSE_ASYMMETRIC)
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11091  		fc_val |= MDIO_AN_REG_ADV_PAUSE_ASYMMETRIC;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11092  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11093  	if ((vars->ieee_fc & MDIO_COMBO_IEEE0_AUTO_NEG_ADV_PAUSE_BOTH) ==
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11094  			MDIO_COMBO_IEEE0_AUTO_NEG_ADV_PAUSE_BOTH)
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11095  		fc_val |= MDIO_AN_REG_ADV_PAUSE_PAUSE;
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11096  
d231023eb17134e drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-06-20  11097  	/* Read all advertisement */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11098  	bnx2x_cl22_read(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11099  			0x09,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11100  			&an_1000_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11101  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11102  	bnx2x_cl22_read(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11103  			0x04,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11104  			&an_10_100_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11105  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11106  	bnx2x_cl22_read(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11107  			MDIO_PMA_REG_CTRL,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11108  			&autoneg_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11109  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11110  	/* Disable forced speed */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11111  	autoneg_val &= ~((1<<6) | (1<<8) | (1<<9) | (1<<12) | (1<<13));
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11112  	an_10_100_val &= ~((1<<5) | (1<<6) | (1<<7) | (1<<8) | (1<<10) |
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11113  			   (1<<11));
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11114  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11115  	if (((phy->req_line_speed == SPEED_AUTO_NEG) &&
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11116  	     (phy->speed_cap_mask &
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11117  	      PORT_HW_CFG_SPEED_CAPABILITY_D0_1G)) ||
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11118  	    (phy->req_line_speed == SPEED_1000)) {
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11119  		an_1000_val |= (1<<8);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11120  		autoneg_val |= (1<<9 | 1<<12);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11121  		if (phy->req_duplex == DUPLEX_FULL)
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11122  			an_1000_val |= (1<<9);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11123  		DP(NETIF_MSG_LINK, "Advertising 1G\n");
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11124  	} else
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11125  		an_1000_val &= ~((1<<8) | (1<<9));
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11126  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11127  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11128  			0x09,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11129  			an_1000_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11130  	bnx2x_cl22_read(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11131  			0x09,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11132  			&an_1000_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11133  
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11134  	/* Advertise 10/100 link speed */
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11135  	if (phy->req_line_speed == SPEED_AUTO_NEG) {
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11136  		if (phy->speed_cap_mask &
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11137  		    PORT_HW_CFG_SPEED_CAPABILITY_D0_10M_HALF) {
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11138  			an_10_100_val |= (1<<5);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11139  			autoneg_val |= (1<<9 | 1<<12);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11140  			DP(NETIF_MSG_LINK, "Advertising 10M-HD\n");
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11141  		}
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11142  		if (phy->speed_cap_mask &
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11143  		    PORT_HW_CFG_SPEED_CAPABILITY_D0_10M_FULL) {
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11144  			an_10_100_val |= (1<<6);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11145  			autoneg_val |= (1<<9 | 1<<12);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11146  			DP(NETIF_MSG_LINK, "Advertising 10M-FD\n");
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11147  		}
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11148  		if (phy->speed_cap_mask &
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11149  		    PORT_HW_CFG_SPEED_CAPABILITY_D0_100M_HALF) {
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11150  			an_10_100_val |= (1<<7);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11151  			autoneg_val |= (1<<9 | 1<<12);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11152  			DP(NETIF_MSG_LINK, "Advertising 100M-HD\n");
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11153  		}
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11154  		if (phy->speed_cap_mask &
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11155  		    PORT_HW_CFG_SPEED_CAPABILITY_D0_100M_FULL) {
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11156  			an_10_100_val |= (1<<8);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11157  			autoneg_val |= (1<<9 | 1<<12);
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11158  			DP(NETIF_MSG_LINK, "Advertising 100M-FD\n");
a429ec239cbc42d drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yaniv Rosner 2014-01-01  11159  		}
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11160  	}
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11161  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11162  	/* Only 10/100 are allowed to work in FORCE mode */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11163  	if (phy->req_line_speed == SPEED_100) {
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11164  		autoneg_val |= (1<<13);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11165  		/* Enabled AUTO-MDIX when autoneg is disabled */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11166  		bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11167  				0x18,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11168  				(1<<15 | 1<<9 | 7<<0));
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11169  		DP(NETIF_MSG_LINK, "Setting 100M force\n");
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11170  	}
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11171  	if (phy->req_line_speed == SPEED_10) {
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11172  		/* Enabled AUTO-MDIX when autoneg is disabled */
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11173  		bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11174  				0x18,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11175  				(1<<15 | 1<<9 | 7<<0));
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11176  		DP(NETIF_MSG_LINK, "Setting 10M force\n");
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11177  	}
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11178  
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11179  	if ((phy->flags & FLAGS_EEE) && bnx2x_eee_has_cap(params)) {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11180  		int rc;
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11181  
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11182  		bnx2x_cl22_write(bp, phy, MDIO_REG_GPHY_EXP_ACCESS,
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11183  				 MDIO_REG_GPHY_EXP_ACCESS_TOP |
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11184  				 MDIO_REG_GPHY_EXP_TOP_2K_BUF);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11185  		bnx2x_cl22_read(bp, phy, MDIO_REG_GPHY_EXP_ACCESS_GATE, &temp);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11186  		temp &= 0xfffe;
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11187  		bnx2x_cl22_write(bp, phy, MDIO_REG_GPHY_EXP_ACCESS_GATE, temp);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11188  
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11189  		rc = bnx2x_eee_initial_config(params, vars, SHMEM_EEE_1G_ADV);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11190  		if (rc) {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11191  			DP(NETIF_MSG_LINK, "Failed to configure EEE timers\n");
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11192  			bnx2x_eee_disable(phy, params, vars);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11193  		} else if ((params->eee_mode & EEE_MODE_ADV_LPI) &&
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11194  			   (phy->req_duplex == DUPLEX_FULL) &&
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11195  			   (bnx2x_eee_calc_timer(params) ||
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11196  			    !(params->eee_mode & EEE_MODE_ENABLE_LPI))) {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11197  			/* Need to advertise EEE only when requested,
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11198  			 * and either no LPI assertion was requested,
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11199  			 * or it was requested and a valid timer was set.
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11200  			 * Also notice full duplex is required for EEE.
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11201  			 */
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11202  			bnx2x_eee_advertise(phy, params, vars,
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11203  					    SHMEM_EEE_1G_ADV);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11204  		} else {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11205  			DP(NETIF_MSG_LINK, "Don't Advertise 1GBase-T EEE\n");
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11206  			bnx2x_eee_disable(phy, params, vars);
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11207  		}
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11208  	} else {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10 @11209  		vars->eee_status &= ~SHMEM_EEE_1G_ADV <<
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11210  				    SHMEM_EEE_SUPPORTED_SHIFT;
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11211  
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11212  		if (phy->flags & FLAGS_EEE) {
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11213  			/* Handle legacy auto-grEEEn */
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11214  			if (params->feature_config_flags &
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11215  			    FEATURE_CONFIG_AUTOGREEEN_ENABLED) {
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11216  				temp = 6;
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11217  				DP(NETIF_MSG_LINK, "Enabling Auto-GrEEEn\n");
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11218  			} else {
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11219  				temp = 0;
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11220  				DP(NETIF_MSG_LINK, "Don't Adv. EEE\n");
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11221  			}
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11222  			bnx2x_cl45_write(bp, phy, MDIO_AN_DEVAD,
26964bb72afd031 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c Yuval Mintz  2012-09-10  11223  					 MDIO_AN_REG_EEE_ADV, temp);
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11224  		}
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11225  	}
a89a1d4a738668c drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-07-05  11226  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11227  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11228  			0x04,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11229  			an_10_100_val | fc_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11230  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11231  	if (phy->req_duplex == DUPLEX_FULL)
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11232  		autoneg_val |= (1<<8);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11233  
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11234  	bnx2x_cl22_write(bp, phy,
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11235  			MDIO_PMA_REG_CTRL, autoneg_val);
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11236  }
6583e33baefbe4d drivers/net/bnx2x/bnx2x_link.c                   Yaniv Rosner 2011-06-14  11237  

:::::: The code at line 11209 was first introduced by commit
:::::: 26964bb72afd0310c17750c002eebbf022db3b19 bnx2x: use native EEE instead of auto-greeen

:::::: TO: Yuval Mintz <yuvalmin@broadcom.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
