Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964961;
	b=v9JykuoLaNtujgP96/BlmQ3ctHyiFIIKWflyU9LwiQZPvTFLYPCUTyqP3fv4bqDiPQj1
	 2iATjWs8mcHrmHdD7t1Gs1+/xoFBrBT3gpnvKcVdfYK0u51168e83NacEg1w8MmPk8dGo
	 SvgDqFeSIWtsh6SWS6CKP/7Y08LoexP9nP45V8pbtN3CbhYmgezQpPTbMM4D1D0miCIzs
	 9p3k571AsT4B93nrmbRYjLvVL9pu0yJQHhSxg4eFiDKU2LZWs4/gMTsHg/g/YD6EMLsFd
	 HD0WFwLtCgucnrenLmdYu+I3zmOJicPeEr73r7ormocqYiBNnUru+LEznLmIE8I5tXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qTVEklwIYOGHgK/K1S7TH5oFr3A+SUVWS+jusnWpVBU=;
	b=rTsS3oVXYkFjC8zcyl7cD9cyy5wAkg7Q2CyGIswfPUMXlizQHg+eVdBud4Dfg/jJkw7F
	 JJkrTJOVh9XOXSwQmE5p+glF4fVVXrIu5wqr+FfwfE2dl6sNb0sqDA7ePKKdpuHA1fOLU
	 2bhC1RrmEoOpb+5Q8O1hJKL4NPiIyGybDJ0vBD/7Zo24aXb2qD3P9jaChX4m6ar1DDP42
	 0XA/0zV86F9mI+rFyhH+rozIv44+giKzIHSTIGr8CCdZa4RT8flfcieHQpDzdCBL3Hd8M
	 jc75tm1rFtESHgFRe7ANTyEtFS2dvsoOba4NwG5u5Y9UHn8P6JBbDv3hJ0RbyYzpEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GtnmdoVU;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28E7606A329
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 15:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GtnmdoVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795964961; x=1827500961;
  h=date:from:to:cc:subject:message-id;
  bh=PIh94Wf7g709qBUQJ+MowBkt8qQUf1B1MeIYS/zISZE=;
  b=GtnmdoVU3mfekK14lL5ZbjsKGdjL8DHEZ2xTWt8LLNsMR1KNuag/w+WC
   YzzbTq0aPIs7sZ82xTMVT8ackOaxrdcR0S10HjC/q8ZCgEUS/iwnKM+9x
   7ZYaSznWkad0AYw4Ybl9ncIYwrNWqPyvwgAXxg/DVkR1XbIs7l/NEnJXR
   bumLQZawcp2AFEtU3/K4hLf42Z43UJ3vnmxeJGT4x92DRKDdOEPUA0ywy
   B8atkXv4sQdKRK3gR/iMvHGjJpbM6oJNZBvdscjZN/mNqF4hCt++tfMwO
   XAUwLQTpFhFppNGr2CtTWzy+RzteTRdd8L9y36+GfdH4S0gKh9ubjCLEC
   A==;
X-CSE-ConnectionGUID: E0NKOgTVRZKN4BI8sXbC7g==
X-CSE-MsgGUID: t3ZTfv7GSzeDs6XtmhRogw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4709103"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4709103"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 07:09:21 -0800
X-CSE-ConnectionGUID: ihWPF+bdRgalxxF3I2o4fQ==
X-CSE-MsgGUID: nkzmN3f5SZapdxvJNAEM+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12870812"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 07:09:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXgWj-0000000015O-1Sgb;
	Sun, 29 Nov 2026 15:09:17 +0000
Date: Sun, 29 Nov 2026 16:08:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 238/249] ld.lld: error: undefined
 symbol: memcg_list_lru_alloc
Message-ID: <20261129160638.fvhHTsta-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   343877146c4c695d103e5a7daf6c2a759a963c3f
commit: d364278c2636a6458ef09d065b1570f4c033e1fb [238/249] mm: Let zswap store a folio in pieces
:::::: branch date: 3 hours ago
:::::: commit date: 15 hours ago
config: s390-randconfig-2000-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129160638.fvhHTsta-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129160638.fvhHTsta-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129160638.fvhHTsta-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: memcg_list_lru_alloc
   >>> referenced by zswap.c:1678 (mm/zswap.c:1678)
   >>>               mm/zswap.o:(zswap_store_begin) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
