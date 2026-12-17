Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533167;
	b=DrPHvo1ctwNkCEgrAzpNTbXbGVu0klKzz7MOEiqcz4y+2QW34myPsVEtd6d2ovRW/KNU
	 gbm4Djz4knk8H+Jrk2Yb6XrpTvKUBiE/4J9C9HkwWiBAwH5N39KrYfQTdCDf2kAfh/RQD
	 cvjgituvW9/l6N+1JlQoreGawdpctZvdKFuReYXusBRPG6m/MslxLuasRPgaeUWBOw5Pj
	 2Bti71SgNv/P0WUPCuk+B1Qf9R8iOWR8Ex6Y1cHW/7Zp3IfAQUPodL0eZZCjCK4SH8EQ8
	 m9lMljlOGKB+3ieI5VABOlBIihyiFAvKdUbZU2BmK9qWAhC0UtX5QlLY1EE98ilQ6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gxan17pp0dCqWr90oXi0+Ctu7AHG+6ndQvLJfFOWG74=;
	b=UrsVrkTN+75KfXnGIRarr9ODvHoMuuzXw7gpJUmmHquLHBCCTgBzClYo7B0ZkcqjvoaN
	 4uiMw4BeirfALIBjiw1FnnrnkpXrg4z1hLIjEi3gQbQ3tQnxnGCv/Iml3bU/wXcSTuiG+
	 /N7wNHsIbzDNXX2GHIJ4WofgnKCpXv2pT/wDwh+6RbwVXhEZ4e6RgcAQtt2WUmgGRH979
	 OYoc9MIb8daOX9KOM1zNZ+OyM5/BlQu8bpjIOkAR9B1GTETgjHi4TmjNfWuOdmcMaVcxj
	 3ol64H+wMCpcrZWipreNtwhQe0+TvHibPHs3E2rL4rAIo5fZneYHHBHtiGcQEfoKuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L/DuyUdp";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C975C606A333
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 18:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C975C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/DuyUdp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797533167; x=1829069167;
  h=date:from:to:cc:subject:message-id;
  bh=gxan17pp0dCqWr90oXi0+Ctu7AHG+6ndQvLJfFOWG74=;
  b=L/DuyUdplvPrOpcGZUHFTCTCCZRhPtC76P/znyebZm79D9Med0oQB76q
   Y/jVTBddBLN8FYOFo5YkLJ7nldcqbDbf1wCMExcUA66NZNYLDHZzQq1oY
   IdhK1O+8XIDoQVor4M/XXp/DXme2vFKvNqcnagb/huc8PJESo7nMP+sC7
   mN2fIF19NXkEnM8KOTTBpOll1p/yWV3bdmBtChSRPlpohE4yJel9Ix4Bd
   bQjzkg0XuBZ4LzEsovQ/MMGiXLVTdp624o2c/3rcc8LQkU0tKzQSojRV2
   YAiip4EnGu5ULpGBpi455ty9wZqxJ5Mu/L4s/gBP/55JvGl/AX2AjNYNW
   w==;
X-CSE-ConnectionGUID: dwrwF6qRS5qbEJf9EzTwvw==
X-CSE-MsgGUID: mFb6tvjeQvme/iZCxw/4Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6545679"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6545679"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:46:06 -0800
X-CSE-ConnectionGUID: mcHyx8DvQhevcsi7I+sIiA==
X-CSE-MsgGUID: pHPfIbdeTaiN81KwJYC27w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17747464"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 17 Dec 2026 10:46:05 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeGUN-000000004ER-18Cw;
	Thu, 17 Dec 2026 18:46:03 +0000
Date: Thu, 17 Dec 2026 19:45:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [vireshk:virtio/msg-dnu 15/24]
 include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in
 function definition is a C23 feature
Message-ID: <20261217193415.tINgW06s-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Viresh Kumar <viresh.kumar@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/linux.git virtio/msg-dnu
head:   b18e6588ade9dd17f2bddf3e4051d4d954e5337c
commit: 85fdc365243eff40d52128d84a1363ca751d46d1 [15/24] dma-buf: add no-op stubs when CONFIG_DMA_SHARED_BUFFER is disabled
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: i386-randconfig-r2303-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217193415.tINgW06s-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217193415.tINgW06s-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217193415.tINgW06s-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/media/usb/dvb-usb/digitv.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/vp7045-fe.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-remote.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/vp702x-fe.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/af9005.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dibusb-mc.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-dvb.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/nova-t-usb2.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-urb.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dtv5100.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/vp702x.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/ttusb2.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-init.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dibusb-common.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/technisat-usb2.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dib0700_devices.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/m920x.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dw2102.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/pctv452e.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/opera1.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dibusb-mc-common.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-i2c.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/vp7045.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/gp8psk.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dibusb-mb.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dib0700_core.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/usb-urb.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/dvb-usb-firmware.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/af9005-fe.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature
--
   drivers/media/usb/dvb-usb/az6027.c: note: in included file (through include/media/videobuf2-core.h, include/media/dvb_vb2.h, include/media/dmxdev.h, drivers/media/usb/dvb-usb/dvb-usb.h, ...):
>> include/linux/dma-buf.h:682:60: sparse: sparse: omitting parameter name in function definition is a C23 feature

vim +682 include/linux/dma-buf.h

85fdc365243eff4 Viresh Kumar 2025-11-27  675  
85fdc365243eff4 Viresh Kumar 2025-11-27  676  static inline void
85fdc365243eff4 Viresh Kumar 2025-11-27  677  dma_buf_unmap_attachment_unlocked(struct dma_buf_attachment *attach,
85fdc365243eff4 Viresh Kumar 2025-11-27  678  				  struct sg_table *sg_table,
85fdc365243eff4 Viresh Kumar 2025-11-27  679  				  enum dma_data_direction direction) { }
85fdc365243eff4 Viresh Kumar 2025-11-27  680  
85fdc365243eff4 Viresh Kumar 2025-11-27  681  static inline int dma_buf_mmap(struct dma_buf *dmabuf,
85fdc365243eff4 Viresh Kumar 2025-11-27 @682  			       struct vm_area_struct *vma, unsigned long)
85fdc365243eff4 Viresh Kumar 2025-11-27  683  {
85fdc365243eff4 Viresh Kumar 2025-11-27  684  	return -EOPNOTSUPP;
85fdc365243eff4 Viresh Kumar 2025-11-27  685  }
85fdc365243eff4 Viresh Kumar 2025-11-27  686  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
