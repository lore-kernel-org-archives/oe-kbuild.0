Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697576;
	b=T1Bq2A/Xzi8Oyw8dSYxJELx/ElYI9VjADIM2HE+NS/HnBfvpL2sLBfFFBu2Y+IyP47Vc
	 15j2PwVAlmkdv1qN3zRax2rYdZ81LGZoDOudVRC2KTvbaT2+aTGgRKM4l3ZClaL7i7iV8
	 kdcVM3qyIhnjXW0WnrhTNN+Vu/6BPNji3Zgx3GoCdzJIYX54JWOB+k4uzF7pdrGYTPla4
	 EY+McPixLlQN7Au0fn8cMR33ZmXdBQOg0IVHEJCM0XKe0/o3WSn/l0mTY71upYkjOgnCV
	 prwbaPo3alfGOwAM1qh3oGogxPQ25x4L/Gg22SHD0v6OcP554fr+WRE20R10IfNvJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697576;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mN29kWc3+eK1g8q8ZzJBo4csRU8KYpJBkyGlVPIY7Rk=;
	b=JsWvAK9c0/dn1yVDq9u6Hcr+IWqKgSHCojTxB315cYff+vVNm/CSZ8xyEOcUxpc16H49
	 zIjOXz0CFK7hobUmIENt4Nr5gmwOm0Ay9fAIRFCSOO3pj7uwNS3FURGlEPdmBbbSU1LkT
	 pxez8LtS6jkRbLfkSnBmy7j7wuJ+2znMWzCzsqIsftkLcejM0FSPBaYXxIdhMLPQG1pk0
	 DnbGbfC1MTSFAgXFRz8yady18r1ZatwmJ/AeGm5j64EK4PoznEVOMQVBuusxSF4pMyx+u
	 SqJnAU4Zg87OgxWdNbJpoDwETKOnOjstw40YFqllHkbP9CxEBdORu93uRzSGXbQFuKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PUpuPZuI;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E613606A689
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 06:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E613606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PUpuPZuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798697575; x=1830233575;
  h=date:from:to:cc:subject:message-id;
  bh=mN29kWc3+eK1g8q8ZzJBo4csRU8KYpJBkyGlVPIY7Rk=;
  b=PUpuPZuIxeZuQYqiK80JCwcEFMJoUdYZ/V1QP+4UeVOziQJifD+7mmNH
   MJ5L3xKMvCD7ujst5OEjRNjY6cW+EssSPKh1h4hp+vyo7cDyoPeca2G6W
   PaqrPSCAeP6enMd56colghCHp7EwmrPv7XLk9GByhGe3PPHIIz0krzrcH
   53wUb8tJw65IcWBGyW8YzC/bThqONS80pMSCaOBTiHPp+aI0yS9KcUYWP
   pR9YGCLdCkMYDGcYw2S1OtZVzLZjM0cVKfhSlXDHBqvr5qIG7Q3xRjRyk
   Cz7zVpJbAyrSWa0tc1P/UrFbDzqpBNnGmImyUawtBR3x2olJZ7zpnbcYq
   A==;
X-CSE-ConnectionGUID: GOWYcj1QSRKhp3FNSnHjow==
X-CSE-MsgGUID: 5MiXZ1TQQPmlyDycefEYXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7527607"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7527607"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:12:55 -0800
X-CSE-ConnectionGUID: a5VoTURiRGiWR7fUSrioiA==
X-CSE-MsgGUID: EQNiiWXLS0KJPxvV7JoVmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20877202"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 22:12:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj9P9-000000000JH-2Z6D;
	Thu, 31 Dec 2026 06:12:51 +0000
Date: Thu, 31 Dec 2026 07:12:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [axboe:for-next 9/20] ERROR: modpost: __ex_table+0xb74
 references non-executable section '.debug_rnglists'
Message-ID: <20261231070815.H30UPoJk-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
head:   672dbbe67349cdb18964e2eb7c93cefb237840ce
commit: aa0ea41105f60d3a30eb1f407069dff1ff482f20 [9/20] Merge branch 'io_uring-7.5' into for-next
:::::: branch date: 12 hours ago
:::::: commit date: 2 days ago
config: riscv-randconfig-2002-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231070815.H30UPoJk-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231070815.H30UPoJk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231070815.H30UPoJk-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

   WARNING: modpost: vmlinux: section mismatch in reference: vcpu_stall_detector_irq+0x6 (section: .text.unlikely) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __setup_mtdpart_setup+0x0 (section: .init.setup) -> ne_gcc_seca_driver_exit (section: .exit.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linear_intr_irq_chip+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: stm32mp_exti_chip_direct+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: uniphier_aidet_irq_chip+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: meson_gpio_irq_chip+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: qcom_pdc_gic_chip+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: apple_msi_bottom_chip+0x28 (section: .data.rel) -> autofs_dev_ioctl_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: __compound_literal+0x4 (section: .data.rel) -> fuse_dev_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: vpe_v3_0_funcs+0x190c (section: .data.rel) -> .LVL80 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: ggtt_iov_suite+0x110 (section: .data.rel) -> lockdep_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: ggtt_suite+0x110 (section: .data.rel) -> lockdep_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: dax_fs_type+0x0 (section: .data.rel) -> clk_mt8196_disp0_drv_exit (section: .exit.text)
   WARNING: modpost: vmlinux: section mismatch in reference: qnoc_driver+0x14 (section: .data.rel) -> proc_execdomains_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: qnoc_driver+0x2c (section: .data.rel) -> reserve_setup (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: qnoc_driver+0x2c (section: .data.rel) -> sysctl_init_bases (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x4 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x8 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0xc (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x10 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x1c (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x40 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: linkwatch_work+0x4c (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: 0xb74 (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xb74 references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xb80 (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xb80 references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xb8c (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xb8c references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xb98 (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xb98 references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xba4 (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xba4 references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbb0 (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xbb0 references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbbc (section: __ex_table) -> .LLRL344 (section: .debug_rnglists)
>> ERROR: modpost: __ex_table+0xbbc references non-executable section '.debug_rnglists'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbdc (section: __ex_table) -> .LASF1742 (section: .debug_str)
   ERROR: modpost: __ex_table+0xbdc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbe0 (section: __ex_table) -> .LASF1635 (section: .debug_str)
   ERROR: modpost: __ex_table+0xbe0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbe8 (section: __ex_table) -> .LASF1745 (section: .debug_str)
   ERROR: modpost: __ex_table+0xbe8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbec (section: __ex_table) -> .LASF1741 (section: .debug_str)
   ERROR: modpost: __ex_table+0xbec references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xbf4 (section: __ex_table) -> .LASF171 (section: .debug_str)
   ERROR: modpost: __ex_table+0xbf4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc00 (section: __ex_table) -> .LASF174 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc00 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc04 (section: __ex_table) -> .LASF88 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc04 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc0c (section: __ex_table) -> .LASF1309 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc0c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc10 (section: __ex_table) -> .LASF1311 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc10 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc18 (section: __ex_table) -> .LASF1313 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc18 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc1c (section: __ex_table) -> .LASF1315 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc1c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc24 (section: __ex_table) -> .LASF1317 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc24 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc28 (section: __ex_table) -> .LASF1319 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc28 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc30 (section: __ex_table) -> .LASF1321 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc30 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc34 (section: __ex_table) -> .LASF1323 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc34 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc3c (section: __ex_table) -> .LASF1325 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc3c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc40 (section: __ex_table) -> .LASF1327 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc40 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc6c (section: __ex_table) -> .LASF1068 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc6c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc70 (section: __ex_table) -> .LASF1070 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc70 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc78 (section: __ex_table) -> .LASF1072 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc78 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc7c (section: __ex_table) -> .LASF1074 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc7c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc84 (section: __ex_table) -> .LASF1446 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc84 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc88 (section: __ex_table) -> .LASF1394 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc88 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc90 (section: __ex_table) -> .LASF1449 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc90 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc94 (section: __ex_table) -> .LASF1451 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc94 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xc9c (section: __ex_table) -> .LASF630 (section: .debug_str)
   ERROR: modpost: __ex_table+0xc9c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xca0 (section: __ex_table) -> .LASF343 (section: .debug_str)
   ERROR: modpost: __ex_table+0xca0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xca8 (section: __ex_table) -> .LASF633 (section: .debug_str)
   ERROR: modpost: __ex_table+0xca8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcac (section: __ex_table) -> .LASF560 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcac references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcb4 (section: __ex_table) -> .LASF636 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcb4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcb8 (section: __ex_table) -> .LASF563 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcb8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcc0 (section: __ex_table) -> .LASF639 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcc0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcc4 (section: __ex_table) -> .LASF563 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcc4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xccc (section: __ex_table) -> .LASF642 (section: .debug_str)
   ERROR: modpost: __ex_table+0xccc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcd0 (section: __ex_table) -> .LASF563 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcd0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcd8 (section: __ex_table) -> .LASF850 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcd8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcdc (section: __ex_table) -> .LASF635 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcdc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xce4 (section: __ex_table) -> .LASF853 (section: .debug_str)
   ERROR: modpost: __ex_table+0xce4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xce8 (section: __ex_table) -> .LASF635 (section: .debug_str)
   ERROR: modpost: __ex_table+0xce8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcf0 (section: __ex_table) -> .LASF856 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcf0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcf4 (section: __ex_table) -> .LASF652 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcf4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xcfc (section: __ex_table) -> .LASF859 (section: .debug_str)
   ERROR: modpost: __ex_table+0xcfc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xd00 (section: __ex_table) -> .LASF657 (section: .debug_str)
   ERROR: modpost: __ex_table+0xd00 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0xd08 (section: __ex_table) -> .LASF862 (section: .debug_str)
   ERROR: modpost: __ex_table+0xd08 references non-executable section '.debug_str'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
