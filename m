Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778347;
	b=qN4v+/FZvuOcztwhjxZChE9euYGyrlO+svrRb6rznunXEJEquYnDwDNLgI4LozTVl0ji
	 W0PrSnMuIQfCqojg1KvS7q9HxI1ZTF0uv8Nt6hwb1FhB7gBkFRmoI2uNsenvVnwyfHgIZ
	 2Nof5JruQeL/NLUL/OeROvJSZDM8GTIQoay82hsrtfzfn6UL6lXpsKJ4gFPZCnZNQ3KjI
	 SKVJNBmZSggD5r27QVSn1ZfHaHQu/8w60nRUKvwe7+CjmKBAiaechBQ3/xELfkiKlopmK
	 eIbopmssc0GmSHeVp34j+HGNTHSJJXDNhI2XNdhGCZLZWxtOA0JMUdqN3foUUUBgvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Rgj3kLPn9s9lLT1i8BgJVxyVvPCpNRafQYGq9s14bEw=;
	b=nYAlHtwe31aRjqO3kwMUCT3ewBBcc2LbhfAK+UbbSNrGrrvByiPZGxy9KfUkWmJIXKCe
	 eCJynUxC+U7dhRBEHVdUigLMeROvi/0SBFxZdH5opc/GpHS67zELT9GnNLifVN7H17Ztp
	 zZ0EyVxH7xicfLlXEfI7Zk5vdfUzEa7t0p3Gvugl3JMJPTC84KdY02bnKyumnUw0k8dhK
	 sktVyubF2EW28Of/cXq7cQcabnxH4kH9iOee4tUdDA1Td6Jbm3wSGS9l0acHB1CCBsvFt
	 CV2+hq3tljy+rYfQJSOHjQHyZmMPCgUiH7hnhgAZ163Hd7lvRMiamMklV8GfeLfDOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcchIor4;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3F8606A320
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 01:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcchIor4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778345; x=1828314345;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Rgj3kLPn9s9lLT1i8BgJVxyVvPCpNRafQYGq9s14bEw=;
  b=FcchIor4vAxgLTrZqoqnlM5DvYJADtjutIu2pCWJFANilfOy9td+78Bu
   5vGOdI3il9jhLpaUWOCj55C/H2/awc1rFi9NF33COE/ixHKE4eoikwEMV
   tN7OluS20hQ4z1YsYf1bRFUZo/3iEjPk9rhdl7076/vUdUYiIA3D08T7e
   vMy+CyEBriuGJPWeduXRHg8teL5SP7JjcG1y9E7aesIMWU00F4z/ybk5u
   pL0iqFD0tsJmOxnOf8ca6lJqvl2PnHOVh/G6FVlaJX8DzRDuhUx6tddzt
   dimsdJfRCFVp7zzTLi6+Vh+SgYQtZk+YsKRlUbP3HGO0gXtt52SLib6HI
   w==;
X-CSE-ConnectionGUID: U6eEfzLXTJK/dyR3byZBzQ==
X-CSE-MsgGUID: TyhHhEfPTvC+WtSCtIFN/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5644006"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5644006"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:05:45 -0800
X-CSE-ConnectionGUID: vNOLzR9UTjCyjd1wmPk2cA==
X-CSE-MsgGUID: 5aBojQlgSQmwwheD6Y3HkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15158924"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 17:05:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb67o-000000001WZ-47G4;
	Wed, 09 Dec 2026 01:05:40 +0000
Date: Wed, 9 Dec 2026 09:05:06 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Message-ID: <20261209085845.0Uj6kva0-lkp@intel.com>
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
In-Reply-To: <20261207085728.190151-3-prakriti@synopsys.com>
References: <20261207085728.190151-3-prakriti@synopsys.com>
TO: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
TO: Mark Brown <broonie@kernel.org>
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: Philipp Zabel <p.zabel@pengutronix.de>
CC: linux-spi@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Siddhant Kumar <Siddhant.Kumar@synopsys.com>
CC: Nelson.Costa@synopsys.com
CC: Jose.Abreu@synopsys.com
CC: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

Hi Prakriti,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6ac2371c7e3134613584b34e439fd3e8f6185a6f]

url:    https://github.com/intel-lab-lkp/linux/commits/Prakriti-Sharma/spi-dt-bindings-snps-dwc-ssi-2-02a-Add-DWC-SSI-v2-02a-controller/20261207-142724
base:   6ac2371c7e3134613584b34e439fd3e8f6185a6f
patch link:    https://lore.kernel.org/r/20261207085728.190151-3-prakriti%40synopsys.com
patch subject: [PATCH v3 2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261209/20261209085845.0Uj6kva0-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209085845.0Uj6kva0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209085845.0Uj6kva0-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/spi/spi-dw-g2-mmio.c:120:10: error: call to undeclared function 'devm_request_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     120 |                         ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
         |                               ^
   drivers/spi/spi-dw-g2-mmio.c:133:9: error: call to undeclared function 'devm_request_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     133 |                 ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
         |                       ^
   2 errors generated.


vim +/devm_request_irq +120 drivers/spi/spi-dw-g2-mmio.c

7f7e954ee2ce710 Prakriti Sharma 2026-12-07   18  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   19  static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   20  {
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   21  	struct device *dev = &pdev->dev;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   22  	struct dw_spi_g2_mmio *dwsmmio;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   23  	struct dw_spi_g2 *dws;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   24  	struct resource *mem;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   25  	struct spi_controller *ctlr;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   26  	u32 num_cs = DW_SPI_G2_MAX_CS;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   27  	int irq, i;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   28  	int ret;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   29  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   30  	ctlr = devm_spi_alloc_host(dev, sizeof(*dwsmmio));
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   31  	if (!ctlr)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   32  		return -ENOMEM;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   33  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   34  	platform_set_drvdata(pdev, ctlr);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   35  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   36  	dwsmmio = spi_controller_get_devdata(ctlr);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   37  	dws = &dwsmmio->dws;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   38  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   39  	dws->dev = dev;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   40  	dws->ctlr = ctlr;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   41  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   42  	/* MMIO */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   43  	mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   44  	dws->regs = devm_ioremap_resource(dev, mem);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   45  	if (IS_ERR(dws->regs))
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   46  		return PTR_ERR(dws->regs);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   47  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   48  	/* clocks */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   49  	dwsmmio->clk = devm_clk_get_enabled(dev, NULL);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   50  	if (IS_ERR(dwsmmio->clk))
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   51  		return PTR_ERR(dwsmmio->clk);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   52  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   53  	dwsmmio->pclk = devm_clk_get_optional_enabled(dev, "pclk");
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   54  	if (IS_ERR(dwsmmio->pclk))
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   55  		return PTR_ERR(dwsmmio->pclk);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   56  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   57  	dws->clk_rate = clk_get_rate(dwsmmio->clk);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   58  	dev_dbg(dev, "SSI clock rate = %u Hz\n", dws->clk_rate);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   59  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   60  	/* Reset control (shared: multiple IPs may use same reset line) */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   61  	dwsmmio->rstc = devm_reset_control_get_optional_shared_deasserted(dev, NULL);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   62  	if (IS_ERR(dwsmmio->rstc))
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   63  		return PTR_ERR(dwsmmio->rstc);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   64  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   65  	device_property_read_u32(dev, "num-cs", &num_cs);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   66  	if (num_cs < 1 || num_cs > DW_SPI_G2_MAX_CS)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   67  		return dev_err_probe(dev, -EINVAL, "invalid num-cs %u (1..%u)\n",
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   68  				     num_cs, DW_SPI_G2_MAX_CS);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   69  	ctlr->num_chipselect = num_cs;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   70  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   71  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   72  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   73  			 GENMASK(ctlr->num_chipselect - 1, 0));
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   74  	dw_spi_g2_enable(dws, false);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   75  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   76  	/* Clear all interrupts by writing 1s to defined ICR bits */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   77  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   78  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   79  	/*
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   80  	 * Latch the static controller identity once. VERSION_ID and
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   81  	 * HW_CAPABILITIES are read-only and never change at runtime.
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   82  	 */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   83  	dws->version_id = dw_spi_g2_readl(dws->regs, DW_SPI_G2_VERSION_ID);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   84  	dws->hw_caps = dw_spi_g2_readl(dws->regs, DW_SPI_G2_HW_CAPABILITIES);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   85  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   86  	dev_dbg(dws->dev, "VERSION_ID = 0x%08x\n", dws->version_id);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   87  	dev_dbg(dws->dev, "HW_CAPS = 0x%08x\n", dws->hw_caps);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   88  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   89  	dws->max_freq = clk_get_rate(dwsmmio->clk);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   90  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   91  	/* SPI Controller Setup */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   92  	ctlr->dev.of_node = pdev->dev.of_node;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   93  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   94  	spi_controller_set_devdata(ctlr, dws);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   95  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   96  	/* core init */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   97  	ret = dw_spi_g2_init(dws);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   98  	if (ret)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07   99  		return ret;
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  100  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  101  	/*
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  102  	 * The IP has a combined interrupt output and four per-source
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  103  	 * outputs (ssi_rxf_intr, ssi_txe_intr, ssi_txaf_intr,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  104  	 * spi_wr_status_fail_intr). DT either omits interrupt-names for
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  105  	 * the combined line, or lists all four names in that fixed order.
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  106  	 * The handler always decodes ISR centrally.
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  107  	 */
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  108  	if (device_property_present(dev, "interrupt-names")) {
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  109  		static const char * const irq_names[] = {
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  110  			"rxf", "txe", "txaf", "wsf",
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  111  		};
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  112  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  113  		for (i = 0; i < ARRAY_SIZE(irq_names); i++) {
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  114  			irq = platform_get_irq_byname(pdev, irq_names[i]);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  115  			if (irq < 0)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  116  				return dev_err_probe(dev, irq,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  117  						     "failed to get IRQ %s\n",
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  118  						     irq_names[i]);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  119  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07 @120  			ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  121  					       dev_name(dev), dws);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  122  			if (ret)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  123  				return dev_err_probe(dev, ret,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  124  						     "failed to request IRQ %s\n",
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  125  						     irq_names[i]);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  126  		}
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  127  	} else {
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  128  		irq = platform_get_irq(pdev, 0);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  129  		if (irq < 0)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  130  			return dev_err_probe(dev, irq,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  131  					     "no interrupt specified\n");
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  132  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  133  		ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  134  				       dev_name(dev), dws);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  135  		if (ret)
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  136  			return dev_err_probe(dev, ret,
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  137  					     "failed to request IRQ 0\n");
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  138  	}
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  139  
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  140  	return devm_spi_register_controller(dev, ctlr);
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  141  }
7f7e954ee2ce710 Prakriti Sharma 2026-12-07  142  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
