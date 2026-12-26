Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285702;
	b=B+mGnDmPsR0XNAcNQp7AooLYtM5RwqOIVLVI2kQNJdEbiZTGgeLriP+Y7X1ibTmqgEjV
	 D7F+/4qN6S+YINGZKrICXb9DZu70MMIhV4QQiVkWZaLg85JoxjygafXdRtIKFgAdTw4/5
	 uKifK60qFgfKT/xGhQd9YES7mukBQdMYUqO48dCqIGItUuXjyNTpQWTuIbDSf3WZCKtCx
	 EuRGqnvkdwsk99ODQsjrkL7G40af3QZkOqs4n3IEVfRt9g0FQhFrem8GgzZrp9GOSYyVC
	 ByNmEMs3OjXotIJHs6Ttt7nDoltRZYr6PyJavgiflkKnMZBHPd2EIMNZugIOZns7xnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VEpcAfl3ELjn6c+o5s1YKbD/YGvcaYKKBONxH8jLu2w=;
	b=1u8EN07Ft5nWyaqkx5ZFIEk2HOxT1QQ6/WfJWsnuuFbEvQDo7+FIHF0/OgCclvWJ7nzo
	 1I8YFFVD/rxKsuSC4/8XIvw7EA9GF6kN3aXpA2V64WdfoE4v3oW5tD7FBrYg6z55UbImX
	 Zar5cSYAikOBV1Tr3OsInZqQkiEpOzkN8NWuk0EM0c0lDjX5e+RmV3iiG/YxGD2ClKxMc
	 9HmNQsPAMeHKZ1RHK0YAsimE3qKiTPEZ6Hevo1XZ01iD0HqwpxBd0V4P67PKnG7q+OPMz
	 NPoCsR52doT3cv8CELoJfOtWKbw8HBmnYY2vJm8zCrCwwoIS0MXj+LJswrQVPfH/NoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ln3ePPAm;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277EF606A31F
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ln3ePPAm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798285702; x=1829821702;
  h=date:from:to:cc:subject:message-id;
  bh=i/YhvT32plfcpreCETEv7bwC8l9xnHVjrikaCS2lIgU=;
  b=Ln3ePPAmh5ybzikNN60eqNfHp8X/mw190H2PRWW3t6/+WQ1T0ylfhOi9
   VIxgm7V78PVhnQlzuy93X25DPHfqJdJAxaVd5vNcdf9CEHuLllSQuIk8R
   4pc5G19HcAH8ECATL5aCTliHogSNxOZ8iXlx1mu3MsdQaQMYPxzLAtefO
   tyQnVYeOHFLuBVJPSvOuS1an/gKflpxVM2u0DF8z0frtUd79ZU0QfCITk
   dWuzsuHtM/IsZMk/KazRUgPY/rPe2LfMtpy9IaPkzD3KkltTc65oPgFTm
   pKG3fNoUuaunfNiUAJ2mpFuJ5zfCpX6s5I0/xYTA1cXoPH3wZmenaoGUy
   w==;
X-CSE-ConnectionGUID: XRYS/GT+Qvim44/aELgmOA==
X-CSE-MsgGUID: uVslKUCVQzCY4hrb87/NbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="288863"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="288863"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 03:48:21 -0800
X-CSE-ConnectionGUID: Q7x6BV8WRv28+Wy+0PKX4w==
X-CSE-MsgGUID: rxYpq4XCTEivtuB0K8bHHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19736700"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 26 Dec 2026 03:48:20 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhQG1-000000002wJ-35kW;
	Sat, 26 Dec 2026 11:48:17 +0000
Date: Sat, 26 Dec 2026 12:47:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/infiniband/hw/erdma/erdma_verbs.c:821
 erdma_mem_init() warn: missing unwind goto?
Message-ID: <20261226124446.K1Bm20Y0-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Lee Jones <lee@kernel.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>
CC: Cheng Xu <chengyou@linux.alibaba.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 1f66a6e3715b0d7cd4d4cb73b3a1f93a60916ad7 RDMA/erdma: Check ib_umem_find_best_pgsz() return value in erdma_mem_init()
date:   2 weeks ago
:::::: branch date: 2 days ago
:::::: commit date: 2 weeks ago
config: loongarch-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226124446.K1Bm20Y0-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1f66a6e3715b ("RDMA/erdma: Check ib_umem_find_best_pgsz() return value in erdma_mem_init()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261226124446.K1Bm20Y0-lkp@intel.com/

smatch warnings:
drivers/infiniband/hw/erdma/erdma_verbs.c:821 erdma_mem_init() warn: missing unwind goto?

vim +821 drivers/infiniband/hw/erdma/erdma_verbs.c

30cc22441650413 Cheng Xu     2026-09-17  780  
30cc22441650413 Cheng Xu     2026-09-17  781  static int erdma_mem_init(struct erdma_dev *dev, struct erdma_mem *mem,
30cc22441650413 Cheng Xu     2026-09-17  782  			  struct erdma_mem_init_attr *attr)
30cc22441650413 Cheng Xu     2026-09-17  783  {
30cc22441650413 Cheng Xu     2026-09-17  784  	struct erdma_mtt *mtt;
30cc22441650413 Cheng Xu     2026-09-17  785  	int ret;
155055771704f8c Cheng Xu     2022-07-27  786  
30cc22441650413 Cheng Xu     2026-09-17  787  	mem->type = attr->type;
30cc22441650413 Cheng Xu     2026-09-17  788  
30cc22441650413 Cheng Xu     2026-09-17  789  	switch (mem->type) {
30cc22441650413 Cheng Xu     2026-09-17  790  	case ERDMA_UMEM:
b577999f6f8dbf9 Yishai Hadas 2026-09-15  791  		if (attr->flags & ERDMA_MEM_FLAG_CQ_BUF)
b577999f6f8dbf9 Yishai Hadas 2026-09-15  792  			mem->umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
b577999f6f8dbf9 Yishai Hadas 2026-09-15  793  							     attr->start,
b577999f6f8dbf9 Yishai Hadas 2026-09-15  794  							     attr->len,
30cc22441650413 Cheng Xu     2026-09-17  795  							     attr->access);
b577999f6f8dbf9 Yishai Hadas 2026-09-15  796  		else
b577999f6f8dbf9 Yishai Hadas 2026-09-15  797  			mem->umem = ib_umem_get_va(&dev->ibdev, attr->start,
b577999f6f8dbf9 Yishai Hadas 2026-09-15  798  						   attr->len, attr->access);
155055771704f8c Cheng Xu     2022-07-27  799  		if (IS_ERR(mem->umem)) {
155055771704f8c Cheng Xu     2022-07-27  800  			ret = PTR_ERR(mem->umem);
155055771704f8c Cheng Xu     2022-07-27  801  			return ret;
155055771704f8c Cheng Xu     2022-07-27  802  		}
155055771704f8c Cheng Xu     2022-07-27  803  
30cc22441650413 Cheng Xu     2026-09-17  804  		mem->page_size = ib_umem_find_best_pgsz(
30cc22441650413 Cheng Xu     2026-09-17  805  			mem->umem, attr->req_page_size, attr->virt);
1f66a6e3715b0d7 Lee Jones    2026-12-07  806  		if (!mem->page_size) {
1f66a6e3715b0d7 Lee Jones    2026-12-07  807  			ret = -EINVAL;
1f66a6e3715b0d7 Lee Jones    2026-12-07  808  			goto err_free_mem;
1f66a6e3715b0d7 Lee Jones    2026-12-07  809  		}
30cc22441650413 Cheng Xu     2026-09-17  810  		mem->mtt_nents =
30cc22441650413 Cheng Xu     2026-09-17  811  			ib_umem_num_dma_blocks(mem->umem, mem->page_size);
30cc22441650413 Cheng Xu     2026-09-17  812  		break;
30cc22441650413 Cheng Xu     2026-09-17  813  	case ERDMA_KMEM:
30cc22441650413 Cheng Xu     2026-09-17  814  		mem->page_size = PAGE_SIZE;
30cc22441650413 Cheng Xu     2026-09-17  815  		mem->mtt_nents = DIV_ROUND_UP(attr->len, PAGE_SIZE);
30cc22441650413 Cheng Xu     2026-09-17  816  		ret = erdma_kmem_alloc(dev, mem, mem->mtt_nents);
30cc22441650413 Cheng Xu     2026-09-17  817  		if (ret)
30cc22441650413 Cheng Xu     2026-09-17  818  			return ret;
30cc22441650413 Cheng Xu     2026-09-17  819  		break;
30cc22441650413 Cheng Xu     2026-09-17  820  	default:
30cc22441650413 Cheng Xu     2026-09-17 @821  		return -EINVAL;
30cc22441650413 Cheng Xu     2026-09-17  822  	}
30cc22441650413 Cheng Xu     2026-09-17  823  
30cc22441650413 Cheng Xu     2026-09-17  824  	mem->va = attr->virt;
30cc22441650413 Cheng Xu     2026-09-17  825  	mem->len = attr->len;
30cc22441650413 Cheng Xu     2026-09-17  826  	mem->page_offset = attr->start & (mem->page_size - 1);
155055771704f8c Cheng Xu     2022-07-27  827  	mem->page_cnt = mem->mtt_nents;
30cc22441650413 Cheng Xu     2026-09-17  828  	mtt = erdma_create_mtt(dev, MTT_SIZE(mem->page_cnt),
30cc22441650413 Cheng Xu     2026-09-17  829  			       !(attr->flags & ERDMA_MEM_FLAG_MR_BUF));
30cc22441650413 Cheng Xu     2026-09-17  830  	if (IS_ERR(mtt)) {
30cc22441650413 Cheng Xu     2026-09-17  831  		ret = PTR_ERR(mtt);
30cc22441650413 Cheng Xu     2026-09-17  832  		goto err_free_mem;
155055771704f8c Cheng Xu     2022-07-27  833  	}
30cc22441650413 Cheng Xu     2026-09-17  834  	mem->mtt = mtt;
155055771704f8c Cheng Xu     2022-07-27  835  
30cc22441650413 Cheng Xu     2026-09-17  836  	erdma_init_bottom_mtt(mem);
30cc22441650413 Cheng Xu     2026-09-17  837  	if (mtt->continuous)
30cc22441650413 Cheng Xu     2026-09-17  838  		dma_sync_single_for_device(&dev->pdev->dev, mtt->buf_dma,
30cc22441650413 Cheng Xu     2026-09-17  839  					   mtt->size, DMA_TO_DEVICE);
155055771704f8c Cheng Xu     2022-07-27  840  
155055771704f8c Cheng Xu     2022-07-27  841  	return 0;
155055771704f8c Cheng Xu     2022-07-27  842  
30cc22441650413 Cheng Xu     2026-09-17  843  err_free_mem:
30cc22441650413 Cheng Xu     2026-09-17  844  	erdma_mem_free(dev, mem);
155055771704f8c Cheng Xu     2022-07-27  845  
155055771704f8c Cheng Xu     2022-07-27  846  	return ret;
155055771704f8c Cheng Xu     2022-07-27  847  }
155055771704f8c Cheng Xu     2022-07-27  848  

:::::: The code at line 821 was first introduced by commit
:::::: 30cc22441650413ad8412e3e2b11961459c331ba RDMA/erdma: Unify userspace and kernel queue buffer management

:::::: TO: Cheng Xu <chengyou@linux.alibaba.com>
:::::: CC: Leon Romanovsky <leon@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
