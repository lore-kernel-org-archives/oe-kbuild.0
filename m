Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211427;
	b=swxzoMtzLp+HPrsWc4NoDox2UqTtv8VwkBqiy9P2K0+dkibG9UlyxpBn3oPnGzuK5eed
	 AmH6MJ573gnUG/ED51a2kBX5nqrxEljfn8jkJE0RCuOAGf4Ti91PaWjNb/nAGyBcckPIC
	 1T6KaZQaF/UM0IFP9Y4Anxv8mDPu4a5wm3rx0E8Vu/AbuCyxF5Kss9pZ4EH4tzhaU+Wb6
	 doQbw2O7MQ28f4QZ3gQJOFI8P5oMf5bKwfrwVWTVrLmQnKwJKM/n4dQWdu+TZ50n2dYzL
	 ds+sEfR2mjIse7j0yaT7VDeXimgXhD48R9lxWUHKPf2F02VZl2nFdJdZfXI5bvBpJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xGErKRnvamUAgqll9XrUKxk8lAT8fBPe1Qcz/x74INA=;
	b=W1qbGM2XkrzbHMNmUkEMVy/1UxQ2lDNNvp4XZbKsaugd0eY5n6hQAQmIiIcaFlPyiTU3
	 BMqOFP+3Ysokfxb2y7sjM/9XLK1ShhYP0GenxL3lZ5DBrkSjJrGcp5w1lPBONAO5d+XuA
	 Lowey0iLC1Mcw0Zl89Eyw8BjXrsoKMDJhzyfUphZZy8fskUH5wlEB08a710pLQypLRdly
	 FGeEaf8weMvdDq+aw9gameKuhORo4yT7vbxvvsTkIzkwjYtWQhsXM5NSMkmtkPlcDE+ip
	 nKq0jBNw4fzCx56VY0C1MFp7zB8E/U7KkuYTwd0RxoljVLT/W+gCcQB4nWXUSqLGfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxiTWDFp;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A40606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxiTWDFp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211427; x=1827747427;
  h=date:from:to:cc:subject:message-id;
  bh=xGErKRnvamUAgqll9XrUKxk8lAT8fBPe1Qcz/x74INA=;
  b=NxiTWDFpgmWKExssqM/YkDAAT+nObLm7Ktr9kLJqlaP3zxMEM+WBEWlX
   igWIRfrqvokYKoFaXl+XPCIZXzXCsjnCb6n15L2SrIQtAQKc/HT33QqTW
   igvHNvNaJPDrz/+aOKUfMn5XoWv1mYLpeLrX85mguP/HMbD+O0EOgD2Fo
   Emvmk5vObBHfT5Y1fFr9GLyUyr9E8d7yrR66m5MJAPugEZpI5O9eDClaz
   DECfImdXQ4lQ3RMtxYnI6QcxnwCqD8GsVVJ6qx4Ys/jZWmeKGyTA/tCL4
   gAEQCNgxugZ5Pq0pNaUAtYoEcHNa/ISDIuxUO/xUt9I5m4Y33Za4sFg9K
   Q==;
X-CSE-ConnectionGUID: N+KfxJsrRcCkUrHume2jxA==
X-CSE-MsgGUID: MKEG3vB8TOaJi2Ov7mmDXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5041940"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5041940"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:37:06 -0800
X-CSE-ConnectionGUID: Rt/K0A8BQIytBWZtKfiagg==
X-CSE-MsgGUID: JkkWV7X9R8O7Uj/Mfo8lxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13782205"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 03:37:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYidz-000000002wo-3J1y;
	Wed, 02 Dec 2026 11:37:03 +0000
Date: Wed, 02 Dec 2026 12:36:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/nvmem/m24lr.c:343:24: sparse: warning: cast to
 restricted __le16
Message-ID: <20261202123040.QucVF99z-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/nvmem/m24lr.c:343:24: sparse: warning: cast to restricted __le16"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Wolfram Sang <wsa-dev@sang-engineering.com>
CC: Srinivas Kandagatla <srini@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: cf09b7a05618bea99468b67fe80202efba1b48ad eeprom: move nvmem EEPROM drivers to drivers/nvmem/
date:   4 months ago
:::::: branch date: 19 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202123040.QucVF99z-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202123040.QucVF99z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cf09b7a05618 ("eeprom: move nvmem EEPROM drivers to drivers/nvmem/")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/nvmem/m24lr.c:343:24: sparse: warning: cast to restricted __le16
>> drivers/nvmem/m24lr.c:343:24: sparse: warning: cast from restricted __le64
>> drivers/nvmem/m24lr.c:346:24: sparse: warning: cast to restricted __le32
   drivers/nvmem/m24lr.c:346:24: sparse: warning: cast from restricted __le64
>> drivers/nvmem/m24lr.c:117:9: sparse: warning: Initializer entry defined twice
   drivers/nvmem/m24lr.c:118:9: sparse:   also defined here

vim +343 drivers/nvmem/m24lr.c

cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  323  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  324  static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  325  				 unsigned int reg_addr,
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  326  				 unsigned int reg_size)
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  327  {
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  328  	ssize_t ret;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  329  	__le64 input = 0;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  330  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  331  	ret = m24lr_read(m24lr, (u8 *)&input, reg_size, reg_addr, false);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  332  	if (IS_ERR_VALUE(ret))
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  333  		return ret;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  334  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  335  	if (ret != reg_size)
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  336  		return -EINVAL;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  337  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  338  	switch (reg_size) {
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  339  	case 1:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  340  		*val = *(u8 *)&input;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  341  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  342  	case 2:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17 @343  		*val = le16_to_cpu((__le16)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  344  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  345  	case 4:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17 @346  		*val = le32_to_cpu((__le32)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  347  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  348  	case 8:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  349  		*val = le64_to_cpu((__le64)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  350  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  351  	default:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  352  		return -EINVAL;
b009c1dbfc9854 drivers/misc/eeprom/m24lr.c Chen Ni              2025-08-21  353  	}
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  354  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  355  	return 0;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  356  }
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  357  

:::::: The code at line 343 was first introduced by commit
:::::: cd5c5e0231c538a5d2d4a73f3b3ffc77ff08449c eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips

:::::: TO: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
