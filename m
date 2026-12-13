Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127037;
	b=F+sGaq1v/Ek9jZ/GKhIfw4OLMFa58cAmzmvrhzRNVdX0cKMhDRGd79j3xWQZKCGI8SBw
	 hSOyNQq6RdQXBloUe6lenuTThMBR6PY6Vkm2ki0vgEY4uJ/j6SKHaEfL/s3RfH7kmQ6wg
	 iaxtQJtQy/hw7aRaKsbaoQ2ipXQHzG1kM1BSq39CmoVXIHbxK35uOZE+clqSOeIhWEsAK
	 JHI77PeSj0o8scc/Ck93N7QC48x7yFEd77HOyNS96yv4s9082qD3DJb0ygHDiqqJemaN5
	 +oztFfr7/j2YDZFln8ZrhshFiE5+Sq9o31gg22oDUv0cV7u8nIypZ0Frmc/z+3uVpxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=D0thUIX/QcD9uYw1AKA/G5MoMuBOb7+FovRd8C1Zz1I=;
	b=Lp4bbWFw2OZZFYjzZNx/oqyyNbzxnUQMDS/e5B/fs3kogTLGdt3ZlWStaxP989CQNaJl
	 TbNN0u9GEq2aHEz0JUqY9AOcSgO1X34VKLL3+313J8Dssah5hC7VFWOr8OssUKUJaACje
	 cDFLkEv/j/GxP0eEe/4JUT66Ilwq58HjVekGoJ43vDWi4FwNsq21NLl8YGqq4+I/AkEsc
	 L2ITDasjKSaTUpKQbnQZlohkYCjkyVhbEBfLseoM+c2hMk6k4rfplKPZcwyQzcTbLMzWp
	 1ZczVFgCWRKpJVQhdA+srv/RTuVto5xAlQG8vFohmJgHwZVcv6cDqidVu8WwzHDR3NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvCmCJ9z;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE15E606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 01:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE15E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvCmCJ9z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797127037; x=1828663037;
  h=date:from:to:cc:subject:message-id;
  bh=D0thUIX/QcD9uYw1AKA/G5MoMuBOb7+FovRd8C1Zz1I=;
  b=RvCmCJ9zyoxyH2zLNRr2cwS06gGhlp36uehlFK99dF7shRJ26VyW05K0
   UBJkPqvsswN6g2CsuRWP9V4O+e3R+BVV+FhZshcHDj5hMbgp/yz8T8Rou
   go9+FR6ssLDyQmEOFrkBOezyIh0oNL4zVe9F5MArOZrjfWsHLaPWRxmEK
   Ne83kRIB3gjVVJ+2wCJcCfGdL3WqV8kUmTVKwAmdDHRcArZmzaNdqwAJ5
   iZVY6sF9uZYJUpsmkiTiy3mXeibmdHdvofegvjWxP3eD4OaKl33Xy3n7A
   wVW6Bscnrj8DRq2a6GdCwY8HkhuGNuZi8025rvGubNrqS+X+v21jM5V8I
   w==;
X-CSE-ConnectionGUID: 1y6DryY8QHeH62xJpAKftw==
X-CSE-MsgGUID: yeI3H05IS8SoCElztQbNQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6106078"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6106078"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 17:57:17 -0800
X-CSE-ConnectionGUID: wqf4qVayTMeXt4Qid2WYFQ==
X-CSE-MsgGUID: 5MyBFGycTtGmZiWmevHM9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16454235"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 17:57:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcYpt-000000002JF-0bfa;
	Sun, 13 Dec 2026 01:57:13 +0000
Date: Sun, 13 Dec 2026 02:56:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [linux-next:master 5852/20321]
 drivers/spi/spi-cadence-xspi.c:468:51-55: opportunity for
 str_read_write(read)
Message-ID: <20261213025420.TJGft234-lkp@intel.com>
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
:::::: branch date: 34 hours ago
:::::: commit date: 4 weeks ago
config: hexagon-randconfig-r2109-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213025420.TJGft234-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261213025420.TJGft234-lkp@intel.com/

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
