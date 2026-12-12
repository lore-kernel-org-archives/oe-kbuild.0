Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080932;
	b=4rlr/hHwKP1BO5UtZppNBUixdzRUGCKwDCWKZu8HM+tyGpfp98GgQTplBhNsufocClde
	 HZ6v1pz5xo94tD0ikvbfKbT0n56UPA4IpOsGU+gzrKF7xqL+jVqpxoekpwlZJnjH0VZEq
	 2LO4eeJC2zbKFLTTAi8cSq4r7KARk8EHDO+Qe5wTra4RYBWq1+v1xvgri8HfCDgeaSrhZ
	 pts1jXW/Vy4a+BpzCOuqRmNuUamUy+yZpntpnEDeoHLjCYZw4hHioNlkSOMJWd0haublp
	 OiAZidAOIuL4Ebs+cPMiWRb/jGAdD61AC8sOwiCpaKe8V5FThTMkNX4+WKf7xsYGKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mWhtPz+TwR84g8mrdknIJnh3OSa39YNCeK9/6eDmjK4=;
	b=q2gGW6kqcqtOAmKZ8qIxK1Dnnav20a8dUF31sVQX7Iyo3j0yzEJVGkub0+e5pT8I74GQ
	 lk5XlxEMizB7wxm3KQNv6+do2BKcRULbl72W/1Y249tj37MN8UbQfGMezFwJ1pp0tjK3m
	 s4ttx0OumpFYQzfC1ELdtWQHiiOD8/Ke7NOr+T20BMESD+4HFf5cnSZeES6iMRpV57Znk
	 Vk3TdjzJyY9TcMV7m/eLmrPt+gNZWn5ZPn4wKL4y3/FOcwMX0h9fYl0a9wD4SWRTUIs27
	 ryBqrh5ZIyEr8PALm6af9Hapx2Szz4GGZpVp3P7oCuGk6ezd8W5u6duU6fVg+PAAA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lShDzvqj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593E9606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 13:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lShDzvqj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797080932; x=1828616932;
  h=date:from:to:cc:subject:message-id;
  bh=mWhtPz+TwR84g8mrdknIJnh3OSa39YNCeK9/6eDmjK4=;
  b=lShDzvqjY9LpcMADh4wwA7/rcN0kiCSsXtsVGC/G0jFuu40y7uOzs1Za
   Gs1GxQENz2F28kXvvktIEMQ7MMh4SLi91WZTBS8+tGexQ0azx2y/PRYvw
   gcAU8VdQyhOl57K+qmggLah8epjLiqjBwckhVelgmlgonmcbGylQJPyYJ
   P8GnGFN8pWjwcoADbweGhsWNSyViJ4icqCbxJpzs0OyIqXMm41L1cBe0G
   dhtjYPFSgYUBtEvHVmLXgKP75btKOiK+bGmZiAYNmZP/AnZGrf+Qv64ac
   oZvZj2MUCwXBurq8Ivs7UBkHuiCuAxGlMmaouqfznIoyopB6VcVcPXtut
   w==;
X-CSE-ConnectionGUID: B1SAacCJRqa6yrhb8vPHPg==
X-CSE-MsgGUID: bYQ6/CbDR0iOeqku4VwzVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6104221"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6104221"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 05:08:51 -0800
X-CSE-ConnectionGUID: fZcXL6PwRi254UNtkpaMfA==
X-CSE-MsgGUID: 5qcq3E/kQP+3pd4GTje4Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16235172"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 12 Dec 2026 05:08:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcMqF-000000002B1-1sP2;
	Sat, 12 Dec 2026 13:08:47 +0000
Date: Sat, 12 Dec 2026 14:08:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/scsi/fnic/fnic_nvme.c:132:12: sparse: sparse: symbol
 'nvfnic_queue_wq_nvme_copy_desc' was not declared. Should it be static?
Message-ID: <20261212140314.FnEsqrYu-lkp@intel.com>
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
TO: Karan Tilak Kumar <kartilak@cisco.com>
CC: "Martin K. Petersen" <martin.petersen@oracle.com>
CC: Sesidhar Baddela <sebaddel@cisco.com>
CC: Arulprabhu Ponnusamy <arulponn@cisco.com>
CC: Gian Carlo Boffa <gcboffa@cisco.com>
CC: Arun Easi <aeasi@cisco.com>
CC: Hannes Reinecke <hare@kernel.org>
CC: Lee Duncan <lduncan@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c7e6e95444f8ce006354c276220cbcf1948d086a
commit: 5efdd5cf928188023080a01312323bb38e02656e scsi: fnic: Add the NVMe/FC transport path
date:   5 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-r2302-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212140314.FnEsqrYu-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212140314.FnEsqrYu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5efdd5cf9281 ("scsi: fnic: Add the NVMe/FC transport path")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212140314.FnEsqrYu-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/scsi/fnic/fnic_nvme.c: note: in included file (through drivers/scsi/fnic/fdls_fc.h, drivers/scsi/fnic/fnic_fdls.h, drivers/scsi/fnic/fnic_io.h, drivers/scsi/fnic/fnic.h):
   include/uapi/scsi/fc/fc_els.h:1152:37: sparse: sparse: array of flexible structures
   include/uapi/scsi/fc/fc_els.h:1170:37: sparse: sparse: array of flexible structures
   drivers/scsi/fnic/fnic_nvme.c:1660:23: sparse: sparse: symbol 'nvfnic_port' was not declared. Should it be static?
>> drivers/scsi/fnic/fnic_nvme.c:132:12: sparse: sparse: symbol 'nvfnic_queue_wq_nvme_copy_desc' was not declared. Should it be static?

vim +/nvfnic_queue_wq_nvme_copy_desc +132 drivers/scsi/fnic/fnic_nvme.c

5efdd5cf928188 Karan Tilak Kumar 2026-07-24  131  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24 @132  inline int nvfnic_queue_wq_nvme_copy_desc(struct fnic *fnic,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  133  					       struct vnic_wq_copy *wq,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  134  					       struct fnic_io_req *io_req,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  135  					       int sg_count)
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  136  {
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  137  	struct scatterlist *sg;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  138  	struct fnic_tport_s *tport = io_req->tport;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  139  	struct host_sg_desc *desc;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  140  	unsigned int i;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  141  	unsigned long intr_flags;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  142  	int flags;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  143  	u8 exch_flags;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  144  	struct scatterlist *sgl;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  145  	int idx;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  146  	int ret = 0;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  147  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  148  	if (sg_count) {
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  149  		/* For each SGE, create a device desc entry */
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  150  		desc = io_req->sgl_list;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  151  		sgl = io_req->fcp_req->first_sgl;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  152  		for_each_sg(sgl, sg, sg_count, i) {
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  153  			desc->addr = cpu_to_le64(sg_dma_address(sg));
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  154  			desc->len = cpu_to_le32(sg_dma_len(sg));
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  155  			desc->_resvd = 0;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  156  			desc++;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  157  		}
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  158  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  159  		ret = nvfnic_dma_map_sgl(fnic, io_req, sg_count);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  160  		if (ret)
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  161  			return ret;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  162  	}
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  163  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  164  	idx = (struct vnic_wq_copy *)wq - &fnic->hw_copy_wq[0];
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  165  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  166  	/* Enqueue the descriptor in the Copy WQ */
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  167  	spin_lock_irqsave(&fnic->wq_copy_lock[idx], intr_flags);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  168  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  169  	if (vnic_wq_copy_desc_avail(wq) <= fnic->wq_copy_desc_low[idx])
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  170  		free_wq_copy_descs(fnic, wq, idx);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  171  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  172  	if (unlikely(!vnic_wq_copy_desc_avail(wq))) {
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  173  		spin_unlock_irqrestore(&fnic->wq_copy_lock[idx], intr_flags);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  174  		FNIC_NVME_DBG(KERN_ERR, fnic,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  175  			    "Enqueue failure: No descriptors\n");
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  176  		return -EBUSY;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  177  	}
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  178  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  179  	flags = 0;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  180  	if (io_req->fcp_req->io_dir == NVMEFC_FCP_READ)
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  181  		flags = FCPIO_ICMND_RDDATA;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  182  	else if (io_req->fcp_req->io_dir == NVMEFC_FCP_WRITE)
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  183  		flags = FCPIO_ICMND_WRDATA;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  184  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  185  	exch_flags = 0;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  186  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  187  	fnic_queue_wq_copy_desc_nvme_io(wq, io_req->tag,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  188  					exch_flags, io_req->sgl_cnt,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  189  					io_req->sgl_list_pa, flags,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  190  					io_req->fcp_req->cmdaddr,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  191  					io_req->fcp_req->cmdlen,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  192  					io_req->fcp_req->payload_length,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  193  					io_req->port_id,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  194  					tport->max_payload_size, tport->r_a_tov,
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  195  					tport->e_d_tov);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  196  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  197  
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  198  	spin_unlock_irqrestore(&fnic->wq_copy_lock[idx], intr_flags);
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  199  	return 0;
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  200  }
5efdd5cf928188 Karan Tilak Kumar 2026-07-24  201  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
