Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831195;
	b=AXpj5GKQTFjTjioGnDD0WngGlBwl9zo14wBnDSQ4mQ6eCydK/lH34P7pppEzsgK9o13/
	 IECARX1rhRSW5VQMNb/nNEZYt2itsAOLQryPS/wLgm/uVJPt5dnKpxiTWVKZNeE3soUc7
	 KZwV+hILTXMknkbeL00WqYDjSQ32YqXYhRi34BNTdB2RXxEQ0mxcyLxbUeZpfqrvtotqv
	 Xe2KGkwkYfFwsGSH2aZYoU0s+VuYCrkA7oIQl8kCizQzGJMnZu6xN+LOEKB4ePjPPLEQx
	 njzTTrEdf+tQYZ6veL9sqv7+7bVyxyEJowkuS/VboTm0TXkyeLV5zOf2H+zuZh3UpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bPlMd+4rry9FMNhWu1TP3quxgwei/bzkQIMWVcIBjck=;
	b=xqE9scEHnGbgpqZ9URE4qPjdNO7yxTdAz32kHD/QblYTWpTBTFKeouN8y1/pk+inTtf+
	 +RsSSnTFKLWI6Bx5EVF3poxrwI9bq8E7S/FBFjL2qgICUQ4jU7n0XMIsFBgYkDIdxumXW
	 aC/iWn2h9znX0Wj87aMpk11FdfldRA8LTUBbWK424WMd/ax1H4haM1t5ogfMWqodeJsPn
	 gtCjHpU84IdjzxXHR+1BsnELMwVR5BKuWQ0NN47v8ZKIyRfEEMAdGDvZXkjcUDwYCz8l6
	 QVqNGJSfLcwC+E3LYEItXc0dK5cv0543XhzObjlTCpezg3KQ17YlTytOHEiYeNX3RNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kKRFkNKn;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DC1606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 19:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kKRFkNKn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798831194; x=1830367194;
  h=date:from:to:cc:subject:message-id;
  bh=bPlMd+4rry9FMNhWu1TP3quxgwei/bzkQIMWVcIBjck=;
  b=kKRFkNKnUL6kipDJg975sAlNhidWljnr14+e0Nb7b+0bu+Q+ptP3esnK
   p9SRlCbd5n1UmlPoEHb9FGoESRbdq4iX1WQPGy+zRTs5+M6wD4yTwndKs
   7PcTHdxdwhHRbIRzUVkRIaXXXQyoR/ygCovQ7Y0rMsn2+ilEsUHEEeouv
   e2CJ17ty9Y/sWen+jC/GRASZmWIE3tsw6Vla26Cvjn5o2+Oiy39txi7sH
   mS7G0SA9aywNH45R9KUukmaruwBIHf4MjYPo+1INUiJbiA3skRNEBdyh1
   +XsgVHaQYEvYFUuBUgkxMRBnNRHss/GPVT1l/sj06L5wg+1t6N8onO56j
   A==;
X-CSE-ConnectionGUID: VQSc24ZjRzeiD2+1A562eg==
X-CSE-MsgGUID: gryr7z0tRB+/vBg+BZ/iSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7643950"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7643950"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 11:19:54 -0800
X-CSE-ConnectionGUID: Gotb2RCcTRGDAkwweum1kg==
X-CSE-MsgGUID: RNSzOLoBTfa6MtaY0ERpCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="20961639"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 11:19:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjiAI-0000000010h-0cTM;
	Fri, 01 Jan 2027 19:19:50 +0000
Date: Fri, 01 Jan 2027 20:19:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/infiniband/core/uverbs_main.c:776:1-26:
 uverbs_user_mmap_disassociate() asserts &ufile->hw_destroy_rwsem is held but
 lacks __must_hold(&ufile->hw_destroy_rwsem); check prototype
Message-ID: <20270101201745.fRPAm1yp-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: "Or Har-Toov" <ohartoov@nvidia.com>
CC: Leon Romanovsky <leon@kernel.org>
CC: Edward Srouji <edwards@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: a44a3f175eaee7e5aeb6a8fed381c4a0d5f49236 RDMA/uverbs: Fix mmap_lock/disassociation_lock circular dependency
date:   4 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 4 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101201745.fRPAm1yp-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a44a3f175eae ("RDMA/uverbs: Fix mmap_lock/disassociation_lock circular dependency")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101201745.fRPAm1yp-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/infiniband/core/uverbs_main.c:776:1-26: uverbs_user_mmap_disassociate() asserts &ufile->hw_destroy_rwsem is held but lacks __must_hold(&ufile->hw_destroy_rwsem); check prototype

vim +776 drivers/infiniband/core/uverbs_main.c

5f9794dc94f59a Jason Gunthorpe         2018-09-16  771  
5f9794dc94f59a Jason Gunthorpe         2018-09-16  772  void uverbs_user_mmap_disassociate(struct ib_uverbs_file *ufile)
5f9794dc94f59a Jason Gunthorpe         2018-09-16  773  {
5f9794dc94f59a Jason Gunthorpe         2018-09-16  774  	struct rdma_umap_priv *priv, *next_priv;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  775  
a44a3f175eaee7 Or Har-Toov             2026-08-11 @776  	lockdep_assert_held_write(&ufile->hw_destroy_rwsem);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  777  
5f9794dc94f59a Jason Gunthorpe         2018-09-16  778  	while (1) {
5f9794dc94f59a Jason Gunthorpe         2018-09-16  779  		struct mm_struct *mm = NULL;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  780  
5f9794dc94f59a Jason Gunthorpe         2018-09-16  781  		/* Get an arbitrary mm pointer that hasn't been cleaned yet */
5f9794dc94f59a Jason Gunthorpe         2018-09-16  782  		mutex_lock(&ufile->umap_lock);
7b21b69ab20313 Yishai Hadas            2019-01-27  783  		while (!list_empty(&ufile->umaps)) {
7b21b69ab20313 Yishai Hadas            2019-01-27  784  			int ret;
7b21b69ab20313 Yishai Hadas            2019-01-27  785  
7b21b69ab20313 Yishai Hadas            2019-01-27  786  			priv = list_first_entry(&ufile->umaps,
7b21b69ab20313 Yishai Hadas            2019-01-27  787  						struct rdma_umap_priv, list);
7b21b69ab20313 Yishai Hadas            2019-01-27  788  			mm = priv->vma->vm_mm;
7b21b69ab20313 Yishai Hadas            2019-01-27  789  			ret = mmget_not_zero(mm);
7b21b69ab20313 Yishai Hadas            2019-01-27  790  			if (!ret) {
7b21b69ab20313 Yishai Hadas            2019-01-27  791  				list_del_init(&priv->list);
39c011a5382725 Jason Gunthorpe         2020-04-13  792  				if (priv->entry) {
39c011a5382725 Jason Gunthorpe         2020-04-13  793  					rdma_user_mmap_entry_put(priv->entry);
39c011a5382725 Jason Gunthorpe         2020-04-13  794  					priv->entry = NULL;
39c011a5382725 Jason Gunthorpe         2020-04-13  795  				}
7b21b69ab20313 Yishai Hadas            2019-01-27  796  				mm = NULL;
7b21b69ab20313 Yishai Hadas            2019-01-27  797  				continue;
7b21b69ab20313 Yishai Hadas            2019-01-27  798  			}
7b21b69ab20313 Yishai Hadas            2019-01-27  799  			break;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  800  		}
5f9794dc94f59a Jason Gunthorpe         2018-09-16  801  		mutex_unlock(&ufile->umap_lock);
a44a3f175eaee7 Or Har-Toov             2026-08-11  802  		if (!mm)
5f9794dc94f59a Jason Gunthorpe         2018-09-16  803  			return;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  804  
5f9794dc94f59a Jason Gunthorpe         2018-09-16  805  		/*
c1e8d7c6a7a682 Michel Lespinasse       2020-06-08  806  		 * The umap_lock is nested under mmap_lock since it used within
5f9794dc94f59a Jason Gunthorpe         2018-09-16  807  		 * the vma_ops callbacks, so we have to clean the list one mm
5f9794dc94f59a Jason Gunthorpe         2018-09-16  808  		 * at a time to get the lock ordering right. Typically there
5f9794dc94f59a Jason Gunthorpe         2018-09-16  809  		 * will only be one mm, so no big deal.
5f9794dc94f59a Jason Gunthorpe         2018-09-16  810  		 */
d8ed45c5dcd455 Michel Lespinasse       2020-06-08  811  		mmap_read_lock(mm);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  812  		mutex_lock(&ufile->umap_lock);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  813  		list_for_each_entry_safe (priv, next_priv, &ufile->umaps,
5f9794dc94f59a Jason Gunthorpe         2018-09-16  814  					  list) {
5f9794dc94f59a Jason Gunthorpe         2018-09-16  815  			struct vm_area_struct *vma = priv->vma;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  816  
5f9794dc94f59a Jason Gunthorpe         2018-09-16  817  			if (vma->vm_mm != mm)
5f9794dc94f59a Jason Gunthorpe         2018-09-16  818  				continue;
5f9794dc94f59a Jason Gunthorpe         2018-09-16  819  			list_del_init(&priv->list);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  820  
52a9e9cd181fab David Hildenbrand (Arm  2026-02-27  821) 			zap_special_vma_range(vma, vma->vm_start,
5f9794dc94f59a Jason Gunthorpe         2018-09-16  822  				     vma->vm_end - vma->vm_start);
c043ff2cfb7f6f Michal Kalderon         2019-10-30  823  
c043ff2cfb7f6f Michal Kalderon         2019-10-30  824  			if (priv->entry) {
c043ff2cfb7f6f Michal Kalderon         2019-10-30  825  				rdma_user_mmap_entry_put(priv->entry);
c043ff2cfb7f6f Michal Kalderon         2019-10-30  826  				priv->entry = NULL;
c043ff2cfb7f6f Michal Kalderon         2019-10-30  827  			}
5f9794dc94f59a Jason Gunthorpe         2018-09-16  828  		}
5f9794dc94f59a Jason Gunthorpe         2018-09-16  829  		mutex_unlock(&ufile->umap_lock);
d8ed45c5dcd455 Michel Lespinasse       2020-06-08  830  		mmap_read_unlock(mm);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  831  		mmput(mm);
5f9794dc94f59a Jason Gunthorpe         2018-09-16  832  	}
51976c6cd78615 Chengchang Tang         2024-09-27  833  }
51976c6cd78615 Chengchang Tang         2024-09-27  834  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
