Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563435;
	b=5pAHVUr7ame2zX4LLxK6teYvW/OJG5gQS0fgDdIbVwAgym5crdyMNoHLIiyHLTnQ0m38
	 AosDkC7Y9Bb/3RYbw0b1s6FaluKH9PMlLdTQc6NdQpuzviOhrYIrdaXIcPLHhpvUafocE
	 4cbbCeN23V9B0k/tXcb9wcbwCWLHehnoDGBbrrWi01sxFl/1QnvD6Bl8c1mzarhoO9vPq
	 1NQ8WhCgXs/qOAaMZeR09jXIJ5iIS8CMUVK/mrkAH2Cw4OmHYAgAxssRvaJl0iPGySWrr
	 jCWRCAMlEVC9p4nN4vgBSLvPW7Dv3DPkQGU7BvvqS6573I7FlWlzZvPAdpBb98o5QwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563435;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UokuBkGXiEYVx9eURQ2p+UNMr+MmeJRxS8vHC6Imo9Y=;
	b=qrcEgSKLToEubGq17vsbqxwh5gAISe5CkImH5cmQXqBI07v8RtpvMGuFNgGsijfTw9Y4
	 aKBvWDdImIL1rSnPwmOyUBiRvTJgUN17+sXmNquDhj5Wb0zokx4heeIbjKQbK+zQPSClx
	 ENaXOdDClHOnVuAZP+pL7jipjkepmdzeXu/CXgsBzQTggumYj1RpD91/X/tEHlMoeJAqb
	 0VTiQS6zV/7eEj+lELokNEUNTWHqpHuDqo4Xc/FUtfmveYGkr7EBJ6k3ddOnGk9c1vmSj
	 ox0fIWpc6jjD4+ryoTERcnFc6A+JgFohtrXM0ArtlqXFMXbb2grpdsF3a2jzF3+dz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hToq+geW;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58907606A31D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 03:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58907606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hToq+geW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563434; x=1829099434;
  h=date:from:to:cc:subject:message-id;
  bh=UokuBkGXiEYVx9eURQ2p+UNMr+MmeJRxS8vHC6Imo9Y=;
  b=hToq+geWSrOvVmqrcIPmPhE5RrJz8+KsSR0JdbxaVaDH78T1f/ZC1bvO
   FjrM6YoSz0g2SRRyzhCXKvlyPzigXIpjAANngVglMQFjLSFx3QggdMHB1
   pH+DwejMnrWx8OHCdKu0NDzk8cDZ87BHcis64DKLtC1CtsWcJWpLr5S5Q
   eCZhuLmDau3fOjhpP6k4QsGuHioZaXWdQowC7mQr+n5fbgApXDCOXM49B
   Q0RGaC/8eW7Nl8mqCVRz5STI0CUcCs40QMOGPNgr86NXXgrZe5g/UoQtI
   idoNlCrRqtUUc2XUZ+OauCv+feD9LeJpMXOZzQZ0e5D+eW5OCpJseiQJQ
   w==;
X-CSE-ConnectionGUID: K3E72n7zQ+uBDWVWye4vMA==
X-CSE-MsgGUID: o5tANR36Rka0LcLS/RMCFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6684297"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6684297"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
X-CSE-ConnectionGUID: 5UsYXr89Sm+YHg2hcWFaZA==
X-CSE-MsgGUID: ZmiMNrHdRiyebG6+3qRIMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17964918"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 17 Dec 2026 19:10:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeOMY-000000004Pp-1lxh;
	Fri, 18 Dec 2026 03:10:30 +0000
Date: Fri, 18 Dec 2026 04:09:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/dma/qcom/hidma_dbg.c:49 hidma_ll_chstats() error:
 '%pap' expects argument of type 'phys_addr_t*', argument 3 has type 'ullong*'
Message-ID: <20261218040013.XN09OGG9-lkp@intel.com>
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
TO: Arnd Bergmann <arnd@arndb.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d0d767939b4e8d581e6f4947b8b223282b99b8b1
commit: d70242427110123b65c095594eb74a703d3af156 ARM: rework ARM11 CPU selection logic
date:   6 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 6 months ago
config: arm-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218040013.XN09OGG9-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d70242427110 ("ARM: rework ARM11 CPU selection logic")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218040013.XN09OGG9-lkp@intel.com/

New smatch warnings:
drivers/dma/qcom/hidma_dbg.c:49 hidma_ll_chstats() error: '%pap' expects argument of type 'phys_addr_t*', argument 3 has type 'ullong*'
drivers/dma/qcom/hidma_dbg.c:66 hidma_ll_devstats() error: '%pap' expects argument of type 'phys_addr_t*', argument 3 has type 'ullong*'

Old smatch warnings:
drivers/dma/qcom/hidma_dbg.c:50 hidma_ll_chstats() error: '%pap' expects argument of type 'phys_addr_t*', argument 3 has type 'ullong*'
drivers/dma/qcom/hidma_dbg.c:73 hidma_ll_devstats() error: '%pap' expects argument of type 'phys_addr_t*', argument 3 has type 'ullong*'

vim +49 drivers/dma/qcom/hidma_dbg.c

570d0176296f0d1 Sinan Kaya 2016-05-01  14  
570d0176296f0d1 Sinan Kaya 2016-05-01  15  static void hidma_ll_chstats(struct seq_file *s, void *llhndl, u32 tre_ch)
570d0176296f0d1 Sinan Kaya 2016-05-01  16  {
570d0176296f0d1 Sinan Kaya 2016-05-01  17  	struct hidma_lldev *lldev = llhndl;
570d0176296f0d1 Sinan Kaya 2016-05-01  18  	struct hidma_tre *tre;
570d0176296f0d1 Sinan Kaya 2016-05-01  19  	u32 length;
570d0176296f0d1 Sinan Kaya 2016-05-01  20  	dma_addr_t src_start;
570d0176296f0d1 Sinan Kaya 2016-05-01  21  	dma_addr_t dest_start;
570d0176296f0d1 Sinan Kaya 2016-05-01  22  	u32 *tre_local;
570d0176296f0d1 Sinan Kaya 2016-05-01  23  
570d0176296f0d1 Sinan Kaya 2016-05-01  24  	if (tre_ch >= lldev->nr_tres) {
570d0176296f0d1 Sinan Kaya 2016-05-01  25  		dev_err(lldev->dev, "invalid TRE number in chstats:%d", tre_ch);
570d0176296f0d1 Sinan Kaya 2016-05-01  26  		return;
570d0176296f0d1 Sinan Kaya 2016-05-01  27  	}
570d0176296f0d1 Sinan Kaya 2016-05-01  28  	tre = &lldev->trepool[tre_ch];
570d0176296f0d1 Sinan Kaya 2016-05-01  29  	seq_printf(s, "------Channel %d -----\n", tre_ch);
570d0176296f0d1 Sinan Kaya 2016-05-01  30  	seq_printf(s, "allocated=%d\n", atomic_read(&tre->allocated));
570d0176296f0d1 Sinan Kaya 2016-05-01  31  	seq_printf(s, "queued = 0x%x\n", tre->queued);
570d0176296f0d1 Sinan Kaya 2016-05-01  32  	seq_printf(s, "err_info = 0x%x\n", tre->err_info);
570d0176296f0d1 Sinan Kaya 2016-05-01  33  	seq_printf(s, "err_code = 0x%x\n", tre->err_code);
570d0176296f0d1 Sinan Kaya 2016-05-01  34  	seq_printf(s, "status = 0x%x\n", tre->status);
570d0176296f0d1 Sinan Kaya 2016-05-01  35  	seq_printf(s, "idx = 0x%x\n", tre->idx);
570d0176296f0d1 Sinan Kaya 2016-05-01  36  	seq_printf(s, "dma_sig = 0x%x\n", tre->dma_sig);
570d0176296f0d1 Sinan Kaya 2016-05-01  37  	seq_printf(s, "dev_name=%s\n", tre->dev_name);
570d0176296f0d1 Sinan Kaya 2016-05-01  38  	seq_printf(s, "callback=%p\n", tre->callback);
570d0176296f0d1 Sinan Kaya 2016-05-01  39  	seq_printf(s, "data=%p\n", tre->data);
570d0176296f0d1 Sinan Kaya 2016-05-01  40  	seq_printf(s, "tre_index = 0x%x\n", tre->tre_index);
570d0176296f0d1 Sinan Kaya 2016-05-01  41  
570d0176296f0d1 Sinan Kaya 2016-05-01  42  	tre_local = &tre->tre_local[0];
570d0176296f0d1 Sinan Kaya 2016-05-01  43  	src_start = tre_local[HIDMA_TRE_SRC_LOW_IDX];
570d0176296f0d1 Sinan Kaya 2016-05-01  44  	src_start = ((u64) (tre_local[HIDMA_TRE_SRC_HI_IDX]) << 32) + src_start;
570d0176296f0d1 Sinan Kaya 2016-05-01  45  	dest_start = tre_local[HIDMA_TRE_DEST_LOW_IDX];
570d0176296f0d1 Sinan Kaya 2016-05-01  46  	dest_start += ((u64) (tre_local[HIDMA_TRE_DEST_HI_IDX]) << 32);
570d0176296f0d1 Sinan Kaya 2016-05-01  47  	length = tre_local[HIDMA_TRE_LEN_IDX];
570d0176296f0d1 Sinan Kaya 2016-05-01  48  
570d0176296f0d1 Sinan Kaya 2016-05-01 @49  	seq_printf(s, "src=%pap\n", &src_start);
570d0176296f0d1 Sinan Kaya 2016-05-01  50  	seq_printf(s, "dest=%pap\n", &dest_start);
570d0176296f0d1 Sinan Kaya 2016-05-01  51  	seq_printf(s, "length = 0x%x\n", length);
570d0176296f0d1 Sinan Kaya 2016-05-01  52  }
570d0176296f0d1 Sinan Kaya 2016-05-01  53  
570d0176296f0d1 Sinan Kaya 2016-05-01  54  static void hidma_ll_devstats(struct seq_file *s, void *llhndl)
570d0176296f0d1 Sinan Kaya 2016-05-01  55  {
570d0176296f0d1 Sinan Kaya 2016-05-01  56  	struct hidma_lldev *lldev = llhndl;
570d0176296f0d1 Sinan Kaya 2016-05-01  57  
570d0176296f0d1 Sinan Kaya 2016-05-01  58  	seq_puts(s, "------Device -----\n");
570d0176296f0d1 Sinan Kaya 2016-05-01  59  	seq_printf(s, "lldev init = 0x%x\n", lldev->initialized);
570d0176296f0d1 Sinan Kaya 2016-05-01  60  	seq_printf(s, "trch_state = 0x%x\n", lldev->trch_state);
570d0176296f0d1 Sinan Kaya 2016-05-01  61  	seq_printf(s, "evch_state = 0x%x\n", lldev->evch_state);
570d0176296f0d1 Sinan Kaya 2016-05-01  62  	seq_printf(s, "chidx = 0x%x\n", lldev->chidx);
570d0176296f0d1 Sinan Kaya 2016-05-01  63  	seq_printf(s, "nr_tres = 0x%x\n", lldev->nr_tres);
570d0176296f0d1 Sinan Kaya 2016-05-01  64  	seq_printf(s, "trca=%p\n", lldev->trca);
570d0176296f0d1 Sinan Kaya 2016-05-01  65  	seq_printf(s, "tre_ring=%p\n", lldev->tre_ring);
570d0176296f0d1 Sinan Kaya 2016-05-01 @66  	seq_printf(s, "tre_ring_handle=%pap\n", &lldev->tre_dma);
570d0176296f0d1 Sinan Kaya 2016-05-01  67  	seq_printf(s, "tre_ring_size = 0x%x\n", lldev->tre_ring_size);
570d0176296f0d1 Sinan Kaya 2016-05-01  68  	seq_printf(s, "tre_processed_off = 0x%x\n", lldev->tre_processed_off);
bdcfddfd7481d77 Sinan Kaya 2016-10-21  69  	seq_printf(s, "pending_tre_count=%d\n",
bdcfddfd7481d77 Sinan Kaya 2016-10-21  70  			atomic_read(&lldev->pending_tre_count));
570d0176296f0d1 Sinan Kaya 2016-05-01  71  	seq_printf(s, "evca=%p\n", lldev->evca);
570d0176296f0d1 Sinan Kaya 2016-05-01  72  	seq_printf(s, "evre_ring=%p\n", lldev->evre_ring);
570d0176296f0d1 Sinan Kaya 2016-05-01  73  	seq_printf(s, "evre_ring_handle=%pap\n", &lldev->evre_dma);
570d0176296f0d1 Sinan Kaya 2016-05-01  74  	seq_printf(s, "evre_ring_size = 0x%x\n", lldev->evre_ring_size);
570d0176296f0d1 Sinan Kaya 2016-05-01  75  	seq_printf(s, "evre_processed_off = 0x%x\n", lldev->evre_processed_off);
570d0176296f0d1 Sinan Kaya 2016-05-01  76  	seq_printf(s, "tre_write_offset = 0x%x\n", lldev->tre_write_offset);
570d0176296f0d1 Sinan Kaya 2016-05-01  77  }
570d0176296f0d1 Sinan Kaya 2016-05-01  78  

:::::: The code at line 49 was first introduced by commit
:::::: 570d0176296f0d17c4b5ab206ad4a4bc027b863b dmaengine: qcom_hidma: add debugfs hooks

:::::: TO: Sinan Kaya <okaya@codeaurora.org>
:::::: CC: Vinod Koul <vinod.koul@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
