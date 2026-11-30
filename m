Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062823;
	b=hdr5TUYeF/ZuMJdxXhk/5Tv8AA3w3jDHGaoHAZ7/8h0taNVALRjdwdt/aLjHhMNWNVq9
	 9bgEu87MbA60MBOrsogrluwOmSmExY2N/cC2nNQz46pdGVPHl6QEZu4QFEF8kTgQOv8Qc
	 d0wNRnWetJmz6f0EUzGLQ5upFq25I5GQTfM9wyh0iS5L05mzC1QaQnCRRoY4JTzbR3AvW
	 MRb9X76LFfB6NlBYE/R0czPkQMvR5yzBdcyJA9FC47kAUuEYlMcnI4z/z3NS/YMg6sHrQ
	 dkqZQGtCfzA4Ok35aHGQEWGSFpEx9OH9rOGhHsTQrehTAE79+988bb67t3JmnRpkzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062823;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EvUS7PovRP93NVZb/QoCO47Pft+Fifzxwl6pY1OO9kI=;
	b=VuuQKbn7cXyft2bABPqtwGQkUPbZ4asSS6S96RShRMnA3ntKLN6OkFOzOfEIVWC91r5o
	 RLICbmCZtLUqvelYHyti5TgPjXkjd10q0WIe2VnlGuXnlgCgEwk6ss3K79PVUx3EWGjn4
	 KAd4AFTAkGiV1Y5lxxqnvt+fvpouhfhYWvsrd3pczWLSD991O80CfcQ7y2mDuE3KCbigN
	 Ra5OWMsBKjwK93MJrXZCz5I7D4TESEBN4Pt3K7BweQJCzDUTxq2mTD0fQNfmQZx+c/YSA
	 Q3VTxMzpHijgSwtAmBRRW7HDISR5AZIjA/LkGtrSpTbw1CvRPN2eusRiP2UXzGTs9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7SbxeCN;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B53606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 18:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7SbxeCN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796062822; x=1827598822;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EvUS7PovRP93NVZb/QoCO47Pft+Fifzxwl6pY1OO9kI=;
  b=C7SbxeCNQM2nJHzR7EoMG4XF2st4ZE87xJ+5GAi6eYlKZYWqKb6+BrnF
   ixEYV5HnQMDVKA770zjM2b5CbFj2iAhMF26tGP3pbp13ry3lREh+/KnFX
   aR0otLIVpmQnZZsjpGP9wG0IGZk22Komagw9F0GsqbObWOhKcMueQPuin
   sbjk3R5PXupr0yrCCZY2rYirgENuuP3M6xPWc3gqGMxkyrVDCeckN6Rnq
   rJvgD6PeGVGy9sntx20u5KRNfmoIiVfkHyMPqjEhzRBmZG1xvvR7wWErm
   j1QvaUh1JLDMgj37RMLCRaUHzqOTN7Yg6lID+GJ/nsG3rohDS9YmjYHYf
   Q==;
X-CSE-ConnectionGUID: xFZAq04cSTWLOL/6FVnKWQ==
X-CSE-MsgGUID: jMK1ATyGSmyeIknFUSyr0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814449"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814449"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:20:21 -0800
X-CSE-ConnectionGUID: ykemz8DUQLGWsfOL3Bq2vg==
X-CSE-MsgGUID: SfCPRNXbTwuZ+CA4auh10Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14768984"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 10:20:21 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY5z8-00000001bLx-0brj;
	Mon, 30 Nov 2026 18:20:18 +0000
Date: Tue, 1 Dec 2026 02:19:18 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 2/2] clk: Search clocks of ACPI device with its
 companion device
Message-ID: <20261201021503.NmZo7brJ-lkp@intel.com>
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
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261130122827.157946-3-paul.cercueil@bootlin.com>
References: <20261130122827.157946-3-paul.cercueil@bootlin.com>
TO: Paul Cercueil <paul.cercueil@bootlin.com>
TO: "Rafael J . Wysocki" <rafael@kernel.org>
TO: Len Brown <lenb@kernel.org>
TO: Russell King <linux@armlinux.org.uk>
TO: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>
TO: Pawel Chmielewski <pawel.chmielewski@intel.com>
CC: linux-acpi@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: acpica-devel@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
CC: Paul Cercueil <paul.cercueil@bootlin.com>

Hi Paul,

kernel test robot noticed the following build errors:

[auto build test ERROR on rafael-pm/linux-next]
[also build test ERROR on rafael-pm/bleeding-edge linus/master v7.4-rc5 next-20261127]
[cannot apply to arm/for-next arm/fixes rmk-arm/clkdev]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Paul-Cercueil/ACPI-Add-basic-support-for-ACPI-6-5-fixed-clock-resources/20261130-132826
base:   https://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git linux-next
patch link:    https://lore.kernel.org/r/20261130122827.157946-3-paul.cercueil%40bootlin.com
patch subject: [PATCH v6 2/2] clk: Search clocks of ACPI device with its companion device
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: xtensa-randconfig-1000-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201021503.NmZo7brJ-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201021503.NmZo7brJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201021503.NmZo7brJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/clk/clkdev.c: In function 'clk_get':
>> drivers/clk/clkdev.c:116:22: error: dereferencing pointer to incomplete type 'struct acpi_device'
      clk = clk_get(&adev->dev, con_id);
                         ^~


vim +116 drivers/clk/clkdev.c

05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  100  
05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  101  struct clk *clk_get(struct device *dev, const char *con_id)
05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  102  {
05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  103  	const char *dev_id = dev ? dev_name(dev) : NULL;
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  104  	struct acpi_device *adev;
4472287a3b2f52 drivers/clk/clkdev.c     Stephen Boyd        2018-12-19  105  	struct clk_hw *hw;
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  106  	struct clk *clk;
766e6a4ec602d0 drivers/clk/clkdev.c     Grant Likely        2012-04-09  107  
53ccb22b8d4a92 drivers/clk/clkdev.c     Bartosz Golaszewski 2018-06-28  108  	if (dev && dev->of_node) {
4472287a3b2f52 drivers/clk/clkdev.c     Stephen Boyd        2018-12-19  109  		hw = of_clk_get_hw(dev->of_node, 0, con_id);
4472287a3b2f52 drivers/clk/clkdev.c     Stephen Boyd        2018-12-19  110  		if (!IS_ERR(hw) || PTR_ERR(hw) == -EPROBE_DEFER)
a1c8d531c694e1 drivers/clk/clkdev.c     Jerome Brunet       2026-07-23  111  			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
766e6a4ec602d0 drivers/clk/clkdev.c     Grant Likely        2012-04-09  112  	}
05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  113  
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  114  	if (dev && has_acpi_companion(dev)) {
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  115  		adev = ACPI_COMPANION(dev);
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30 @116  		clk = clk_get(&adev->dev, con_id);
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  117  		if (!IS_ERR(clk) || PTR_ERR(clk) != -ENOENT)
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  118  			return clk;
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  119  	}
53ea89e5ed06ee drivers/clk/clkdev.c     Paul Cercueil       2026-11-30  120  
efa850487a6b67 drivers/clk/clkdev.c     Stephen Boyd        2018-12-11  121  	return __clk_get_sys(dev, dev_id, con_id);
05fd8e73e1357f arch/arm/common/clkdev.c Sascha Hauer        2009-03-07  122  }
0318e693d3a568 arch/arm/common/clkdev.c Russell King        2008-11-09  123  EXPORT_SYMBOL(clk_get);
0318e693d3a568 arch/arm/common/clkdev.c Russell King        2008-11-09  124  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
