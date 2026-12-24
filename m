Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094820;
	b=wOicvK2LINafvHJYki476d1cn6E/LxsQUSvZOfFNbeGkDJakKW9cM8+HfAv54tRFRjjG
	 0cKiezRYwaDZSn+UmbPBXpCgdCZe2A5Ydq1zTm0fUxr3kambLklfxn3WKXNh7rc5ytpUt
	 RJIzf0lZu2DM36dmbhE9VW/RWJGfBfWwCdD7MLtagq0fQfaBFFuoxwy2aSK5BOMHzrUBX
	 sRE/lQMpakSH5jn6qKgKxvc+/e2DWrja8U6uVjcsv3xBX0o7cxtwts1THGHE8Z8KOoz1/
	 0ta7/3mHuewT1mtq7lDxMCZ5qrjWBrkSx8Doa8XDA41e1qHap7w1AN5EpSivigwU53Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IujhPrVNwqudoeeviD9jWWTspDFwrTwaTgAJImiBoGo=;
	b=O8VpXY24ScdS36G+bEZEtjc1BI8ni3rMJKZVJ0aEDN18/CciqPr+nsfLV1O6aKOIWt38
	 9hzghdqFU26RbTApqxSEz1uRN1yB/+Qqb23k1joNuiCWuUHI5hVnyAUxosddvujlts9yI
	 r/dllK/wDWS7qCo2lh0elRp5qTMt7QaQu7iJ1QR678B/RCSZDeOOO/tRs7IUvOmkmJfnw
	 7meTHnQ+rXRIq2O7osQmtQCULitY4Ixl2/XkbcW8HAljgAWSBRMxV2ufDj2SS7V1NK6Jl
	 Su11pnJqh1VV1qPhVI2E8Qe57c8cAujipSB0a0UCKsrIcb1v3cW8coMOBsK+fFNHGeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6zCqxe6;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2CB606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 06:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6zCqxe6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798094817; x=1829630817;
  h=date:from:to:cc:subject:message-id;
  bh=HjJzWtNPHINv1s1mY7JeabRt94d+PL45LQt0eMl+EyU=;
  b=D6zCqxe627BjLWP9EUMg3xQ9ldg3VrSq1egUouBFtK2nCxtkSTSTMpdS
   EtlC7y9oh5iPxgdJmpQsMO+q5OSR8FBkFCGYHJ2huaQeb92az7BI2Sv1y
   Vp8FgXb7DZVFb/B96Ug0Zfb3CrwLbSSBH42LBBOek4RhXVGpEMgo4aVJi
   xJu8oaysmSfmR5VABvEZ3g5cMCm4KxD7q1Vvt+LH+dkfXoVz6njybHbiK
   X2bwg0TadDrF31ad8AygupypRJL5XqkLrjzP6uQk6GzxhTn06QPVpfmni
   ZL4xpNSTw51mQmPFyOoIWOuzq9AEN4/bnNmoYAYFBcRoXKmRfpYFT+7H/
   g==;
X-CSE-ConnectionGUID: Ug6N4OE/QpKeXzzoFdHDHA==
X-CSE-MsgGUID: wI+jfAp8SveGubn3L3g3UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1103401"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1103401"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:46:57 -0800
X-CSE-ConnectionGUID: L2OUGw6qQBCR2AS3HB/lAQ==
X-CSE-MsgGUID: UN1RoIFpR4qo/jjIaBab7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19805796"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 22:46:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgcbF-000000001jj-2KvT;
	Thu, 24 Dec 2026 06:46:53 +0000
Date: Thu, 24 Dec 2026 07:46:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [mm:for-test 5/5] WARNING: modpost: vmlinux: section
 mismatch in reference: lm95245_detect+0xa8 (section: .text) ->
 kernel_panic_sysctls_init (section: .init.text)
Message-ID: <20261224074029.3qcPe4eB-lkp@intel.com>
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
:::::: Manual check reason: "loongarch: modpost section mismatch, likely toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
head:   23cc3d22341b85c56f535fa3a85fa5699eda998b
commit: 23cc3d22341b85c56f535fa3a85fa5699eda998b [5/5] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224074029.3qcPe4eB-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224074029.3qcPe4eB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224074029.3qcPe4eB-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: __dma_async_device_channel_register+0x2a8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: register_virtio_device+0x80 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: regulator_register+0x444 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: regulator_register+0x8fc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tpm_chip_alloc+0x1bc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tpm_devs_add+0x9c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_device_add+0x158 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_memory_context_list_init+0x230 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: parport_register_port+0x1f0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: parport_register_dev_model+0x2e0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_add+0x13c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_add+0x19c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_link_add+0x384 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __root_device_register+0xd8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: subsys_register.part.0+0xf4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: platform_device_add+0x7c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: platform_device_add+0xe4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: attribute_container_add_device+0x1bc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: faux_device_create_with_groups+0xe0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __auxiliary_device_add+0x5c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: isa_register_driver.part.0+0xe8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fw_create_instance+0xa8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_device_register.part.0+0x218 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_coredumpm_timeout+0x16c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_add_adapter+0xbc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_alloc_device+0x16c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: enclosure_component_alloc+0xe4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: enclosure_register+0x18c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uacce_alloc+0x1f4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssbi_reg_read+0x30 (section: .text) -> .LBB11 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_host_alloc+0x378 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_host_alloc+0x3c4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_alloc_target+0x150 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_sysfs_device_initialize+0x80 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_sysfs_device_initialize+0xd0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_expander_alloc+0x160 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_port_alloc+0x138 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_port_alloc+0x194 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_end_device_alloc+0x11c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_end_device_alloc+0x188 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_phy_alloc+0x134 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_phy_alloc+0x194 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sd_probe+0x27c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_add_ctrl+0x34 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_init_subsystem+0x288 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_cdev_add+0x74 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ata_tlink_add+0xa0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ata_tlink_add+0x144 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ata_tlink_add+0x198 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ata_tport_add+0x8c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tcm_loop_make_scsi_hba+0x1e0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spmi_device_add+0x2c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spmi_controller_alloc+0x1dc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spmi_subdevice_alloc_and_add+0x180 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: slim_alloc_device+0x110 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __uio_register_device+0x254 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __vfio_register_dev+0x80 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vfio_create_group+0x88 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: linedisp_register+0x98 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pcmcia_register_socket+0x158 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pcmcia_device_add.isra.0+0x55c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ulpi_register+0x64 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_alloc_dev+0x234 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_alloc_dev+0x2b4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_set_configuration+0x6fc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_create_ep_devs+0xb4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_hub_create_port_device+0x2ac (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_add_gadget+0xc8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_add_gadget+0x1c8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_ep_set_halt+0x50 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast_vhub_init_dev+0x294 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fsg_common_create_lun+0x258 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_register_cable+0x134 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_register_plug+0x148 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_register_partner+0x170 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_register_port+0x22c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_register_altmode+0x250 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_mux_register.part.0+0x120 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_switch_register.part.0+0x128 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_power_delivery_register+0x170 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: add_pdo+0x19c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_power_delivery_register_capabilities+0x104 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: typec_retimer_register.part.0+0xd0 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tcpci_irq+0xb4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_role_switch_register.part.0+0x104 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __gameport_register_port+0x60 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: devm_rtc_allocate_device+0x130 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_new_client_device+0x314 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_new_client_device+0x3fc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_register_adapter+0x284 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2cdev_attach_adapter.part.0+0x184 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i3c_master_register_new_i3c_devs+0x248 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i3c_master_register_new_i3c_devs+0x2cc (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i3c_master_register_fwnode+0x278 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pps_register_cdev+0xe8 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __w1_attach_slave_device+0xa4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwrseq_device_register.part.0+0x1c4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __power_supply_register.part.0+0x164 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __hwmon_device_register+0x348 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: axiado_tsadc_probe+0x198 (section: .text) -> .LBB2064 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: lm95245_detect+0xa8 (section: .text) -> kernel_panic_sysctls_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: lm95245_probe+0x40 (section: .text) -> setup_panic_sys_info (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: lm95245_probe+0x7c (section: .text) -> kernel_panic_sysfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lm95245_probe+0x124 (section: .text) -> kernel_panic_sysfs_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: lm95245_probe+0x148 (section: .text) -> oops_setup (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: lm95245_probe+0x160 (section: .text) -> panic_on_taint_setup (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_is_visible+0xcc (section: .text) -> alloc_taint_buf (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x3c (section: .text) -> .LVL213 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x68 (section: .text) -> .LVL210 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x6c (section: .text) -> .LVL208 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x78 (section: .text) -> .LVL202 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x7c (section: .text) -> .LVL203 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x84 (section: .text) -> .LVL210 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0x88 (section: .text) -> .LVL207 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_alarm_read+0xdc (section: .text) -> .LVL201 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_read_in+0x98 (section: .text) -> setup_panic_sys_info (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_setup+0x2d8 (section: .text) -> .LBB741 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_core_probe+0x38 (section: .text) -> .LBB962 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_core_probe+0x7c (section: .text) -> .LBB966 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_core_probe+0x80 (section: .text) -> .LBB968 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_core_probe+0xa8 (section: .text) -> .LBB992 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_temp_offset+0x80 (section: .text) -> init_pod_type.isra.0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_fan_pulses+0x44 (section: .text) -> .LBI9747 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_fan_pulses+0x80 (section: .text) -> .LBB9747 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_in_reg+0xac (section: .text) -> .LBI9749 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_auto_temp+0x50 (section: .text) -> .LBB9749 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_auto_pwm+0x84 (section: .text) -> .LBB9751 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_pwm+0xa4 (section: .text) -> .LVL1831 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_weight_temp+0x94 (section: .text) -> .LBB9754 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_fan_time+0xa8 (section: .text) -> .LBI9755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_speed_tolerance+0x48 (section: .text) -> .LBB9755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_target_speed+0x88 (section: .text) -> .LBI9757 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_target_temp+0x44 (section: .text) -> .LBB9757 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_temp_tolerance+0x94 (section: .text) -> .LBB9759 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_pwm_enable+0x78 (section: .text) -> .LBI9760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_pwm_mode+0x44 (section: .text) -> .LBB9760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_store_beep+0x108 (section: .text) -> .LBI9762 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_type+0x14 (section: .text) -> .LBB9762 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_beep+0x3c (section: .text) -> .LBI9764 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_beep+0x120 (section: .text) -> .LBB9764 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_auto_temp+0x3c (section: .text) -> .LBI9765 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_auto_temp+0xe0 (section: .text) -> .LBB9765 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_weight_temp_sel+0x68 (section: .text) -> .LBI9766 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_weight_temp_sel+0x7c (section: .text) -> .LBB9766 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_mode+0x70 (section: .text) -> .LBI9768 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_in_reg+0x3c (section: .text) -> .LBB9768 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_weight_temp+0xe8 (section: .text) -> .LBB9770 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_time+0x3c (section: .text) -> .LVL1837 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_time+0xf0 (section: .text) -> .LBI9771 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_target_temp+0xc0 (section: .text) -> .LBI9773 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_tolerance+0x3c (section: .text) -> .LBB9773 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_tolerance+0xd4 (section: .text) -> .LBB9777 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_temp_offset+0x34 (section: .text) -> .LBI9778 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_min+0x198 (section: .text) -> .LBI9781 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_min+0x1e4 (section: .text) -> .LBB9781 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_min+0x238 (section: .text) -> .LVL1844 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_fan_min+0x244 (section: .text) -> .LBI9786 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm+0x34 (section: .text) -> .LBB9786 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm+0x1b4 (section: .text) -> .LVL1840 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_enable+0x30 (section: .text) -> .LBB9791 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_enable+0x84 (section: .text) -> .LVL1832 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: store_pwm_enable+0x1a0 (section: .text) -> .LVL1856 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: add_temp_sensors+0x40 (section: .text) -> .LVL1847 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_add_template_attr_group+0x128 (section: .text) -> .LBI9797 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xfc (section: .text) -> .LBI9799 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x150 (section: .text) -> .LVL1851 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1d8 (section: .text) -> reserve_region_with_split (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x208 (section: .text) -> .LBI9817 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x260 (section: .text) -> .LBI9820 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x284 (section: .text) -> .LBI9825 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x290 (section: .text) -> .LBB9825 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x2b4 (section: .text) -> .LBI9827 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x2c0 (section: .text) -> .LBB9827 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x2e4 (section: .text) -> .LBI9828 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x2f8 (section: .text) -> .LBB9828 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x334 (section: .text) -> .LBI9829 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x340 (section: .text) -> .LBB9829 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x3a0 (section: .text) -> .LBI9831 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x3c8 (section: .text) -> .LBB9831 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x410 (section: .text) -> .LBB9833 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x41c (section: .text) -> sysctl_init_bases (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x428 (section: .text) -> sysctl_init_bases (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x470 (section: .text) -> file_caps_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x47c (section: .text) -> file_caps_disable (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x488 (section: .text) -> uid_cache_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x494 (section: .text) -> .LBI9845 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x514 (section: .text) -> .LBI9848 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x520 (section: .text) -> .LBB9848 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x558 (section: .text) -> .LVL1868 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x564 (section: .text) -> .LBI9853 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x570 (section: .text) -> .LBB9853 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x57c (section: .text) -> .LVL1864 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x588 (section: .text) -> .LBB9859 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x594 (section: .text) -> .LVL1853 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x5a0 (section: .text) -> file_caps_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x5d0 (section: .text) -> setup_print_fatal_signals (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x624 (section: .text) -> .LBI9871 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x818 (section: .text) -> .LVL1872 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x8f0 (section: .text) -> .LVL1872 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xbcc (section: .text) -> .LBI9882 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xc3c (section: .text) -> .LBI9884 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xc90 (section: .text) -> .LBI9887 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xcb4 (section: .text) -> .LBI9892 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xcc0 (section: .text) -> .LBB9892 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xce8 (section: .text) -> .LBI9894 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xcf4 (section: .text) -> .LBB9894 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xd18 (section: .text) -> .LBI9895 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xd24 (section: .text) -> .LBB9895 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xd68 (section: .text) -> sysctl_init_bases (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xd74 (section: .text) -> sysctl_init_bases (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xdb0 (section: .text) -> file_caps_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xdbc (section: .text) -> uid_cache_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xde0 (section: .text) -> uid_cache_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xdec (section: .text) -> .LVL1882 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xdfc (section: .text) -> .LBI9905 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xeb4 (section: .text) -> .LBI9907 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xec0 (section: .text) -> .LBB9907 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xecc (section: .text) -> .LBB9911 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xed8 (section: .text) -> .LBI9912 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xf44 (section: .text) -> .LBI9915 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xf54 (section: .text) -> .LBB9915 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xf84 (section: .text) -> .LVL1890 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xf90 (section: .text) -> file_caps_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xf9c (section: .text) -> file_caps_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xfa8 (section: .text) -> .LVL1886 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xfb4 (section: .text) -> .LBB9926 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xfc0 (section: .text) -> .LVL1875 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0xfcc (section: .text) -> .LVL1898 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1004 (section: .text) -> signals_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1010 (section: .text) -> .LBB9937 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1034 (section: .text) -> .LBI9938 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1040 (section: .text) -> .LBB9938 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1090 (section: .text) -> .LBI9939 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x109c (section: .text) -> .LBB9939 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x10fc (section: .text) -> .LBI9940 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1108 (section: .text) -> .LBB9940 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x115c (section: .text) -> .LVL1902 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1168 (section: .text) -> .LBI9942 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x11cc (section: .text) -> .LBI9944 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x11d8 (section: .text) -> .LBB9944 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1214 (section: .text) -> .LBI9945 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1220 (section: .text) -> .LBB9945 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x125c (section: .text) -> .LBI9946 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1268 (section: .text) -> .LBB9946 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x12a4 (section: .text) -> .LBI9948 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x12b4 (section: .text) -> .LBB9948 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x12f0 (section: .text) -> .LBI9949 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x12f8 (section: .text) -> .LBB9949 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1360 (section: .text) -> .LBI9950 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1394 (section: .text) -> .LBB9950 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x13d0 (section: .text) -> .LBI9951 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x13dc (section: .text) -> .LBB9951 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1b3c (section: .text) -> .LFB7051 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1c0c (section: .text) -> .LVL2631 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1c40 (section: .text) -> .LVL2634 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1c4c (section: .text) -> .LBI11389 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1c7c (section: .text) -> .LBI11390 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1cd0 (section: .text) -> .LBI11401 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1cdc (section: .text) -> .LBB11401 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1d00 (section: .text) -> .LBI11402 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1d0c (section: .text) -> .LBB11402 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1d60 (section: .text) -> .LBB11404 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1d94 (section: .text) -> .LVL2642 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1da0 (section: .text) -> .LVL2645 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1dac (section: .text) -> .LVL2641 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_probe+0x1db8 (section: .text) -> .LVL2649 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: check_resolved_cores+0x38 (section: .text) -> .LVL22 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: mpq8785_probe+0x34 (section: .text) -> rcu_spawn_gp_kthread (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: pxe1610_probe+0x138 (section: .text) -> rcu_sysrq_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_zone_device_register_with_trips+0x4c4 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_cooling_device_add+0x98 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: watchdog_cdev_register+0x144 (section: .text) -> io_uring_optable_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sama5d4_wdt_probe+0xa4 (section: .text) -> set_ftrace_notrace (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sama5d4_wdt_probe+0xb0 (section: .text) -> set_ftrace_filter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_ping_enable+0x34 (section: .text) -> .LVL4837 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0x38 (section: .text) -> trace_eval_sync (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0x8c (section: .text) -> .LVL1085 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0xb0 (section: .text) -> trace_eval_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0xe4 (section: .text) -> .LVL4842 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0xe8 (section: .text) -> .LBI8642 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0x10c (section: .text) -> .LBB8642 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: retu_wdt_probe+0x130 (section: .text) -> .LBB8644 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: wdt_timer_ping+0x18 (section: .text) -> xbc_node_get_subkey (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: wdt_timer_ping+0x80 (section: .text) -> trace_boot_set_instance_options (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wdt_timer_ping+0x94 (section: .text) -> xbc_node_get_subkey (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: wdt_change+0x30 (section: .text) -> xbc_node_get_subkey (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wdt_change+0x9c (section: .text) -> .LVL4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wdt_turnoff+0x28 (section: .text) -> trace_boot_add_probe_event.constprop.0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fop_ioctl+0x130 (section: .text) -> .LBB220 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fop_ioctl+0x164 (section: .text) -> .LBI221 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fop_ioctl+0x198 (section: .text) -> .LBB221 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_dev_register.part.0+0x420 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_create_sysfs_mci_device+0x6c (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_create_sysfs_mci_device+0x164 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_pmd_check+0x74 (section: .text) -> .LVL1255 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_pmd_check+0xac (section: .text) -> .LVL1258 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_set_policy+0x98 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_set_policy+0xa8 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: armada37xx_cpufreq_suspend+0x10 (section: .text) -> .LBB1783 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: armada37xx_cpufreq_resume+0x10 (section: .text) -> .LVL172 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_cpufreq_remove+0x8 (section: .text) -> early_init_on_alloc (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_cpufreq_remove+0xc (section: .text) -> early_init_on_alloc (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_pmap+0x3c (section: .text) -> .LBB1216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_pmap+0x40 (section: .text) -> .LBB1217 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_pmap+0x7c (section: .text) -> .LVL40 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_pmap+0x80 (section: .text) -> .LVL42 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_mode+0x3c (section: .text) -> .LBB1216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: show_brcm_avs_pstate+0x3c (section: .text) -> .LBB1216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_resume+0x8c (section: .text) -> memmap_init_range (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_prepare_init+0x100 (section: .text) -> .LBB1573 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_prepare_init+0x198 (section: .text) -> .LBI1574 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_cpufreq_probe+0x20 (section: .text) -> .LBB1213 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: brcm_avs_cpufreq_probe+0x34 (section: .text) -> early_init_on_alloc (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x218 (section: .text) -> pcpu_alloc_first_chunk (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x54 (section: .text) -> .LBI2975 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x88 (section: .text) -> .LBB2975 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0xd4 (section: .text) -> .LBI2977 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x120 (section: .text) -> .LBI2983 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_add_card+0x40 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_alloc_host+0x164 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: info3_show+0x34 (section: .text) -> __setup_str_disable_randmaps (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: info2_show+0x34 (section: .text) -> __setup_disable_randmaps (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: sdio_add_func+0x40 (section: .text) -> io_uring_optable_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x194 (section: .text) -> __TRACE_SYSTEM_MR_NEVER (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x1f8 (section: .text) -> __TRACE_SYSTEM_MR_DAMON (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x1fc (section: .text) -> __TRACE_SYSTEM_MR_DEMOTION (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x204 (section: .text) -> __TRACE_SYSTEM_MR_LONGTERM_PIN (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x210 (section: .text) -> __TRACE_SYSTEM_MR_CONTIG_RANGE (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x238 (section: .text) -> __TRACE_SYSTEM_MR_NUMA_MISPLACED (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x23c (section: .text) -> __TRACE_SYSTEM_MR_MEMPOLICY_MBIND (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x244 (section: .text) -> __TRACE_SYSTEM_MR_SYSCALL (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x250 (section: .text) -> __TRACE_SYSTEM_MR_MEMORY_HOTPLUG (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x2c0 (section: .text) -> __TRACE_SYSTEM_MR_MEMORY_FAILURE (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x2c4 (section: .text) -> __TRACE_SYSTEM_MR_COMPACTION (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x2cc (section: .text) -> __TRACE_SYSTEM_MIGRATE_SYNC (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x2d8 (section: .text) -> __TRACE_SYSTEM_MIGRATE_SYNC_LIGHT (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x36c (section: .text) -> __TRACE_SYSTEM_MIGRATE_ASYNC (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: o2_pci_set_baseclk+0x24 (section: .text) -> proc_vmalloc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_set_power+0xdc (section: .text) -> vmalloc_init_workqueue (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_probe+0x24 (section: .text) -> .LBB4696 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_probe+0x88 (section: .text) -> .LBB4702 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_probe+0x620 (section: .text) -> .LBB4704 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_writew+0x40 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_writew+0x44 (section: .text) -> .LBB4718 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_readw+0x38 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_readw+0x3c (section: .text) -> .LBB4721 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_readl+0x38 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_readl+0x3c (section: .text) -> .LBB4723 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_o2_wait_card_detect_stable+0x9c (section: .text) -> .LBB4724 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_o2_wait_card_detect_stable+0xa0 (section: .text) -> .LBB4726 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_writel+0x40 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_writel+0x44 (section: .text) -> .LBB4728 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_o2_enable_internal_clock+0xec (section: .text) -> .LBB4747 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_o2_enable_internal_clock+0xf0 (section: .text) -> .LBB4753 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_set_clock+0x28 (section: .text) -> .LBB4755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_set_clock+0x198 (section: .text) -> .LBB4758 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_pci_o2_probe_slot+0x28 (section: .text) -> .LBB4771 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_readb+0x38 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_writeb+0x40 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_o2_execute_tuning+0xa8 (section: .text) -> .LBB4707 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_s3c_set_clock+0x148 (section: .text) -> .LPFE6780 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_s3c_set_clock+0x17c (section: .text) -> setup_per_cpu_pageset (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_s3c_set_clock+0x188 (section: .text) -> .LPFE6785 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_s3c_set_clock+0x194 (section: .text) -> page_alloc_init_cpuhp (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_cmu_set_clock+0x11c (section: .text) -> init_per_zone_wmark_min (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_cmu_set_clock+0x120 (section: .text) -> page_alloc_sysctl_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_initialize_host+0xb8 (section: .text) -> page_alloc_init_cpuhp (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_probe+0x130 (section: .text) -> zone_pcp_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_exec+0xf0 (section: .text) -> .LVL3194 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_exec+0xf4 (section: .text) -> .LVL3193 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_exec+0x100 (section: .text) -> .LVL3192 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_exec+0x10c (section: .text) -> .LVL3171 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0xc4 (section: .text) -> .LVL3181 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0xc8 (section: .text) -> .LVL3179 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0x104 (section: .text) -> .LVL3178 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0x108 (section: .text) -> .LVL3173 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0x120 (section: .text) -> .LVL3178 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0x124 (section: .text) -> .LVL3174 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_request+0x24c (section: .text) -> .LVL3164 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_card_event+0x54 (section: .text) -> setup_zone_pageset (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_card_event+0x58 (section: .text) -> .LVL3136 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_card_event+0x64 (section: .text) -> .LVL3143 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_card_event+0x70 (section: .text) -> .LVL3133 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_remove+0xd0 (section: .text) -> .LVL3131 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_remove+0xfc (section: .text) -> .LVL3125 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tifm_sd_remove+0x100 (section: .text) -> .LVL3126 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
