Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755986;
	b=5Z2z3ZDli5Y24PT7sW/ooyUxgr4pDJxrFKsNkqeAJdzSd127lht4NYAr18nHDMpubjXK
	 BMuVkhqOkp0zIK5zcKDA7IjL4Pu6s1yWYSLHxcBYOHXV7Lo4IWtKCF3NpuscarDTZVy7T
	 KTJbWJA9Iftq2CnEM//FARBUlJXhPJnyE6ISJtb/+mI4slinjkueoZfegK+pHPaB3uC7h
	 4vRZsN2Pmm1JQRzNJyXb97nxcQT1vjG1gBeAlqFxwgV37VSeXQMNGG/AxagwGDbRtXRYu
	 Y3Beh58eR88juEHT5h8udEILDKpPFRUeDw2GLRCr6x+Mtwt/ztK1mzEBX2jD2thXsmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=UjRbDCh/whj+xz04e2qdlRNh8RT6JPXC2YJ1QqVQsP4=;
	b=DTQMO5q3lacndPfnZtyFILZAIqYbbvala9FCZaVWRo4s5oOv+yMmhg7fQnZmCZUn/yqa
	 6l5in48MXI7rHrvVabTxmvpnvz2OO7PXcaaSigOrf0Y0SrxkeVrgrzUtbbOikqsrTYFI1
	 Y4mcqMNz0SJD8a9Ied57dNLrcl3RZsdm/D3rQj8xTdANFZqWbUao2CSJdEyG0LrCMPodQ
	 lUNY9fvtKQAxJPcSlaOT527NegtioveqWD7036w5bWxX6RN4IE29TNOhiO1NX34TbNNDl
	 HgyLtDKKZDXMugXquC4kgTZGlrGNUSNidO/FftFXGGdzfSNkgvpT03znj0EzdqrDOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wc6Ab4uS;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A46E606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 22:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A46E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wc6Ab4uS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755986; x=1830291986;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=MY440OsQxCakz2fE/T2kKg8inJ5uEGb1+GF7OKU3Bus=;
  b=Wc6Ab4uSS21be0FzCkyULubJXv9CZ6ADe3cR+A9T+IL4VM9haWOaTi/2
   EHJi1t4PBBMxA7+Yz5bCXTX4si3uoLynMEtxEM+hxRBg8I+AGQA82RZjO
   Sk0EcgmNW6jQJ+6GO01xjrLoEq7EJqaxLX65yy2ufmVWvpNdoOwZmiSAO
   OwOdLKriF/lq9tHKUuTRpAYgHb0PgfUiCiIKiUtWKj8Et03Azhwvplokx
   zpf94RRVWgGKnTyJ/MMkRrg0jYP5s9n9C7MOyNQXy7b4zpOAhoyE8Bplw
   1ZUOZbU6g8HgNOBy7FHyeYIffCUMtLqWT+m5Esj+a17ja3MNg8oJCVfB/
   w==;
X-CSE-ConnectionGUID: JQGIDL2QSnKlKm+oN809LA==
X-CSE-MsgGUID: eYJTkYl4R/+8TyCpcls6aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1302173"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="1302173"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:26:25 -0800
X-CSE-ConnectionGUID: fM6pyD2oR9yuJH4k8KXnuQ==
X-CSE-MsgGUID: 8DbQEXT5TCKaMCuYcX00Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21663465"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 14:26:24 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjObF-000000000dh-1Pmh;
	Thu, 31 Dec 2026 22:26:21 +0000
Date: Thu, 31 Dec 2026 23:26:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
Message-ID: <20261231232313.foxHl239-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231091050.539312-5-kyle.switch@motor-comm.com>
References: <20261231091050.539312-5-kyle.switch@motor-comm.com>
TO: Kyle Switch <kyle.switch@motor-comm.com>

Hi Kyle,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyle-Switch/dt-bindings-net-Document-Motorcomm-YT8824-PHY-package/20261231-171047
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261231091050.539312-5-kyle.switch%40motor-comm.com
patch subject: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad 2.5GbE phy
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: alpha-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231232313.foxHl239-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261231232313.foxHl239-lkp@intel.com/

smatch warnings:
drivers/net/phy/motorcomm.c:4751 yt8824_config_utp_init_paged() warn: missing unwind goto?

vim +4751 drivers/net/phy/motorcomm.c

c7d17e9e3359ac Kyle Switch 2026-12-31  4718  
c7d17e9e3359ac Kyle Switch 2026-12-31  4719  /**
c7d17e9e3359ac Kyle Switch 2026-12-31  4720   * yt8824_config_utp_init_paged() - config phy8824 utp init
c7d17e9e3359ac Kyle Switch 2026-12-31  4721   * @phydev: target phy_device struct
c7d17e9e3359ac Kyle Switch 2026-12-31  4722   *
c7d17e9e3359ac Kyle Switch 2026-12-31  4723   * UTP ext register space starts at 0x0 and is private to each UTP.
c7d17e9e3359ac Kyle Switch 2026-12-31  4724   * UTP top ext register space starts at 0xa000 and is shared by
c7d17e9e3359ac Kyle Switch 2026-12-31  4725   * adjacent UTP pairs: UTP0/UTP1 share one address space, and
c7d17e9e3359ac Kyle Switch 2026-12-31  4726   * UTP2/UTP3 share another.
c7d17e9e3359ac Kyle Switch 2026-12-31  4727   *
c7d17e9e3359ac Kyle Switch 2026-12-31  4728   * Returns: 0 or negative errno code
c7d17e9e3359ac Kyle Switch 2026-12-31  4729   */
c7d17e9e3359ac Kyle Switch 2026-12-31  4730  static int yt8824_config_utp_init_paged(struct phy_device *phydev)
c7d17e9e3359ac Kyle Switch 2026-12-31  4731  {
c7d17e9e3359ac Kyle Switch 2026-12-31  4732  	int ctrl = 0;
c7d17e9e3359ac Kyle Switch 2026-12-31  4733  	int mask = 0;
c7d17e9e3359ac Kyle Switch 2026-12-31  4734  	int ret = 0;
c7d17e9e3359ac Kyle Switch 2026-12-31  4735  	int val = 0;
c7d17e9e3359ac Kyle Switch 2026-12-31  4736  	int r;
c7d17e9e3359ac Kyle Switch 2026-12-31  4737  
c7d17e9e3359ac Kyle Switch 2026-12-31  4738  	/*
c7d17e9e3359ac Kyle Switch 2026-12-31  4739  	 * No SerDes isolate workaround here: this runs only from
c7d17e9e3359ac Kyle Switch 2026-12-31  4740  	 * yt8824_config_init(), before the shared lane is active, and
c7d17e9e3359ac Kyle Switch 2026-12-31  4741  	 * yt8824_soft_reset() at the end of config_init applies the full
c7d17e9e3359ac Kyle Switch 2026-12-31  4742  	 * isolate/softreset sequence. Do not call this outside the
c7d17e9e3359ac Kyle Switch 2026-12-31  4743  	 * config_init path without adding the workaround.
c7d17e9e3359ac Kyle Switch 2026-12-31  4744  	 */
c7d17e9e3359ac Kyle Switch 2026-12-31  4745  	ret = yt8824_power_down(phydev);
c7d17e9e3359ac Kyle Switch 2026-12-31  4746  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4747  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4748  
c7d17e9e3359ac Kyle Switch 2026-12-31  4749  	ret = phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
c7d17e9e3359ac Kyle Switch 2026-12-31  4750  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31 @4751  		return ret;
c7d17e9e3359ac Kyle Switch 2026-12-31  4752  
c7d17e9e3359ac Kyle Switch 2026-12-31  4753  	/* write protecting */
c7d17e9e3359ac Kyle Switch 2026-12-31  4754  	mask = YT8824_WRITE_PROTECT;
c7d17e9e3359ac Kyle Switch 2026-12-31  4755  	ctrl = YT8824_WRITE_PROTECT;
c7d17e9e3359ac Kyle Switch 2026-12-31  4756  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4757  					 YT8824_WRITE_PROTECT_CAL_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4758  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4759  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4760  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4761  
c7d17e9e3359ac Kyle Switch 2026-12-31  4762  	/* idle err detect enable */
c7d17e9e3359ac Kyle Switch 2026-12-31  4763  	ctrl = YT8824_IDLE_DETECT;
c7d17e9e3359ac Kyle Switch 2026-12-31  4764  	mask = YT8824_IDLE_DETECT;
c7d17e9e3359ac Kyle Switch 2026-12-31  4765  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4766  					 YT8824_IDLE_CTRL_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4767  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4768  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4769  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4770  
c7d17e9e3359ac Kyle Switch 2026-12-31  4771  	/* optimized 2.5G long cable performance */
c7d17e9e3359ac Kyle Switch 2026-12-31  4772  	ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR_2500, 0x50);
c7d17e9e3359ac Kyle Switch 2026-12-31  4773  	ctrl |= FIELD_PREP(YT8824_TRACE_MED_GAIN_THR_2500, 0x38);
c7d17e9e3359ac Kyle Switch 2026-12-31  4774  	mask = YT8824_TRACE_LNG_GAIN_THR_2500 |
c7d17e9e3359ac Kyle Switch 2026-12-31  4775  	       YT8824_TRACE_MED_GAIN_THR_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  4776  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4777  					 YT8824_TRACE_GAIN_THR_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4778  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4779  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4780  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4781  
c7d17e9e3359ac Kyle Switch 2026-12-31  4782  	ctrl = FIELD_PREP(YT8824_PRM_LARGE_SLAVE_2500, 0x68);
c7d17e9e3359ac Kyle Switch 2026-12-31  4783  	mask = YT8824_PRM_LARGE_SLAVE_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  4784  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4785  					 YT8824_PRM_LONG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4786  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4787  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4788  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4789  
c7d17e9e3359ac Kyle Switch 2026-12-31  4790  	ctrl = FIELD_PREP(YT8824_PRM_SMALL_LNG_2500, 0xa0);
c7d17e9e3359ac Kyle Switch 2026-12-31  4791  	mask = YT8824_PRM_SMALL_LNG_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  4792  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4793  					 YT8824_PRM_SMALL_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4794  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4795  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4796  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4797  
c7d17e9e3359ac Kyle Switch 2026-12-31  4798  	/* optimized fast retrain */
c7d17e9e3359ac Kyle Switch 2026-12-31  4799  	ctrl = FIELD_PREP(YT8824_LINK_FAIL_SIG, 0x21);
c7d17e9e3359ac Kyle Switch 2026-12-31  4800  	mask = YT8824_LINK_FAIL_SIG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4801  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4802  					 YT8824_FAST_RETRAIN_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4803  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4804  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4805  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4806  
c7d17e9e3359ac Kyle Switch 2026-12-31  4807  	ctrl = FIELD_PREP(YT8824_EN_GATE_GMII_CLK, 0);
c7d17e9e3359ac Kyle Switch 2026-12-31  4808  	mask = YT8824_EN_GATE_GMII_CLK;
c7d17e9e3359ac Kyle Switch 2026-12-31  4809  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4810  					 YT8824_EN_GATE_CTRL_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4811  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4812  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4813  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4814  
c7d17e9e3359ac Kyle Switch 2026-12-31  4815  	/* 2.5G PMA tone */
c7d17e9e3359ac Kyle Switch 2026-12-31  4816  	ctrl = FIELD_PREP(YT8824_DAC_BIAS_CFG_2500, 0xa);
c7d17e9e3359ac Kyle Switch 2026-12-31  4817  	mask = YT8824_DAC_BIAS_CFG_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  4818  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4819  					 YT8824_DAC_BIAS_CFG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4820  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4821  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4822  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4823  
c7d17e9e3359ac Kyle Switch 2026-12-31  4824  	/* optimized 2.5G PMA */
c7d17e9e3359ac Kyle Switch 2026-12-31  4825  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CH2, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4826  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH3, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4827  	mask = YT8824_DAC_IMID_CH2 | YT8824_DAC_IMID_CH3;
c7d17e9e3359ac Kyle Switch 2026-12-31  4828  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4829  					 YT8824_DAC_IMID_CFG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4830  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4831  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4832  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4833  
c7d17e9e3359ac Kyle Switch 2026-12-31  4834  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CH0, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4835  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH1, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4836  	mask = YT8824_DAC_IMID_CH0 | YT8824_DAC_IMID_CH1;
c7d17e9e3359ac Kyle Switch 2026-12-31  4837  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4838  					 YT8824_DAC_IMID_CFG1_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4839  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4840  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4841  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4842  
c7d17e9e3359ac Kyle Switch 2026-12-31  4843  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH2, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4844  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH3, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4845  	mask = YT8824_DAC_IMSB_CH2 | YT8824_DAC_IMSB_CH3;
c7d17e9e3359ac Kyle Switch 2026-12-31  4846  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4847  					 YT8824_DAC_IMSB_CFG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4848  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4849  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4850  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4851  
c7d17e9e3359ac Kyle Switch 2026-12-31  4852  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH0, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4853  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH1, 0x39);
c7d17e9e3359ac Kyle Switch 2026-12-31  4854  	mask = YT8824_DAC_IMSB_CH0 | YT8824_DAC_IMSB_CH1;
c7d17e9e3359ac Kyle Switch 2026-12-31  4855  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4856  					 YT8824_DAC_IMSB_CFG1_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4857  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4858  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4859  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4860  
c7d17e9e3359ac Kyle Switch 2026-12-31  4861  	/* optimized 1000M cable length threshold */
c7d17e9e3359ac Kyle Switch 2026-12-31  4862  	ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR, 0x2b);
c7d17e9e3359ac Kyle Switch 2026-12-31  4863  	mask = YT8824_TRACE_LNG_GAIN_THR;
c7d17e9e3359ac Kyle Switch 2026-12-31  4864  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4865  					 YT8824_TRACE_LNG_GAIN_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4866  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4867  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4868  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4869  
c7d17e9e3359ac Kyle Switch 2026-12-31  4870  	ctrl = FIELD_PREP(YT8824_TRACE_MED_GAIN_THR, 0x1d);
c7d17e9e3359ac Kyle Switch 2026-12-31  4871  	mask = YT8824_TRACE_MED_GAIN_THR;
c7d17e9e3359ac Kyle Switch 2026-12-31  4872  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4873  					 YT8824_TRACE_MED_GAIN_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4874  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4875  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4876  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4877  
c7d17e9e3359ac Kyle Switch 2026-12-31  4878  	/* 100M PMA amplitude */
c7d17e9e3359ac Kyle Switch 2026-12-31  4879  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CH3_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4880  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH2_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4881  	mask = YT8824_DAC_IMID_CH3_ORG | YT8824_DAC_IMID_CH2_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4882  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4883  					 YT8824_DAC_IMID_CH2_CH3_CFG_ORG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4884  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4885  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4886  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4887  
c7d17e9e3359ac Kyle Switch 2026-12-31  4888  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CH1_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4889  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH0_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4890  	mask = YT8824_DAC_IMID_CH1_ORG | YT8824_DAC_IMID_CH0_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4891  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4892  					 YT8824_DAC_IMID_CH0_CH1_CFG_ORG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4893  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4894  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4895  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4896  
c7d17e9e3359ac Kyle Switch 2026-12-31  4897  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH3_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4898  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH2_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4899  	mask = YT8824_DAC_IMSB_CH2_ORG | YT8824_DAC_IMSB_CH3_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4900  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4901  					 YT8824_DAC_IMSB_CH2_CH3_CFG_ORG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4902  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4903  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4904  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4905  
c7d17e9e3359ac Kyle Switch 2026-12-31  4906  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH1_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4907  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH0_ORG, 0x45);
c7d17e9e3359ac Kyle Switch 2026-12-31  4908  	mask = YT8824_DAC_IMSB_CH1_ORG | YT8824_DAC_IMSB_CH0_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4909  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4910  					 YT8824_DAC_IMSB_CH0_CH1_CFG_ORG_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4911  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4912  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4913  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4914  
c7d17e9e3359ac Kyle Switch 2026-12-31  4915  	/* optimized 100M cable length threshold */
c7d17e9e3359ac Kyle Switch 2026-12-31  4916  	ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR_100, 0x2A);
c7d17e9e3359ac Kyle Switch 2026-12-31  4917  	ctrl |= FIELD_PREP(YT8824_TRACE_MED_GAIN_THR_100, 0x1D);
c7d17e9e3359ac Kyle Switch 2026-12-31  4918  	mask = YT8824_TRACE_LNG_GAIN_THR_100 | YT8824_TRACE_MED_GAIN_THR_100;
c7d17e9e3359ac Kyle Switch 2026-12-31  4919  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4920  					 YT8824_TRACE_LNG_GAIN_100_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4921  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4922  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4923  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4924  
c7d17e9e3359ac Kyle Switch 2026-12-31  4925  	ctrl = FIELD_PREP(YT8824_CABLE_VSHT_THR_S, 0x36);
c7d17e9e3359ac Kyle Switch 2026-12-31  4926  	mask = YT8824_CABLE_VSHT_THR_S;
c7d17e9e3359ac Kyle Switch 2026-12-31  4927  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_CABLE_VSHT_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4928  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4929  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4930  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4931  
c7d17e9e3359ac Kyle Switch 2026-12-31  4932  	/* 10M PMA amplitude */
c7d17e9e3359ac Kyle Switch 2026-12-31  4933  	ctrl = FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH3_10, 0x18);
c7d17e9e3359ac Kyle Switch 2026-12-31  4934  	ctrl |= FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH2_10, 0x18);
c7d17e9e3359ac Kyle Switch 2026-12-31  4935  	mask = YT8824_DAC_LPFIL_ADJ_CH3_10 | YT8824_DAC_LPFIL_ADJ_CH2_10;
c7d17e9e3359ac Kyle Switch 2026-12-31  4936  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4937  					 YT8824_DAC_LPFIL_CH2_CH3_ADJ_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4938  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4939  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4940  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4941  
c7d17e9e3359ac Kyle Switch 2026-12-31  4942  	ctrl = FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH1_10, 0x18);
c7d17e9e3359ac Kyle Switch 2026-12-31  4943  	ctrl |= FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH0_10, 0x18);
c7d17e9e3359ac Kyle Switch 2026-12-31  4944  	mask = YT8824_DAC_LPFIL_ADJ_CH1_10 | YT8824_DAC_LPFIL_ADJ_CH0_10;
c7d17e9e3359ac Kyle Switch 2026-12-31  4945  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4946  					 YT8824_DAC_LPFIL_CH0_CH1_ADJ_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4947  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4948  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4949  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4950  
c7d17e9e3359ac Kyle Switch 2026-12-31  4951  	/* optimized 10M cable length threshold */
c7d17e9e3359ac Kyle Switch 2026-12-31  4952  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CFG_CH3_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4953  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CFG_CH2_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4954  	mask = YT8824_DAC_IMID_CFG_CH3_10_ORG | YT8824_DAC_IMID_CFG_CH2_10_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4955  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4956  					 YT8824_DAC_IMID_CFG_CH2_CH3_10_ORG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4957  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4958  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4959  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4960  
c7d17e9e3359ac Kyle Switch 2026-12-31  4961  	ctrl = FIELD_PREP(YT8824_DAC_IMID_CFG_CH1_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4962  	ctrl |= FIELD_PREP(YT8824_DAC_IMID_CFG_CH0_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4963  	mask = YT8824_DAC_IMID_CFG_CH1_10_ORG | YT8824_DAC_IMID_CFG_CH0_10_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4964  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4965  					 YT8824_DAC_IMID_CFG_CH0_CH1_10_ORG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4966  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4967  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4968  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4969  
c7d17e9e3359ac Kyle Switch 2026-12-31  4970  	/* optimized DAC IMSB config for CH2/CH3 */
c7d17e9e3359ac Kyle Switch 2026-12-31  4971  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CFG_CH3_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4972  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CFG_CH2_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4973  	mask = YT8824_DAC_IMSB_CFG_CH3_10_ORG | YT8824_DAC_IMSB_CFG_CH2_10_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4974  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4975  					 YT8824_DAC_IMSB_CFG_CH2_CH3_10_ORG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4976  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4977  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4978  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4979  
c7d17e9e3359ac Kyle Switch 2026-12-31  4980  	/* optimized DAC IMSB config for CH0/CH1 */
c7d17e9e3359ac Kyle Switch 2026-12-31  4981  	ctrl = FIELD_PREP(YT8824_DAC_IMSB_CFG_CH1_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4982  	ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CFG_CH0_10_ORG, 0x6C);
c7d17e9e3359ac Kyle Switch 2026-12-31  4983  	mask = YT8824_DAC_IMSB_CFG_CH1_10_ORG | YT8824_DAC_IMSB_CFG_CH0_10_ORG;
c7d17e9e3359ac Kyle Switch 2026-12-31  4984  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  4985  					 YT8824_DAC_IMSB_CFG_CH0_CH1_10_ORG,
c7d17e9e3359ac Kyle Switch 2026-12-31  4986  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4987  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4988  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4989  
c7d17e9e3359ac Kyle Switch 2026-12-31  4990  	/* optimize utp 1000M performance */
c7d17e9e3359ac Kyle Switch 2026-12-31  4991  	ctrl = FIELD_PREP(YT8824_WAIT_TO_1000, 0xFF);
c7d17e9e3359ac Kyle Switch 2026-12-31  4992  	mask = YT8824_WAIT_TO_1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  4993  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_FFE_REG, mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  4994  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  4995  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  4996  
c7d17e9e3359ac Kyle Switch 2026-12-31  4997  	ctrl = FIELD_PREP(YT8824_EN_GATE_PHYDBG, 0);
c7d17e9e3359ac Kyle Switch 2026-12-31  4998  	ctrl |= FIELD_PREP(YT8824_EN_GATE_BT1000, 0);
c7d17e9e3359ac Kyle Switch 2026-12-31  4999  	mask = YT8824_EN_GATE_PHYDBG | YT8824_EN_GATE_BT1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  5000  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_EN_GATE_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5001  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5002  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5003  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5004  
c7d17e9e3359ac Kyle Switch 2026-12-31  5005  	ctrl = FIELD_PREP(YT8824_CNT_ERR_AUTO, 1);
c7d17e9e3359ac Kyle Switch 2026-12-31  5006  	mask = YT8824_CNT_ERR_AUTO;
c7d17e9e3359ac Kyle Switch 2026-12-31  5007  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_CNT_REG, mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5008  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5009  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5010  
c7d17e9e3359ac Kyle Switch 2026-12-31  5011  	ctrl = FIELD_PREP(YT8824_PRM_LARGE_MASTER_1000, 0x94);
c7d17e9e3359ac Kyle Switch 2026-12-31  5012  	mask = YT8824_PRM_LARGE_MASTER_1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  5013  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_PRM_LARGE_MASTER_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5014  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5015  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5016  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5017  
c7d17e9e3359ac Kyle Switch 2026-12-31  5018  	ctrl = FIELD_PREP(YT8824_PRM_LARGE_SLAVE_1000, 0x094);
c7d17e9e3359ac Kyle Switch 2026-12-31  5019  	mask = YT8824_PRM_LARGE_SLAVE_1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  5020  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_PRM_LARGE_SLAVE_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5021  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5022  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5023  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5024  
c7d17e9e3359ac Kyle Switch 2026-12-31  5025  	ctrl = FIELD_PREP(YT8824_SIG_GONE_THR_1000, 0x08);
c7d17e9e3359ac Kyle Switch 2026-12-31  5026  	mask = YT8824_SIG_GONE_THR_1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  5027  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_SIG_GONE_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5028  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5029  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5030  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5031  
c7d17e9e3359ac Kyle Switch 2026-12-31  5032  	ctrl = FIELD_PREP(YT8824_EC_NX_TRAIN_COARSE_TO_1000, 0x40);
c7d17e9e3359ac Kyle Switch 2026-12-31  5033  	mask = YT8824_EC_NX_TRAIN_COARSE_TO_1000;
c7d17e9e3359ac Kyle Switch 2026-12-31  5034  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_EC_NX_TRAIN_COARSE_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5035  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5036  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5037  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5038  
c7d17e9e3359ac Kyle Switch 2026-12-31  5039  	ctrl = FIELD_PREP(YT8824_VGA_IN_LPF2_CAP_OTHER, 0x2);
c7d17e9e3359ac Kyle Switch 2026-12-31  5040  	mask = YT8824_VGA_IN_LPF2_CAP_OTHER;
c7d17e9e3359ac Kyle Switch 2026-12-31  5041  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_VGA_IN_LPF2_CAP_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5042  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5043  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5044  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5045  
c7d17e9e3359ac Kyle Switch 2026-12-31  5046  	ctrl = FIELD_PREP(YT8824_VGA_IN_LPF1_CAP_OTHER, 0x2);
c7d17e9e3359ac Kyle Switch 2026-12-31  5047  	mask = YT8824_VGA_IN_LPF1_CAP_OTHER;
c7d17e9e3359ac Kyle Switch 2026-12-31  5048  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_VGA_IN_LPF1_CAP_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5049  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5050  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5051  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5052  
c7d17e9e3359ac Kyle Switch 2026-12-31  5053  	/* optimized EMC CS */
c7d17e9e3359ac Kyle Switch 2026-12-31  5054  	ctrl = FIELD_PREP(YT8824_LDPC_FAIL_THR, 0xFF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5055  	ctrl |= FIELD_PREP(YT8824_LFER_FAIL_THR, 0xFF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5056  	mask = YT8824_LDPC_FAIL_THR | YT8824_LFER_FAIL_THR;
c7d17e9e3359ac Kyle Switch 2026-12-31  5057  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_LDPC_LFER_FAIL_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5058  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5059  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5060  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5061  
c7d17e9e3359ac Kyle Switch 2026-12-31  5062  	ctrl = FIELD_PREP(YT8824_FR_REQ_THR, 0x06);
c7d17e9e3359ac Kyle Switch 2026-12-31  5063  	mask = YT8824_FR_REQ_THR;
c7d17e9e3359ac Kyle Switch 2026-12-31  5064  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_FR_REQ_REG, mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5065  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5066  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5067  
c7d17e9e3359ac Kyle Switch 2026-12-31  5068  	ctrl = FIELD_PREP(YT8824_PRM_SMALL_SHT_2500, 0x0FF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5069  	mask = YT8824_PRM_SMALL_SHT_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  5070  	ret = ytphy_modify_ext_with_lock(phydev, YT8824_GN_MU_COARSE_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5071  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5072  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5073  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5074  
c7d17e9e3359ac Kyle Switch 2026-12-31  5075  	/* optimized EMC RE */
c7d17e9e3359ac Kyle Switch 2026-12-31  5076  	ctrl = FIELD_PREP(YT8824_DAC_AMP_ADJ_CH3_PBO0_2500, 0xF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5077  	ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH2_PBO0_2500, 0xF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5078  	ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH1_PBO0_2500, 0xF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5079  	ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH0_PBO0_2500, 0xF);
c7d17e9e3359ac Kyle Switch 2026-12-31  5080  	mask = YT8824_DAC_AMP_ADJ_CH3_PBO0_2500 |
c7d17e9e3359ac Kyle Switch 2026-12-31  5081  	       YT8824_DAC_AMP_ADJ_CH2_PBO0_2500 |
c7d17e9e3359ac Kyle Switch 2026-12-31  5082  	       YT8824_DAC_AMP_ADJ_CH1_PBO0_2500 |
c7d17e9e3359ac Kyle Switch 2026-12-31  5083  	       YT8824_DAC_AMP_ADJ_CH0_PBO0_2500;
c7d17e9e3359ac Kyle Switch 2026-12-31  5084  	ret = ytphy_modify_ext_with_lock(phydev,
c7d17e9e3359ac Kyle Switch 2026-12-31  5085  					 YT8824_DAC_AMP_ADJ_REG,
c7d17e9e3359ac Kyle Switch 2026-12-31  5086  					 mask, ctrl);
c7d17e9e3359ac Kyle Switch 2026-12-31  5087  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5088  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5089  
c7d17e9e3359ac Kyle Switch 2026-12-31  5090  	ret = yt8824_power_on(phydev);
c7d17e9e3359ac Kyle Switch 2026-12-31  5091  	if (ret < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5092  		goto err_restore;
c7d17e9e3359ac Kyle Switch 2026-12-31  5093  
c7d17e9e3359ac Kyle Switch 2026-12-31  5094  	return 0;
c7d17e9e3359ac Kyle Switch 2026-12-31  5095  
c7d17e9e3359ac Kyle Switch 2026-12-31  5096  err_restore:
c7d17e9e3359ac Kyle Switch 2026-12-31  5097  	r = yt8824_power_on(phydev);
c7d17e9e3359ac Kyle Switch 2026-12-31  5098  	if (ret >= 0 && r < 0)
c7d17e9e3359ac Kyle Switch 2026-12-31  5099  		ret = r;
c7d17e9e3359ac Kyle Switch 2026-12-31  5100  	return ret;
c7d17e9e3359ac Kyle Switch 2026-12-31  5101  }
c7d17e9e3359ac Kyle Switch 2026-12-31  5102  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
