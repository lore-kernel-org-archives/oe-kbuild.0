Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698235;
	b=eb3cwCxfxoZPVhO4HHeRoQ/tRnivvltHTcfzOi/OmzrGYbBtuQZIKJGt2g+FPvbYCDGx
	 DG6FKh8zVUCyX9UNvHbx5dULk/x+fybtn7cIYB3E8fp8wDn5caJgpYCpkimM9SuEHi6/O
	 90n2EngU/4e6h8n0maFGFLK6aFl8Ldr7dGfP6UZ4hch+Al/FCqvCK+PioKSihv/NZhCHi
	 4zwAJ9FgqiHBUJmx93knjgrcSa33BRDifNGSpw8m/WSHptbhUP96tJ5GI5T3Qw6afbFj/
	 e40X5rY96HJQTCeFtSykJuFefAgNhct6tlqa0WldqW7O1IHFmZfIIMoVTqhkK7bfvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698235;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ka/3ZVDX/5arFI12TgEeAuQyTTYm8d97QHe0ivCdPvA=;
	b=SwQKF4oOn2rvF6OKQ357PunkWRRmQjvVoRx+lZxx0TOfHF8bF3CU4WO3FB+9+6j7v8Zm
	 /vpRZiC/Ur4ofuj5ZV619fb4RJV4XKp2RdfCr5kW0TxHR0SwHDwxbNg3TyZBzwrsyRs3H
	 bR6u7XZ1Fuzv5CsSkET6/bBRh/YSVy0fkbIqatnGufMLpXXs22SyBLInquIAx95Kv975i
	 R4vSOBtASb/MpsKRQluxNb7mYzMsrhCQLyZ3S7wSw04biN+mZdS0rBDSWfXlshp+HGewQ
	 bwJM/OXvX53Ny3daGk6PxWUsGLssg28Omn8uiZ4KHTtcKEFyIBP1g9c3SitClpxW0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGSkyGY3;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E19606A695
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 02:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E19606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGSkyGY3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796698234; x=1828234234;
  h=date:from:to:cc:subject:message-id;
  bh=ka/3ZVDX/5arFI12TgEeAuQyTTYm8d97QHe0ivCdPvA=;
  b=YGSkyGY30hkR+az220tgyNG5c+MdBSM3xQS/SWq8Fvy9vqP9PkJHIV1A
   3ZHvdTuOAHbPoCaBHYXisoLun9v5Y4K51JbipPyJVuKjF92mFPwbfSwip
   vNk01TkjE535ZIa7QnFwFjS0XOKi04//UQLQsbGLkQI8WCJxq66ix+mlA
   x+msjuCx4PP/dScIJkh++BuW5MVUlowVzGynqhLG3rZGURktqnBPajtA6
   I2y+BjeYNOrZKsUUj/c0KM2mkXH0eF9qWDs3kz8iHKffuM8WaJf7f5WgK
   s2kIb47wrSJCXVMc8uiksW5sVU2uVQIZRFy6/zOqZe2vg63KfF9SIs4Xa
   w==;
X-CSE-ConnectionGUID: L4sj/tj4RKuirTnfNupLRQ==
X-CSE-MsgGUID: JFQODzqhRla9595zNWwiHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5490049"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5490049"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:49:07 -0800
X-CSE-ConnectionGUID: 9f4ubehHTWiRHwLlBbfzbA==
X-CSE-MsgGUID: ZfGd3Eo8TEWRUhwEJDhLxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15109993"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 07 Dec 2026 18:49:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xalGJ-000000005kc-2KRI;
	Tue, 08 Dec 2026 02:49:03 +0000
Date: Tue, 08 Dec 2026 03:48:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/240-isp 104/105]
 drivers/media/platform/apple/msr/piodma.c:142:3: error: implicit declaration
 of function 'readq_relaxed'; did you mean 'readw_relaxed'?
Message-ID: <20261208034352.w7PsjDe2-lkp@intel.com>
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
TO: Sofus Forstreuter <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

Hi Sofus,

FYI, the error/warning still remains.

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   37066eb01395b1afdadb2cfe3ed9be919ec48982
commit: a8d695c590dce32e51a585ee96711819849e01be [104/105] media: apple: msr: add piodma
:::::: branch date: 11 hours ago
:::::: commit date: 9 days ago
config: nios2-randconfig-r2309-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208034352.w7PsjDe2-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208034352.w7PsjDe2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208034352.w7PsjDe2-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/asm-generic/bug.h:31,
                    from ./arch/nios2/include/generated/asm/bug.h:1,
                    from include/linux/bug.h:5,
                    from include/linux/thread_info.h:13,
                    from include/asm-generic/current.h:6,
                    from ./arch/nios2/include/generated/asm/current.h:1,
                    from include/linux/sched.h:12,
                    from include/linux/ratelimit.h:6,
                    from drivers/media/platform/apple/msr/piodma.c:8:
   drivers/media/platform/apple/msr/piodma.c: In function 'dbg_registers':
>> drivers/media/platform/apple/msr/piodma.c:142:3: error: implicit declaration of function 'readq_relaxed'; did you mean 'readw_relaxed'? [-Werror=implicit-function-declaration]
     142 |   readq_relaxed(ctx->reg + MEM_RD_ADDR));
         |   ^~~~~~~~~~~~~
   include/linux/printk.h:483:19: note: in definition of macro 'printk_index_wrap'
     483 |   _p_func(_fmt, ##__VA_ARGS__);    \
         |                   ^~~~~~~~~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |  ^~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      90 |   pr_info("piodma: " fmt, ##args); \
         |   ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:141:2: note: in expansion of macro 'pio_dbg'
     141 |  pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
         |  ^~~~~~~
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
       5 | #define KERN_SOH "\001"  /* ASCII Start Of Header */
         |                  ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
     483 |   _p_func(_fmt, ##__VA_ARGS__);    \
         |           ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |  ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
      14 | #define KERN_INFO KERN_SOH "6" /* informational */
         |                   ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      90 |   pr_info("piodma: " fmt, ##args); \
         |   ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:141:2: note: in expansion of macro 'pio_dbg'
     141 |  pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
         |  ^~~~~~~
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
       5 | #define KERN_SOH "\001"  /* ASCII Start Of Header */
         |                  ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
     483 |   _p_func(_fmt, ##__VA_ARGS__);    \
         |           ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |  ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
      14 | #define KERN_INFO KERN_SOH "6" /* informational */
         |                   ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      90 |   pr_info("piodma: " fmt, ##args); \
         |   ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:143:2: note: in expansion of macro 'pio_dbg'
     143 |  pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
         |  ^~~~~~~
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
       5 | #define KERN_SOH "\001"  /* ASCII Start Of Header */
         |                  ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
     483 |   _p_func(_fmt, ##__VA_ARGS__);    \
         |           ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |  ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
      14 | #define KERN_INFO KERN_SOH "6" /* informational */
         |                   ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      90 |   pr_info("piodma: " fmt, ##args); \
         |   ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:146:2: note: in expansion of macro 'pio_dbg'
     146 |  pio_dbg(2, "PIO_RD_ADDR: %#llx\n",
         |  ^~~~~~~
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
       5 | #define KERN_SOH "\001"  /* ASCII Start Of Header */
         |                  ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
     483 |   _p_func(_fmt, ##__VA_ARGS__);    \
         |           ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |  ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
      14 | #define KERN_INFO KERN_SOH "6" /* informational */
         |                   ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     584 |  printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      90 |   pr_info("piodma: " fmt, ##args); \
         |   ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:148:2: note: in expansion of macro 'pio_dbg'
     148 |  pio_dbg(2, "PIO_WR_ADDR: %#llx\n",
         |  ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c: In function 'piodma_init':
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'dma_addr_t' {aka 'unsigned int'} [-Wformat=]


vim +142 drivers/media/platform/apple/msr/piodma.c

a8d695c590dce3 Sofus Forstreuter 2026-11-16   @8  #include <linux/ratelimit.h>
a8d695c590dce3 Sofus Forstreuter 2026-11-16    9  #include <linux/interrupt.h>
a8d695c590dce3 Sofus Forstreuter 2026-11-16   10  #include <linux/dma-mapping.h>
a8d695c590dce3 Sofus Forstreuter 2026-11-16   11  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   12  #include "piodma.h"
a8d695c590dce3 Sofus Forstreuter 2026-11-16   13  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   14  #define CFG	0x00
a8d695c590dce3 Sofus Forstreuter 2026-11-16   15  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   16  #define IRQ_STS			0x04
a8d695c590dce3 Sofus Forstreuter 2026-11-16   17  #define IRQ_EN			0x08
a8d695c590dce3 Sofus Forstreuter 2026-11-16   18  #define IRQ_DONE		BIT(0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   19  #define IRQ_CMD_PARSE_ERR	BIT(1)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   20  #define IRQ_SEQ_FIFO_OVERFLOW	BIT(2)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   21  #define IRQ_AXI_BUS_ERR		BIT(3)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   22  #define IRQ_BOUNDS_ERR		BIT(4)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   23  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   24  #define STATUS			0x0c
a8d695c590dce3 Sofus Forstreuter 2026-11-16   25  #define STATUS_CMD_FREE		GENMASK(4, 0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   26  #define STATUS_CMD_COMPLETED	GENMASK(20, 16)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   27  #define STATUS_BUSY		BIT(31)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   28  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   29  #define DMA_CFG_MEM_SRC		0x10
a8d695c590dce3 Sofus Forstreuter 2026-11-16   30  #define DMA_CFG_MEM_DAT		0x14
a8d695c590dce3 Sofus Forstreuter 2026-11-16   31  #define DMA_CFG_MEM_DST		0x18
a8d695c590dce3 Sofus Forstreuter 2026-11-16   32  #define DMA_CFG_PIO_RD		0x1c
a8d695c590dce3 Sofus Forstreuter 2026-11-16   33  #define DMA_CFG_PIO_WR		0x20
a8d695c590dce3 Sofus Forstreuter 2026-11-16   34  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   35  #define DMA_CFG_PIO_BASE_CNT	4
a8d695c590dce3 Sofus Forstreuter 2026-11-16   36  #define DMA_CFG_PIO_BASE_ADDR_LO(i)	(0x24 + (i) * 4)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   37  #define DMA_CFG_PIO_BASE_ADDR_HI(i)	(0xf0 + (i) * 4)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   38  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   39  #define MEM_DST_ADDR_LO	0x44
a8d695c590dce3 Sofus Forstreuter 2026-11-16   40  #define MEM_DST_ADDR_HI	0x48
a8d695c590dce3 Sofus Forstreuter 2026-11-16   41  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   42  #define MEM_SRC_ADDR_LO	0x4c
a8d695c590dce3 Sofus Forstreuter 2026-11-16   43  #define MEM_SRC_ADDR_HI	0x50
a8d695c590dce3 Sofus Forstreuter 2026-11-16   44  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   45  #define CMD_CTRL	0x54
a8d695c590dce3 Sofus Forstreuter 2026-11-16   46  #define CMD_CTRL_RUN	BIT(0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   47  #define CMD_CTRL_TYPE	GENMASK(2, 1)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   48  /*
a8d695c590dce3 Sofus Forstreuter 2026-11-16   49   * Uses high bits of CMD_CTX to fill CMD_TAG, might be related to the
a8d695c590dce3 Sofus Forstreuter 2026-11-16   50   * seemingly 4 missing DMA_CFG_PIO_BASE_ADDR
a8d695c590dce3 Sofus Forstreuter 2026-11-16   51   */
a8d695c590dce3 Sofus Forstreuter 2026-11-16   52  #define CMD_CTRL_CTX1	BIT(3)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   53  #define CMD_CTRL_IRQ	BIT(4)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   54  #define CMD_CTRL_CNT	GENMASK(28, 8)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   55  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   56  #define HW_VERSION	0xb4
a8d695c590dce3 Sofus Forstreuter 2026-11-16   57  #define ERR		0xc4
a8d695c590dce3 Sofus Forstreuter 2026-11-16   58  #define ERR_PARSE_CNT	GENMASK(15, 0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   59  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   60  #define CMD_CTX		0xd8
a8d695c590dce3 Sofus Forstreuter 2026-11-16   61  #define CMD_CTX_TAG	GENMASK(7, 0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   62  #define DONE_CMD_TAG	0xdc
a8d695c590dce3 Sofus Forstreuter 2026-11-16   63  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   64  #define MEM_RD_ADDR	0x90
a8d695c590dce3 Sofus Forstreuter 2026-11-16   65  #define MEM_WR_ADDR	0x98
a8d695c590dce3 Sofus Forstreuter 2026-11-16   66  #define PIO_RD_ADDR	0xa0
a8d695c590dce3 Sofus Forstreuter 2026-11-16   67  #define PIO_WR_ADDR	0xa8
a8d695c590dce3 Sofus Forstreuter 2026-11-16   68  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   69  enum packet_type {
a8d695c590dce3 Sofus Forstreuter 2026-11-16   70  	PK_TYPE_RW = 1,
a8d695c590dce3 Sofus Forstreuter 2026-11-16   71  	PK_TYPE_LINK = 3,
a8d695c590dce3 Sofus Forstreuter 2026-11-16   72  };
a8d695c590dce3 Sofus Forstreuter 2026-11-16   73  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   74  #define PK_TYPE		GENMASK(1, 0)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   75  #define PK_RW_START	GENMASK(17, 2)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   76  #define PK_RW_CNT	GENMASK(29, 18)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   77  #define PK_RW_BASE_SEL	GENMASK(31, 30)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   78  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   79  #define PK_LINK_SIZE	GENMASK(23, 4)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   80  #define PK_LINK_FLAG	BIT(26) /* ?? */
a8d695c590dce3 Sofus Forstreuter 2026-11-16   81  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   82  #define PK_SIZE		PAGE_SIZE
a8d695c590dce3 Sofus Forstreuter 2026-11-16   83  #define PK_MAX_OFF	0x10000
a8d695c590dce3 Sofus Forstreuter 2026-11-16   84  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   85  int piodebug;
a8d695c590dce3 Sofus Forstreuter 2026-11-16   86  module_param(piodebug, int, 0644);
a8d695c590dce3 Sofus Forstreuter 2026-11-16   87  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   88  #define pio_dbg(level, fmt, args...) do { \
a8d695c590dce3 Sofus Forstreuter 2026-11-16   89  	if (piodebug >= (level)) \
a8d695c590dce3 Sofus Forstreuter 2026-11-16   90  		pr_info("piodma: " fmt, ##args); \
a8d695c590dce3 Sofus Forstreuter 2026-11-16   91  } while (false)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   92  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   93  #define pio_err(fmt, args...) \
a8d695c590dce3 Sofus Forstreuter 2026-11-16   94  	pr_err("piodma %s: " fmt, __func__, ##args)
a8d695c590dce3 Sofus Forstreuter 2026-11-16   95  
a8d695c590dce3 Sofus Forstreuter 2026-11-16   96  struct piodma_ctx {
a8d695c590dce3 Sofus Forstreuter 2026-11-16   97  	void __iomem *reg;
a8d695c590dce3 Sofus Forstreuter 2026-11-16   98  	const struct resource *res;
a8d695c590dce3 Sofus Forstreuter 2026-11-16   99  	struct {
a8d695c590dce3 Sofus Forstreuter 2026-11-16  100  		u32 *cpu;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  101  		dma_addr_t addr;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  102  		size_t size;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  103  	} buf;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  104  	struct device *dev;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  105  	size_t cnt;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  106  	size_t cmd_cnt;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  107  	size_t base[DMA_CFG_PIO_BASE_CNT];
a8d695c590dce3 Sofus Forstreuter 2026-11-16  108  	struct delayed_work err_work;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  109  	void *cb_prv;
a8d695c590dce3 Sofus Forstreuter 2026-11-16  110  	void (*cb)(void *prv, enum piodma_completion_status status);
a8d695c590dce3 Sofus Forstreuter 2026-11-16  111  };
a8d695c590dce3 Sofus Forstreuter 2026-11-16  112  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  113  static void dbg_registers(struct piodma_ctx *ctx)
a8d695c590dce3 Sofus Forstreuter 2026-11-16  114  {
a8d695c590dce3 Sofus Forstreuter 2026-11-16  115  	int status = readl_relaxed(ctx->reg + STATUS);
a8d695c590dce3 Sofus Forstreuter 2026-11-16  116  	int irqstatus = readl_relaxed(ctx->reg + IRQ_STS);
a8d695c590dce3 Sofus Forstreuter 2026-11-16  117  	int err = readl_relaxed(ctx->reg + ERR);
a8d695c590dce3 Sofus Forstreuter 2026-11-16  118  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  119  	pio_dbg(1, "irq: %#x %s%s%s%s%s", irqstatus,
a8d695c590dce3 Sofus Forstreuter 2026-11-16  120  		irqstatus & IRQ_DONE ? "OK " : "",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  121  		irqstatus & IRQ_CMD_PARSE_ERR ? "CMD_PARSE_ERR " : "",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  122  		irqstatus & IRQ_SEQ_FIFO_OVERFLOW ? "FIFO_OVERFLOW " : "",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  123  		irqstatus & IRQ_AXI_BUS_ERR ? "AXI_BUS_ERR " : "",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  124  		irqstatus & IRQ_BOUNDS_ERR ? "BOUNDS_ERR " : "");
a8d695c590dce3 Sofus Forstreuter 2026-11-16  125  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  126  	if (err)
a8d695c590dce3 Sofus Forstreuter 2026-11-16  127  		pio_err("err %#x parse cnt %ld\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  128  		       err, FIELD_GET(ERR_PARSE_CNT, err));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  129  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  130  	pio_dbg(2, "status: %#x free %ld completed %ld busy %s\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  131  		status,
a8d695c590dce3 Sofus Forstreuter 2026-11-16  132  		FIELD_GET(STATUS_CMD_FREE, status),
a8d695c590dce3 Sofus Forstreuter 2026-11-16  133  		FIELD_GET(STATUS_CMD_COMPLETED, status),
a8d695c590dce3 Sofus Forstreuter 2026-11-16  134  		FIELD_GET(STATUS_BUSY, status) ? "YES" : "NO");
a8d695c590dce3 Sofus Forstreuter 2026-11-16  135  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  136  	pio_dbg(2, "cfg %#x ctx %#x tag %#x",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  137  		readl_relaxed(ctx->reg + CFG),
a8d695c590dce3 Sofus Forstreuter 2026-11-16  138  		readl_relaxed(ctx->reg + CMD_CTX),
a8d695c590dce3 Sofus Forstreuter 2026-11-16  139  		readl_relaxed(ctx->reg + DONE_CMD_TAG));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  140  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  141  	pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16 @142  		readq_relaxed(ctx->reg + MEM_RD_ADDR));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  143  	pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  144  		readq_relaxed(ctx->reg + MEM_WR_ADDR));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  145  
a8d695c590dce3 Sofus Forstreuter 2026-11-16  146  	pio_dbg(2, "PIO_RD_ADDR: %#llx\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  147  		readq_relaxed(ctx->reg + PIO_RD_ADDR));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  148  	pio_dbg(2, "PIO_WR_ADDR: %#llx\n",
a8d695c590dce3 Sofus Forstreuter 2026-11-16  149  		readq_relaxed(ctx->reg + PIO_WR_ADDR));
a8d695c590dce3 Sofus Forstreuter 2026-11-16  150  }
a8d695c590dce3 Sofus Forstreuter 2026-11-16  151  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
