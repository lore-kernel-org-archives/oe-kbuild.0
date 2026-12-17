Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488749;
	b=C1+4gHjzuU9f31a31IN9X7oQr924q9dr0MHZHoDEs3CtrSzraeC9Q3ScNE4JroM8LUED
	 XnplEmQF8QoSYJoYIF+xxnanqddt7dXic4NfRr9hPKzV6usZPx05IKf6CsrmBBCO/W/oU
	 IuBdTBSZ4Y6zA8slqH6O7U0aSAnvbb5UwlNpSDT0qktq2pB6mDvSRMNP1fjDgF4p/5mMi
	 BK8VjZMWdQrdzO6EeWk0OTgU58GI4er/dcG5b32vabE2JqPeejMsv5U4dWG+T2GCM+m/I
	 WRsW1K/5vV8CWMPwJqiuzAQsgW8hjGwjThg/vpZ57Pm9n1A4bh/MDeTyt3rq0IoX51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Aw8k1MURYN1TIIEJjQ9B7ZJuaCdjU9hjNjtDXZ+V29g=;
	b=IAlzH4E0x3/TOm5ECoESWNT/77+L/wlOKq24yRC0u8dEChFz73UZwALOV8tEM3uJTeWQ
	 8wEDTMMvfkhuiUb0hhnDjj6mNhpGSVEnYOOk1y/pDzg3penGfLCu/5JwzXfpgt084ayU8
	 MLedb8eBRP40iR457/p1YzLp99j6DuClFrFXWo4ugh2ubTdneloggFGLv/6Kbxu8s2s9N
	 dc3ZIRCfIN6avjzPTLPJayPmohBTSzi8MbQWzY54FyPgwJjrdwmgLFV3AOCWjG1AG6wdo
	 DmYW4GgapdCQxK0HqEu6OxPYVkUu4j78+lEoMf7YyVS8LKDikU6d7unuLGVCM6tFBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LlcBmMaU;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C8606A320
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 06:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LlcBmMaU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797488750; x=1829024750;
  h=date:from:to:cc:subject:message-id;
  bh=Aw8k1MURYN1TIIEJjQ9B7ZJuaCdjU9hjNjtDXZ+V29g=;
  b=LlcBmMaUXdfiWKjnkRBn0BsVnoDSh4czZAnNtha7/eJUAb/z6X1NEZdk
   bVY6r+aBaGp4pGDWfZfiO75qW0ySVDCKRJkHZkJGAqhikDZh3GxAEr97S
   WuBA1zpTQxE4WjcBzVHYhUoRbkDcV8Ltc7EbMipiVceFTYiIE3ZXrVxZ2
   Sc/bNor60ZTeuUPd4Qqskk/irLRdklTmTUlVvNrd+gLFzDfTZ5QBmktr3
   h86a5BgJ30+oS8KUI4H6MQIcPpG4DQy2e1dXlnu4eNOq9I3UUzV+bY+Bg
   IIGveC5RQn2cStZipynOYjqu0k8zP+ZYYgRRZkeYZ1d3j/fwBqZx6No99
   w==;
X-CSE-ConnectionGUID: YFlzOLopQL+6qoOm73/yGw==
X-CSE-MsgGUID: w2FtaRJXR6WV0HWz60F2VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6521453"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6521453"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:25:49 -0800
X-CSE-ConnectionGUID: J+8B7HJZR9emZliabyri6A==
X-CSE-MsgGUID: rRRAhYq5SMqoZrgyprhR3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17504824"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 22:25:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe4vx-0000000043p-1g2o;
	Thu, 17 Dec 2026 06:25:45 +0000
Date: Thu, 17 Dec 2026 07:25:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [android-common:upstream-wireless-next-main 0/2]
 drivers/net/phy/motorcomm.c:3458:31-43: opportunity for str_up_down(phydev ->
 link)
Message-ID: <20261217071531.WxkNUMGY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common upstream-wireless-next-main
head:   efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea
commit: 38150a87d4fc0e5bcb31e99b61ac7cd0e045bf2b [0/2] net: phy: motorcomm: add YT8831 2.5G PHY basic support
:::::: branch date: 13 hours ago
:::::: commit date: 13 days ago
config: x86_64-randconfig-2103-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217071531.WxkNUMGY-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261217071531.WxkNUMGY-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/phy/motorcomm.c:3458:31-43: opportunity for str_up_down(phydev -> link)

vim +3458 drivers/net/phy/motorcomm.c

b671105b88c3bb Frank Sae 2024-09-01  3423  
38150a87d4fc0e Frank.sae 2026-11-30  3424  /**
38150a87d4fc0e Frank.sae 2026-11-30  3425   * yt8831_read_status() -  determines the negotiated speed and duplex
38150a87d4fc0e Frank.sae 2026-11-30  3426   * @phydev: a pointer to a &struct phy_device
38150a87d4fc0e Frank.sae 2026-11-30  3427   *
38150a87d4fc0e Frank.sae 2026-11-30  3428   * Returns: 0 or negative errno code
38150a87d4fc0e Frank.sae 2026-11-30  3429   */
38150a87d4fc0e Frank.sae 2026-11-30  3430  static int yt8831_read_status(struct phy_device *phydev)
38150a87d4fc0e Frank.sae 2026-11-30  3431  {
38150a87d4fc0e Frank.sae 2026-11-30  3432  	int ret;
38150a87d4fc0e Frank.sae 2026-11-30  3433  	int val;
38150a87d4fc0e Frank.sae 2026-11-30  3434  
38150a87d4fc0e Frank.sae 2026-11-30  3435  	phydev->speed = SPEED_UNKNOWN;
38150a87d4fc0e Frank.sae 2026-11-30  3436  	phydev->duplex = DUPLEX_UNKNOWN;
38150a87d4fc0e Frank.sae 2026-11-30  3437  
38150a87d4fc0e Frank.sae 2026-11-30  3438  	ret = genphy_read_status(phydev);
38150a87d4fc0e Frank.sae 2026-11-30  3439  	if (ret < 0)
38150a87d4fc0e Frank.sae 2026-11-30  3440  		return ret;
38150a87d4fc0e Frank.sae 2026-11-30  3441  
38150a87d4fc0e Frank.sae 2026-11-30  3442  	ret = genphy_c45_read_status(phydev);
38150a87d4fc0e Frank.sae 2026-11-30  3443  	if (ret < 0)
38150a87d4fc0e Frank.sae 2026-11-30  3444  		return ret;
38150a87d4fc0e Frank.sae 2026-11-30  3445  
38150a87d4fc0e Frank.sae 2026-11-30  3446  	ret = phy_read(phydev, YTPHY_SPECIFIC_STATUS_REG);
38150a87d4fc0e Frank.sae 2026-11-30  3447  	if (ret < 0)
38150a87d4fc0e Frank.sae 2026-11-30  3448  		return ret;
38150a87d4fc0e Frank.sae 2026-11-30  3449  
38150a87d4fc0e Frank.sae 2026-11-30  3450  	val = ret;
38150a87d4fc0e Frank.sae 2026-11-30  3451  	if (val & YTPHY_SSR_LINK) {
38150a87d4fc0e Frank.sae 2026-11-30  3452  		phydev->link = true;
38150a87d4fc0e Frank.sae 2026-11-30  3453  		yt8821_adjust_status(phydev, val);
38150a87d4fc0e Frank.sae 2026-11-30  3454  	}
38150a87d4fc0e Frank.sae 2026-11-30  3455  
38150a87d4fc0e Frank.sae 2026-11-30  3456  	phydev_dbg(phydev,
38150a87d4fc0e Frank.sae 2026-11-30  3457  		"%s, phy addr: %d, link %s\n",
38150a87d4fc0e Frank.sae 2026-11-30 @3458  		__func__, phydev->mdio.addr, phydev->link ? "up" : "down");
38150a87d4fc0e Frank.sae 2026-11-30  3459  
38150a87d4fc0e Frank.sae 2026-11-30  3460  	val = ytphy_read_ext_with_lock(phydev, YT8831_CHIP_MODE_SEL);
38150a87d4fc0e Frank.sae 2026-11-30  3461  	if (val < 0)
38150a87d4fc0e Frank.sae 2026-11-30  3462  		return val;
38150a87d4fc0e Frank.sae 2026-11-30  3463  
38150a87d4fc0e Frank.sae 2026-11-30  3464  	if (FIELD_GET(YT8521_CCR_MODE_SEL_MASK, val) ==
38150a87d4fc0e Frank.sae 2026-11-30  3465  	    YT8821_CHIP_MODE_AUTO_BX2500_SGMII)
38150a87d4fc0e Frank.sae 2026-11-30  3466  		yt8821_update_interface(phydev);
38150a87d4fc0e Frank.sae 2026-11-30  3467  
38150a87d4fc0e Frank.sae 2026-11-30  3468  	return 0;
38150a87d4fc0e Frank.sae 2026-11-30  3469  }
38150a87d4fc0e Frank.sae 2026-11-30  3470  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
