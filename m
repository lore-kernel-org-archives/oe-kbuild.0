Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863366;
	b=UfH8Wl474qN5kbk53E/1gS0NOqfdUHc/S27kV90OLJpKzGIrbFKw6Sy2Y71mkaq8bSj+
	 iBmHpx2ZUDGCrjJpUs2kTwyjq54sY6LaFfboQl0FX6pIP/9FLwZKOJSQotOX6kZc+1cbh
	 W6P/ep6+WKsKYwR+juyXE5px+WtWeCIRg6N8+mg76hvZOLceV9PD4xyyfZj2kCJi8iZ6x
	 rUam0EiGW/JBLC/IIWfn51Es85TTAk++WH+fEOdOPduZLttmLyrzKyGhWW01hXjlVc3XE
	 BLCLFKwD6dlhkbxi5inu6/pXCuXNmcDZ8c/iT5D7dLJm4CSgQezrCeiS8iEZmgpvTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lYZlfKDUjEgbvhJxM5hL73FJwUTrS/t6hhYR+NUd52A=;
	b=zoJmZ4Xm8HDHeMOc4nBPg9Cu1E/9uX2raV6YeUe/mYDCbunx/FnU42Srzu6TV2fX08b3
	 ftW+iCPPqZzlshY1c1AsebMgzA5RChJnO/2lV30d+Uw78nFsuAYjDJN99pDv2ic67P/xA
	 /XBjKHtyh1OepFLpBguRiXUstzSF3OqknyzMNn+5nwC5KUroEvQlg2Qb/fns9bgeRDF/4
	 CZVXeNTa8brnD+uYDYJPvIIKkuulGG4gDdwrom9XbYw0OWKEz/LUDyfJ3LYe+c7otyORZ
	 oMTJE5KkOsHoSCWg55Rg9dzIRl6DdUmZHdaeIfW8jiCO503OMIhP1ldlG6xgp5SA5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxJSpN0L;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544C7606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 04:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxJSpN0L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798863365; x=1830399365;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lYZlfKDUjEgbvhJxM5hL73FJwUTrS/t6hhYR+NUd52A=;
  b=NxJSpN0LtKUYwxBDDdALzI1JDhO2yMLcUPXPSMKsjDJBjF+UHEmZ/nVC
   V3TPtkuHGYPpwg1K8tsTzu/lKW+44nVboyhpbN0njRvrOH5Ghnf5N+y5y
   4XmfQebtPFI65SReW7qdIuaU9eim5RKdfNPDAGMZcxxu5IgMBTJinZQ6v
   v1XNfK5MnYoNTILKvDiZ1tFn2seF+tY6VAFAJl/hQgFhYBCCN5U9KMgTU
   yvm0O5ZdBE+hx0OWuEDcSaooG791TRqBWKFPaqVOiWvCGJDynroElCcEY
   THlx0xFJ5bVTdo4tTvhZRGs6E00ywQ+wtaA7uzwL7sv3U11poG+6/A71V
   w==;
X-CSE-ConnectionGUID: CdNVxZfMSUOR21sNAG8RUQ==
X-CSE-MsgGUID: 1Dt1OXTFQs+ooxknF0XiHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7597552"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7597552"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 20:16:04 -0800
X-CSE-ConnectionGUID: Ged9gH5YTsCRD3N71KHxJw==
X-CSE-MsgGUID: 6qe6zpVgQY6Wp1lllme29Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22806948"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 20:16:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjqXA-0000000018h-08bM;
	Sat, 02 Jan 2027 04:16:00 +0000
Date: Sat, 2 Jan 2027 05:15:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
Message-ID: <20270102050928.sYfPTLTC-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
References: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
TO: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
TO: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: linux-usb@vger.kernel.org
CC: linux-arm-msm@vger.kernel.org
CC: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

Hi Faisal,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 190437dbf86ed6ae20b8d57d45f9c559c49abfe9]

url:    https://github.com/intel-lab-lkp/linux/commits/Faisal-Hassan/usb-dwc3-Program-eUSB2-UTMI-opmode-in-host-mode/20261228-161540
base:   190437dbf86ed6ae20b8d57d45f9c559c49abfe9
patch link:    https://lore.kernel.org/r/20261228104540.2483332-1-faisal.hassan%40oss.qualcomm.com
patch subject: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102050928.sYfPTLTC-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102050928.sYfPTLTC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/usb/dwc3/core.c:133:1-20: __dwc3_enable_susphy() asserts &dwc->lock is held but lacks __must_hold(&dwc->lock) or __must_hold_shared(&dwc->lock)
>> drivers/usb/dwc3/core.c:174:1-20: dwc3_set_eusb2_host_opmode() asserts &dwc->lock is held but lacks __must_hold(&dwc->lock) or __must_hold_shared(&dwc->lock); check prototype

vim +174 drivers/usb/dwc3/core.c

6d735722063a94 Thinh Nguyen  2024-04-17  163  
79b921003caaa0 Faisal Hassan 2026-12-28  164  /*
79b921003caaa0 Faisal Hassan 2026-12-28  165   * eUSB2 PHYs need GUSB2PHYCFG.EUSB2OPMODE set in host mode for proper UTMI
79b921003caaa0 Faisal Hassan 2026-12-28  166   * signaling during USB2 test modes. The setting is optional in device mode,
79b921003caaa0 Faisal Hassan 2026-12-28  167   * so it is not cleared when switching to device mode.
79b921003caaa0 Faisal Hassan 2026-12-28  168   */
79b921003caaa0 Faisal Hassan 2026-12-28  169  void dwc3_set_eusb2_host_opmode(struct dwc3 *dwc)
79b921003caaa0 Faisal Hassan 2026-12-28  170  {
79b921003caaa0 Faisal Hassan 2026-12-28  171  	u32 reg;
79b921003caaa0 Faisal Hassan 2026-12-28  172  	int i;
79b921003caaa0 Faisal Hassan 2026-12-28  173  
79b921003caaa0 Faisal Hassan 2026-12-28 @174  	lockdep_assert_held(&dwc->lock);
79b921003caaa0 Faisal Hassan 2026-12-28  175  
79b921003caaa0 Faisal Hassan 2026-12-28  176  	for (i = 0; i < dwc->num_usb2_ports; i++) {
79b921003caaa0 Faisal Hassan 2026-12-28  177  		if (phy_get_type(dwc->usb2_generic_phy[i]) != PHY_TYPE_EUSB2)
79b921003caaa0 Faisal Hassan 2026-12-28  178  			continue;
79b921003caaa0 Faisal Hassan 2026-12-28  179  
79b921003caaa0 Faisal Hassan 2026-12-28  180  		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
79b921003caaa0 Faisal Hassan 2026-12-28  181  		reg |= DWC3_GUSB2PHYCFG_EUSB2OPMODE;
79b921003caaa0 Faisal Hassan 2026-12-28  182  		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
79b921003caaa0 Faisal Hassan 2026-12-28  183  	}
79b921003caaa0 Faisal Hassan 2026-12-28  184  }
79b921003caaa0 Faisal Hassan 2026-12-28  185  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
