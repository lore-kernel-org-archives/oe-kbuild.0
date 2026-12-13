Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191871;
	b=MO6lWudEFqtZWuImKWTuu9BCraKwmjpwdRc3fhadN/og23ERY0HrhhomVdAFrV9RkAzv
	 SSsppXpIrXhV9sQ5vxs2OAn+QfaEyx8fT0WYPSdFN6aQFLQYhFG49oF/NWRXHk8dY3bl4
	 gNTv0RzcuVnzXCh7hHpw58rfA8zunWSyFimyHg5V+0sVxyyvDn6XeMQjn9k6l9cbXrQ00
	 g+FzAx1BclpRp3EPnI9YTwi2jqV+yWL3XrSbzzG3uNwJMITyn5GM4ezVpfUrxEIQ7/FcS
	 rIkkHW/Yudyli8+bx34KLxxOVgK9cRaT4B5M+Vgv9NIIBWn1QKXnHS/KFGGGv1b8RrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191871;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=q2gTWHuHaX35ciYxppjG46cDmqaOUZkDH6aVBlOVegs=;
	b=Lc0a7IRAQEUvLZ8RtPKHcbAwFcKKWEgoxzojllBVhqy0+IIGvIpJ6yyb+/vruY8FDfSm
	 Kepe9kKnoG5lbjWO6TABg4QqlfN64KqmVM3iwjIMr/YwUKDq2ylsPqw1iqq4il9M6MRB5
	 y0sC865B1wWhnCxXvuEA9q7AhkNcafS7aFghY8/IgmI/wcDxnzOJgjsbSS1SI2IzzAujw
	 ++KghI9XkFt6JNzMarFCqb6uXw7Ngx6tEd0TeNGxsNpSIdtjbLcnyHwsEq+gJxQ0klwx2
	 xZ/Kxf3JlcMrwW8m5gzMOGz2hpXOkN2kZN1cqNOi1ioI/JCEUmE0XION3ucbTsy1mXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Cr/Uz6p8";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD61606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 19:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cr/Uz6p8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797191870; x=1828727870;
  h=date:from:to:cc:subject:message-id;
  bh=q2gTWHuHaX35ciYxppjG46cDmqaOUZkDH6aVBlOVegs=;
  b=Cr/Uz6p8yfE3ktO2ClfM8HGiJqxb6kDI/Fj0ZMwSjOW7p7//8piITTgs
   gPRBgbbj17i9aueYyOjF5HTi5GNjZ/ioi/qsNAR8vJN/Ielfdat7BkPxR
   1qocALVmlrFTpFr3atIcIm8tjcpvUxPokcjmhUdbiPKNHQNH1z14MHtPr
   W7nLRCB3kk51k3lD48gWY+k6UTd5IOUcTjO4pCmylaLEF3dtAGQuP3aod
   f4iUH/2gJ+K0i9cTVm/mKcUy/G3pd4/Y6z8GCfCK0qnRoDsQcsjcEDlw4
   BouxU5zenZ1Lp7m+HgrfKEzUUMZ7B6IH4oC95Uat0jnH4q55xDoBhsxUr
   A==;
X-CSE-ConnectionGUID: 5rJsYD6AQfKDOLBDX+NvDQ==
X-CSE-MsgGUID: ikzj7MFtRT6RTbpbZGV1qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6230396"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6230396"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 11:57:50 -0800
X-CSE-ConnectionGUID: abG4WCm5SgO+HK3AHRjH1w==
X-CSE-MsgGUID: 8vpL/GlSRaW8gBVEXU4RuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16623316"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 13 Dec 2026 11:57:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcphW-000000002dd-2Vsk;
	Sun, 13 Dec 2026 19:57:42 +0000
Date: Sun, 13 Dec 2026 20:57:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [linux-next:master 5852/20321]
 drivers/spi/spi-cadence-xspi.c:468:51-55: opportunity for
 str_read_write(read)
Message-ID: <20261213205308.Awsi3jdy-lkp@intel.com>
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
TO: Jisheng Zhang <jszhang@kernel.org>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: b7d724ff0f4ab6b5d3392938076f5914ecec12fd [5852/20321] spi: cadence-xspi: Support dmaengine for sdma io copy
:::::: branch date: 2 days ago
:::::: commit date: 4 weeks ago
config: hexagon-randconfig-r2109-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213205308.Awsi3jdy-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261213205308.Awsi3jdy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/spi/spi-cadence-xspi.c:468:51-55: opportunity for str_read_write(read)

vim +468 drivers/spi/spi-cadence-xspi.c

b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  422  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  423  /* -EAGAIN means no DMA was issued, so the caller can use the CPU path. */
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  424  static int cdns_xspi_dma_transfer(struct cdns_xspi_dev *cdns_xspi,
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  425  				  size_t len, bool read)
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  426  {
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  427  	struct dma_chan *chan = cdns_xspi->dma_chan;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  428  	dma_addr_t port_addr = cdns_xspi->dma_addr;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  429  	enum dma_data_direction dir = read ? DMA_FROM_DEVICE : DMA_TO_DEVICE;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  430  	void *buf = read ? cdns_xspi->in_buffer : (void *)cdns_xspi->out_buffer;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  431  	struct dma_async_tx_descriptor *desc;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  432  	struct device *dma_dev;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  433  	dma_addr_t buf_addr;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  434  	dma_cookie_t cookie;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  435  	int ret = -EAGAIN;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  436  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  437  	if (!chan || len < cdns_xspi->dma_data_width ||
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  438  	    len > cdns_xspi->sdmasize || !virt_addr_valid(buf))
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  439  		return -EAGAIN;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  440  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  441  	dma_dev = dmaengine_get_dma_device(chan);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  442  	buf_addr = dma_map_single(dma_dev, buf, len, dir);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  443  	if (dma_mapping_error(dma_dev, buf_addr))
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  444  		return -EAGAIN;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  445  	if (!is_dma_copy_aligned(chan->device, port_addr, buf_addr, len))
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  446  		goto unmap;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  447  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  448  	desc = dmaengine_prep_dma_memcpy(chan, read ? buf_addr : port_addr,
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  449  					 read ? port_addr : buf_addr, len,
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  450  					 DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  451  	if (!desc)
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  452  		goto unmap;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  453  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  454  	reinit_completion(&cdns_xspi->dma_complete);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  455  	cdns_xspi->dma_error = false;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  456  	desc->callback_result = cdns_xspi_dma_callback;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  457  	desc->callback_param = cdns_xspi;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  458  	cookie = dmaengine_submit(desc);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  459  	if (dma_submit_error(cookie)) {
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  460  		dmaengine_terminate_sync(chan);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  461  		goto unmap;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  462  	}
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  463  	dma_async_issue_pending(chan);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  464  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  465  	if (!wait_for_completion_timeout(&cdns_xspi->dma_complete,
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  466  					msecs_to_jiffies(CDNS_XSPI_DMA_TIMEOUT_MS))) {
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  467  		dmaengine_terminate_sync(chan);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07 @468  		dev_err(cdns_xspi->dev, "SDMA %s DMA timeout\n", read ? "read" : "write");
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  469  		ret = -ETIMEDOUT;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  470  	} else if (cdns_xspi->dma_error) {
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  471  		dmaengine_terminate_sync(chan);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  472  		ret = -EIO;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  473  	} else {
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  474  		ret = 0;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  475  	}
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  476  
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  477  unmap:
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  478  	dma_unmap_single(dma_dev, buf_addr, len, dir);
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  479  	return ret;
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  480  }
b7d724ff0f4ab6 Jisheng Zhang 2026-11-07  481  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
