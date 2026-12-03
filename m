Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326170;
	b=eBKgzK0vmmV/EkmFoA2pQY6Xl9iwuTDshw2Oa8hG8/XubS44dGbybCoHaeI3ILBhjJKw
	 UPzw3dN/SRGXwscODTUinsGrsR6x3ux03OP4EfdiSKsO5RUQC2TewZiOnVdrYk9YkRUZB
	 AyTXiLWEFSKWB23S5kdUH2q+vMs04CUIz1zINiqDPMnRZX2j2cIqqn8qhr4J5M8bLPnag
	 lbOyO5giKN5uPLRvwRcf0Yz3m4hsr3n1KkWRwO9zAbF8vO9cUEa0ULgHGzPUQqHuAprTs
	 i0CK9nG6T1J+sR0KWFdXAnrFBUe6v1XqRp9+os0dfTKyQ5wVLTwYZPyI0+rhSeE6+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=T++ybp0kfu1R/A5LXiwvw7V1vxpbW7Qlmjxqo7lW+Gw=;
	b=MQb9fBb20g6Pzrm2bli6gZikHQQHStg8LCdUyBkLkqbhdLKhOqvUnG2l3I9oGvQLA95o
	 17hEK5OfLEWW+97+7Rw0sv0hVKs/+tuEDTFY8TyjAhjtYLXDSAwE2mmGupsdyVc1F4ieU
	 1Qf8n7lhzQg/BIhfDHagu7FwVap6JUVTdmYWkVJqLxYgGxlLPW/pljZNR1h61Dke2xCNC
	 hiPtr8ViIY+iiSIBAY5cAKl9/T3TdL9hUmexPZYCbrx1ZRXywWw4iB6Htgh6v5VcZjEZK
	 fVdPVqstomI6hR2pF15gL4GIl3QarRVyRkuniov83gu5X9+ms36Lk8mwCD4tl2fS3ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuN7YA2E;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAAA606A69A
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAAA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuN7YA2E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326167; x=1827862167;
  h=date:from:to:cc:subject:message-id;
  bh=T++ybp0kfu1R/A5LXiwvw7V1vxpbW7Qlmjxqo7lW+Gw=;
  b=QuN7YA2EASfNwVKWBW6gH/0bjBMAhu7qeEIIasJ/KMrmDh1ZC2MSedd4
   TUlhExUkj471ng7ZWz7ouROG1qu8glg6v+YbFXf8RftVv75oC09poUM+h
   4VktNu45ERvZbWWJEz+VnlOXdpyvkwm6dQS3OuUzjfzOrDaCKWfFySxt1
   GFsOcjBd028ZcMTsYcpbVj/AQuX6dQcmmVVIvKllHk//oBXqCHoVAI2mS
   xVHGzzWSw5E7U/lPAHs8q1lAnMnjlAht7B01Cmx1Qfq1f1gZjYfbPwtUs
   +dWCl6+GriTafE4MSnqQf/99Reth7nLiHgZRg/xG0tjzLTUsA8iQuXxeK
   A==;
X-CSE-ConnectionGUID: oX5aITmlT42S9cTaoGB99Q==
X-CSE-MsgGUID: f79pnxUNQOCq+wJVwh8Dlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5212510"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5212510"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:29:22 -0800
X-CSE-ConnectionGUID: 9jO3Ty9kRU+mo9OTrwcWYQ==
X-CSE-MsgGUID: DZj9COrpSryMyBLmp8tRHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14017978"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 11:29:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCUY-000000003tS-3kwm;
	Thu, 03 Dec 2026 19:29:18 +0000
Date: Thu, 03 Dec 2026 20:29:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:123:23: sparse:
 sparse: incorrect type in assignment (different address spaces)
Message-ID: <20261203202307.BHVlSPZO-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Alex Hung <alex.hung@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Harry Wentland <harry.wentland@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 43c9f7cba9f9fcd09a5e23686ab4f0f67b62d888 drm/amdgpu: Pack nested ucode_info struct
date:   4 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 4 months ago
config: arm64-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203202307.BHVlSPZO-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203202307.BHVlSPZO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43c9f7cba9f9 ("drm/amdgpu: Pack nested ucode_info struct")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203202307.BHVlSPZO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:123:23: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void [noderef] __user *read_ptr @@     got unsigned int [usertype] * @@
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:123:23: sparse:     expected void [noderef] __user *read_ptr
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:123:23: sparse:     got unsigned int [usertype] *
>> drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:124:24: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void [noderef] __user *write_ptr @@     got unsigned int [usertype] * @@
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:124:24: sparse:     expected void [noderef] __user *write_ptr
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c:124:24: sparse:     got unsigned int [usertype] *

vim +123 drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_kernel_queue.c

ed6e6a3487bd73 Ben Goz            2014-07-17   38  
a5a4d68c9326bb Yong Zhao          2019-11-08   39  /* Initialize a kernel queue, including allocations of GART memory
a5a4d68c9326bb Yong Zhao          2019-11-08   40   * needed for the queue.
a5a4d68c9326bb Yong Zhao          2019-11-08   41   */
8dc1db3172ae2f Mukul Joshi        2022-09-14   42  static bool kq_initialize(struct kernel_queue *kq, struct kfd_node *dev,
ed6e6a3487bd73 Ben Goz            2014-07-17   43  		enum kfd_queue_type type, unsigned int queue_size)
ed6e6a3487bd73 Ben Goz            2014-07-17   44  {
ed6e6a3487bd73 Ben Goz            2014-07-17   45  	struct queue_properties prop;
ed6e6a3487bd73 Ben Goz            2014-07-17   46  	int retval;
ed6e6a3487bd73 Ben Goz            2014-07-17   47  	union PM4_MES_TYPE_3_HEADER nop;
ed6e6a3487bd73 Ben Goz            2014-07-17   48  
7bbfa1b1fa7b91 Sunday Clement     2025-05-30   49  	pr_debug("Initializing queue type %d size %d\n", type, queue_size);
ed6e6a3487bd73 Ben Goz            2014-07-17   50  
78b13f7964d97b Edward O'Callaghan 2016-09-17   51  	memset(&prop, 0, sizeof(prop));
78b13f7964d97b Edward O'Callaghan 2016-09-17   52  	memset(&nop, 0, sizeof(nop));
78b13f7964d97b Edward O'Callaghan 2016-09-17   53  
ed6e6a3487bd73 Ben Goz            2014-07-17   54  	nop.opcode = IT_NOP;
ed6e6a3487bd73 Ben Goz            2014-07-17   55  	nop.type = PM4_TYPE_3;
ed6e6a3487bd73 Ben Goz            2014-07-17   56  	nop.u32all |= PM4_COUNT_ZERO;
ed6e6a3487bd73 Ben Goz            2014-07-17   57  
ed6e6a3487bd73 Ben Goz            2014-07-17   58  	kq->dev = dev;
ed6e6a3487bd73 Ben Goz            2014-07-17   59  	kq->nop_packet = nop.u32all;
fdfa090bc90f34 Oak Zeng           2018-12-05   60  	kq->mqd_mgr = dev->dqm->mqd_mgrs[KFD_MQD_TYPE_HIQ];
8d5f3552908803 Yong Zhao          2018-07-11   61  	if (!kq->mqd_mgr)
ed6e6a3487bd73 Ben Goz            2014-07-17   62  		return false;
ed6e6a3487bd73 Ben Goz            2014-07-17   63  
8dc1db3172ae2f Mukul Joshi        2022-09-14   64  	prop.doorbell_ptr = kfd_get_kernel_doorbell(dev->kfd, &prop.doorbell_off);
ed6e6a3487bd73 Ben Goz            2014-07-17   65  
4eacc26b3b99c3 Kent Russell       2017-08-15   66  	if (!prop.doorbell_ptr) {
62ec7d38b769cc Lijo Lazar         2024-06-24   67  		dev_err(dev->adev->dev, "Failed to initialize doorbell");
ed6e6a3487bd73 Ben Goz            2014-07-17   68  		goto err_get_kernel_doorbell;
aaad2d8c7b6248 Ben Goz            2015-03-08   69  	}
ed6e6a3487bd73 Ben Goz            2014-07-17   70  
a86aa3ca5a2f16 Oded Gabbay        2014-10-26   71  	retval = kfd_gtt_sa_allocate(dev, queue_size, &kq->pq);
aaad2d8c7b6248 Ben Goz            2015-03-08   72  	if (retval != 0) {
62ec7d38b769cc Lijo Lazar         2024-06-24   73  		dev_err(dev->adev->dev, "Failed to init pq queues size %d\n",
62ec7d38b769cc Lijo Lazar         2024-06-24   74  			queue_size);
ed6e6a3487bd73 Ben Goz            2014-07-17   75  		goto err_pq_allocate_vidmem;
aaad2d8c7b6248 Ben Goz            2015-03-08   76  	}
ed6e6a3487bd73 Ben Goz            2014-07-17   77  
ed6e6a3487bd73 Ben Goz            2014-07-17   78  	kq->pq_kernel_addr = kq->pq->cpu_ptr;
ed6e6a3487bd73 Ben Goz            2014-07-17   79  	kq->pq_gpu_addr = kq->pq->gpu_addr;
ed6e6a3487bd73 Ben Goz            2014-07-17   80  
ccdef35d0714f6 Yong Zhao          2019-11-07   81  	/* For CIK family asics, kq->eop_mem is not needed */
7eb0502ac0538e Graham Sider       2021-11-10   82  	if (dev->adev->asic_type > CHIP_MULLINS) {
ccdef35d0714f6 Yong Zhao          2019-11-07   83  		retval = kfd_gtt_sa_allocate(dev, PAGE_SIZE, &kq->eop_mem);
ccdef35d0714f6 Yong Zhao          2019-11-07   84  		if (retval != 0)
6898f0a568742b Ben Goz            2014-12-02   85  			goto err_eop_allocate_vidmem;
6898f0a568742b Ben Goz            2014-12-02   86  
ccdef35d0714f6 Yong Zhao          2019-11-07   87  		kq->eop_gpu_addr = kq->eop_mem->gpu_addr;
ccdef35d0714f6 Yong Zhao          2019-11-07   88  		kq->eop_kernel_addr = kq->eop_mem->cpu_ptr;
ccdef35d0714f6 Yong Zhao          2019-11-07   89  
ccdef35d0714f6 Yong Zhao          2019-11-07   90  		memset(kq->eop_kernel_addr, 0, PAGE_SIZE);
ccdef35d0714f6 Yong Zhao          2019-11-07   91  	}
ccdef35d0714f6 Yong Zhao          2019-11-07   92  
a86aa3ca5a2f16 Oded Gabbay        2014-10-26   93  	retval = kfd_gtt_sa_allocate(dev, sizeof(*kq->rptr_kernel),
a86aa3ca5a2f16 Oded Gabbay        2014-10-26   94  					&kq->rptr_mem);
ed6e6a3487bd73 Ben Goz            2014-07-17   95  
ed6e6a3487bd73 Ben Goz            2014-07-17   96  	if (retval != 0)
ed6e6a3487bd73 Ben Goz            2014-07-17   97  		goto err_rptr_allocate_vidmem;
ed6e6a3487bd73 Ben Goz            2014-07-17   98  
ed6e6a3487bd73 Ben Goz            2014-07-17   99  	kq->rptr_kernel = kq->rptr_mem->cpu_ptr;
ed6e6a3487bd73 Ben Goz            2014-07-17  100  	kq->rptr_gpu_addr = kq->rptr_mem->gpu_addr;
ed6e6a3487bd73 Ben Goz            2014-07-17  101  
8dc1db3172ae2f Mukul Joshi        2022-09-14  102  	retval = kfd_gtt_sa_allocate(dev, dev->kfd->device_info.doorbell_size,
a86aa3ca5a2f16 Oded Gabbay        2014-10-26  103  					&kq->wptr_mem);
ed6e6a3487bd73 Ben Goz            2014-07-17  104  
ed6e6a3487bd73 Ben Goz            2014-07-17  105  	if (retval != 0)
ed6e6a3487bd73 Ben Goz            2014-07-17  106  		goto err_wptr_allocate_vidmem;
ed6e6a3487bd73 Ben Goz            2014-07-17  107  
ed6e6a3487bd73 Ben Goz            2014-07-17  108  	kq->wptr_kernel = kq->wptr_mem->cpu_ptr;
ed6e6a3487bd73 Ben Goz            2014-07-17  109  	kq->wptr_gpu_addr = kq->wptr_mem->gpu_addr;
ed6e6a3487bd73 Ben Goz            2014-07-17  110  
ed6e6a3487bd73 Ben Goz            2014-07-17  111  	memset(kq->pq_kernel_addr, 0, queue_size);
ed6e6a3487bd73 Ben Goz            2014-07-17  112  	memset(kq->rptr_kernel, 0, sizeof(*kq->rptr_kernel));
cdc6705f98ea3f Lijo Lazar         2024-11-11  113  	memset(kq->wptr_kernel, 0, dev->kfd->device_info.doorbell_size);
ed6e6a3487bd73 Ben Goz            2014-07-17  114  
ed6e6a3487bd73 Ben Goz            2014-07-17  115  	prop.queue_size = queue_size;
ed6e6a3487bd73 Ben Goz            2014-07-17  116  	prop.is_interop = false;
b8020b0304c8f4 Joseph Greathouse  2019-09-18  117  	prop.is_gws = false;
ed6e6a3487bd73 Ben Goz            2014-07-17  118  	prop.priority = 1;
ed6e6a3487bd73 Ben Goz            2014-07-17  119  	prop.queue_percent = 100;
ed6e6a3487bd73 Ben Goz            2014-07-17  120  	prop.type = type;
ed6e6a3487bd73 Ben Goz            2014-07-17  121  	prop.vmid = 0;
ed6e6a3487bd73 Ben Goz            2014-07-17  122  	prop.queue_address = kq->pq_gpu_addr;
ed6e6a3487bd73 Ben Goz            2014-07-17 @123  	prop.read_ptr = (uint32_t *) kq->rptr_gpu_addr;
ed6e6a3487bd73 Ben Goz            2014-07-17 @124  	prop.write_ptr = (uint32_t *) kq->wptr_gpu_addr;
6898f0a568742b Ben Goz            2014-12-02  125  	prop.eop_ring_buffer_address = kq->eop_gpu_addr;
6898f0a568742b Ben Goz            2014-12-02  126  	prop.eop_ring_buffer_size = PAGE_SIZE;
ed6e6a3487bd73 Ben Goz            2014-07-17  127  
e88a614c403573 Edward O'Callaghan 2016-09-17  128  	if (init_queue(&kq->queue, &prop) != 0)
ed6e6a3487bd73 Ben Goz            2014-07-17  129  		goto err_init_queue;
ed6e6a3487bd73 Ben Goz            2014-07-17  130  
ed6e6a3487bd73 Ben Goz            2014-07-17  131  	kq->queue->device = dev;
ed6e6a3487bd73 Ben Goz            2014-07-17  132  
3aca6f835ba163 Lang Yu            2026-01-26  133  	kq->queue->mqd_mem_obj = kq->mqd_mgr->allocate_mqd(kq->mqd_mgr,
8636e53c4715d0 Oak Zeng           2019-06-03  134  					&kq->queue->properties);
8636e53c4715d0 Oak Zeng           2019-06-03  135  	if (!kq->queue->mqd_mem_obj)
8636e53c4715d0 Oak Zeng           2019-06-03  136  		goto err_allocate_mqd;
8636e53c4715d0 Oak Zeng           2019-06-03  137  	kq->mqd_mgr->init_mqd(kq->mqd_mgr, &kq->queue->mqd,
8636e53c4715d0 Oak Zeng           2019-06-03  138  					kq->queue->mqd_mem_obj,
ed6e6a3487bd73 Ben Goz            2014-07-17  139  					&kq->queue->gart_mqd_addr,
ed6e6a3487bd73 Ben Goz            2014-07-17  140  					&kq->queue->properties);
ed6e6a3487bd73 Ben Goz            2014-07-17  141  	/* assign HIQ to HQD */
ed6e6a3487bd73 Ben Goz            2014-07-17  142  	if (type == KFD_QUEUE_TYPE_HIQ) {
79775b627dc49d Kent Russell       2017-08-15  143  		pr_debug("Assigning hiq to hqd\n");
ed6e6a3487bd73 Ben Goz            2014-07-17  144  		kq->queue->pipe = KFD_CIK_HIQ_PIPE;
ed6e6a3487bd73 Ben Goz            2014-07-17  145  		kq->queue->queue = KFD_CIK_HIQ_QUEUE;
8d5f3552908803 Yong Zhao          2018-07-11  146  		kq->mqd_mgr->load_mqd(kq->mqd_mgr, kq->queue->mqd,
8d5f3552908803 Yong Zhao          2018-07-11  147  				kq->queue->pipe, kq->queue->queue,
8d5f3552908803 Yong Zhao          2018-07-11  148  				&kq->queue->properties, NULL);
ed6e6a3487bd73 Ben Goz            2014-07-17  149  	}
ed6e6a3487bd73 Ben Goz            2014-07-17  150  
ed6e6a3487bd73 Ben Goz            2014-07-17  151  	print_queue(kq->queue);
ed6e6a3487bd73 Ben Goz            2014-07-17  152  
ed6e6a3487bd73 Ben Goz            2014-07-17  153  	return true;
8636e53c4715d0 Oak Zeng           2019-06-03  154  err_allocate_mqd:
ed6e6a3487bd73 Ben Goz            2014-07-17  155  	uninit_queue(kq->queue);
ed6e6a3487bd73 Ben Goz            2014-07-17  156  err_init_queue:
a86aa3ca5a2f16 Oded Gabbay        2014-10-26  157  	kfd_gtt_sa_free(dev, kq->wptr_mem);
ed6e6a3487bd73 Ben Goz            2014-07-17  158  err_wptr_allocate_vidmem:
a86aa3ca5a2f16 Oded Gabbay        2014-10-26  159  	kfd_gtt_sa_free(dev, kq->rptr_mem);
ed6e6a3487bd73 Ben Goz            2014-07-17  160  err_rptr_allocate_vidmem:
6898f0a568742b Ben Goz            2014-12-02  161  	kfd_gtt_sa_free(dev, kq->eop_mem);
6898f0a568742b Ben Goz            2014-12-02  162  err_eop_allocate_vidmem:
a86aa3ca5a2f16 Oded Gabbay        2014-10-26  163  	kfd_gtt_sa_free(dev, kq->pq);
ed6e6a3487bd73 Ben Goz            2014-07-17  164  err_pq_allocate_vidmem:
8dc1db3172ae2f Mukul Joshi        2022-09-14  165  	kfd_release_kernel_doorbell(dev->kfd, prop.doorbell_ptr);
ed6e6a3487bd73 Ben Goz            2014-07-17  166  err_get_kernel_doorbell:
ed6e6a3487bd73 Ben Goz            2014-07-17  167  	return false;
ed6e6a3487bd73 Ben Goz            2014-07-17  168  

:::::: The code at line 123 was first introduced by commit
:::::: ed6e6a3487bd736cbcfc74fe0f9d9220bae00c72 amdkfd: Add kernel queue module

:::::: TO: Ben Goz <ben.goz@amd.com>
:::::: CC: Oded Gabbay <oded.gabbay@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
