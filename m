Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143191;
	b=0mcJ5LRqcxhsKtwNXSaz/F3W1mqGauhx7GC9MLm7gzIZSrhm0DOLof1PQZ4Sh1rGpN8s
	 IiGpQQaAsTw8+FfLZDScYE8EH0eCPqqg3DT3AtqGTB0J/1985mC/VdKc7MUfXnirweekP
	 ApAEdy/PRgm3iJEfyTkVBpEhlQZ/xwqpV13PZpTXssIoFTTzcZ4ysiz8jc0ANIUp9Ui7d
	 QetVs1hDoNlXOIblAPO4Nn+8/BUYLg5egc8VJuM+t4UbE2ljaZsAisI31+yxnzRkXQIvb
	 BX1eYYgPrDxtQ7tJjcmC10qCOJ+trwt75svpe7LxTKXSovsslq0RLbJyUWvsSCgq9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0AsTwJI9inQYGz/Zaq9x7ZpHC8GwJfzuvW6IMV/Px6I=;
	b=OKH9ciSB5YPh/FNZ34Bw2J02GDtEi4OIfL9ofCVAgw1XdB1fMqUjTnAMlIigInkqNTli
	 EOnpbp9o3jEMUGHnOuSheSS2eqFnqKFOp4SRspxNmALZsP5f0j+KjSwcB869YBE2BQjf1
	 75u8nlfv3FmVfB5C2HXHm0ScLczpFDdMnqn0nY42vJWkV1CdwUzORoOXiK8IAL7H93Aqy
	 rVzuvdDbNvvGhM/nu7AHZEThUaS8y3RcVwk5sJSe5T5iHZQiAiX8VugJ7t+SeCz8NZe0t
	 herM7s9lb41F4l8wcrPS2qTUufVue0Bk6Aq4p4aaoGi4kB7jiD0hhj4lxGaaO1bFXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dBZaGROb;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85A6606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 20:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dBZaGROb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798143191; x=1829679191;
  h=date:from:to:cc:subject:message-id;
  bh=0AsTwJI9inQYGz/Zaq9x7ZpHC8GwJfzuvW6IMV/Px6I=;
  b=dBZaGRObN0oCer8AyJmWMLgaMnYjv7O3bhDHHRyj3M09KqnRHAgJuLpX
   EjOnBD/gcqub202ESFs6InbrPEw/J6oYNZVlBqWe+hHfJu+ZL9BpJMTIF
   ri4gNC5gYezlTBNvSi8Zc1VENdyrbPpwOzJZm/WN/bMdV8gi5JVoKIEvL
   J01uXfY5ak27CNccBtlX55l3moDJhLxaVFG1iX3KI5cw1InL5Mlrrf7+c
   XEytH5njE+JKPIMQLovZ/N7sb5/RCY7h4OFq7fQj899Huyuw0AvX81HHY
   8t+1xnuoTk4bQ0fBUIuWGAKtLfjqiv1vKmu3aYev8zfoyuPxrt2+utt1O
   w==;
X-CSE-ConnectionGUID: J4j6Lj27SU+PfFQJ+iPfmA==
X-CSE-MsgGUID: peG20nQiScCA13yFgUn0tA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7163072"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7163072"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:13:10 -0800
X-CSE-ConnectionGUID: cr1g7o1uQM+gOM+0Wado2w==
X-CSE-MsgGUID: 0XMlWp5SQRGqQqmEXfRTPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="20136959"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 24 Dec 2026 12:13:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgpBS-000000001xb-2y8p;
	Thu, 24 Dec 2026 20:13:06 +0000
Date: Thu, 24 Dec 2026 21:12:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [axboe:wait-lock 7/13] WARNING: modpost: vmlinux: section
 mismatch in reference: nct7802_get_channel_config+0x1d0 (section: .text) ->
 arch_reserve_mem_area (section: .init.text)
Message-ID: <20261224210929.7rQxLZKy-lkp@intel.com>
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
TO: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git wait-lock
head:   e5aff28c5ce060d2fcf33cc27cbc33f5a0e52632
commit: cb8af1ca825fa256445fd576014cf342fceb83c1 [7/13] ptrace: take ->wait_lock to attach and detach
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224210929.7rQxLZKy-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224210929.7rQxLZKy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224210929.7rQxLZKy-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: i2c_nuvoton_probe+0xa0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_nuvoton_probe+0x1c0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_debug_show_mlocks+0x3c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_debug_show_mlocks+0x3c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_debug_show_mlocks+0x3c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: host1x_debug_show_mlocks+0x3c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ipu_cpmem_set_image+0x4b4 (section: .text) -> deadline_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_reprobe+0x20 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: unbind_store+0x8c (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: regcache_sync_block+0x184 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pci_endpoint_test_bar_memcmp+0xb4 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_irq+0x74 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_8607_init+0x30 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_8607_init+0x70 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: device_8607_init+0xb8 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_dev_info_list_find+0x13c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_dev_info_list_find+0x18c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scsi_dev_info_list_find+0x1a0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spi_dv_device_echo_buffer+0x1f4 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spi_dv_device_compare_inquiry+0x110 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: phy_is_wideport_member+0x2c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: phy_is_wideport_member+0x50 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_ex_join_wide_port+0x5c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sas_ex_phy_discover_helper+0x54 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_tls_psk_match+0x11c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: string_matches+0x68 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uuid_equal+0xc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_ns_ids_equal+0x60 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_ns_ids_equal+0x78 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_subsys_check_duplicate_ids+0xe4 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_subsys_check_duplicate_ids+0xfc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uuid_is_null+0x14 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dhchap_secret_store+0x9c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dhchap_ctrl_secret_store+0x9c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uuid_equal+0xc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvme_fc_alloc_ctrl+0x134 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spc_emulate_modeselect+0x124 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: target_xcopy_parse_tiddesc_e4+0x178 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: target_xcopy_parse_tiddesc_e4+0x220 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: target_xcopy_locate_se_dev_e4_iter+0xbc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mptscsih_search_running_cmds.isra.0+0x124 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uuid_equal+0xc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: verify_cis_cache+0x218 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: descriptors_changed+0x40 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: descriptors_changed+0x180 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: descriptors_changed+0x270 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: descriptors_changed+0x2f0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: option_inquiry+0x144 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: option_inquiry+0x160 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cypress_atacb_passthrough+0x2ac (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iowarrior_callback+0xc8 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usbhs_probe+0x390 (section: .text) -> iolatency_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: __ffs_event_add+0x164 (section: .text) -> ioc_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ccg_fw_update_needed+0xd0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ccg_fw_update_needed+0x130 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_rtc_read_alarm+0x150 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_vrtc_work+0xec (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9052_rtc_read_time+0xd8 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9052_rtc_read_alarm+0x128 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm8350_rtc_readtime+0x94 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_gpio_lookup_scl+0x1a4 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: w1_f14_readblock+0xc0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: w1_f2d_readblock+0xcc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: w1_f23_write+0x110 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_charger_current+0x38 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_init_battery+0x114 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_init_battery+0x18c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_init_battery+0x1f0 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_init_battery+0x200 (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pm860x_batt_handler+0x2c (section: .text) -> ioc_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bq27xxx_battery_update_unlocked+0xb0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bq25630_irq_thread+0x88 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bq256xx_irq_handler_thread+0xbc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aem_read_sensor+0xe8 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aem_register_bmc+0xdc (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aem_register_bmc+0x1f0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_alarms+0x10 (section: .text) -> .LVL159 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_alarms+0x28 (section: .text) -> .LVL144 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_alarms+0x2c (section: .text) -> .LVL141 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_alarms+0x60 (section: .text) -> .LVL137 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0x1c (section: .text) -> .LVL152 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0x7c (section: .text) -> .LVL144 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0x80 (section: .text) -> .LVL139 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0x9c (section: .text) -> .LVL138 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0xc4 (section: .text) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_read+0xc8 (section: .text) -> .LVL103 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x14 (section: .text) -> .LVL99 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x18 (section: .text) -> .LVL93 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x1c (section: .text) -> .LVL99 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x20 (section: .text) -> .LVL95 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x60 (section: .text) -> arch_reserve_pio_range (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0x64 (section: .text) -> .LVL104 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0xbc (section: .text) -> .LVL99 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0xc0 (section: .text) -> .LVL105 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0xe4 (section: .text) -> arch_reserve_pio_range (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_probe+0xe8 (section: .text) -> .LVL111 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_detect+0xd0 (section: .text) -> bootcmdline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_detect+0xd4 (section: .text) -> .LVL61 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_write+0x28 (section: .text) -> .LVL144 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max1619_write+0x2c (section: .text) -> .LVL72 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x1d0 (section: .text) -> arch_reserve_mem_area (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x204 (section: .text) -> arch_reserve_mem_area (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x210 (section: .text) -> arch_reserve_mem_area (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x244 (section: .text) -> efi_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0x3c (section: .text) -> acpi_boot_table_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0x80 (section: .text) -> .L67 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0xa4 (section: .text) -> .LFB7280 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0xa8 (section: .text) -> .LBI102 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0xbc (section: .text) -> .LBB102 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0x13c (section: .text) -> .LBI104 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0x15c (section: .text) -> .LFB7280 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_probe+0x160 (section: .text) -> .LVL55 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: step_time_store.isra.0+0x28 (section: .text) -> .LVL56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: step_time_store.isra.0+0xb0 (section: .text) -> .LVL57 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: step_time_show.isra.0+0x18 (section: .text) -> .LVL54 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: step_time_show.isra.0+0x58 (section: .text) -> arch_reserve_mem_area (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read_labels+0x24 (section: .text) -> .LVL52 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read_labels+0x34 (section: .text) -> .LBB165 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read+0x2c (section: .text) -> .LBB166 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x1c (section: .text) -> .LVL56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x20 (section: .text) -> .LBI169 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x7c (section: .text) -> .LVL56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x80 (section: .text) -> .LBB169 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xb0 (section: .text) -> .LBB165 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xbc (section: .text) -> .LBB171 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xd4 (section: .text) -> .LVL56 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xd8 (section: .text) -> .LBI172 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xec (section: .text) -> .LBB172 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_probe+0x68 (section: .text) -> exec_state_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_probe+0x254 (section: .text) -> kernel_panic_sysctls_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_probe+0x274 (section: .text) -> setup_panic_sys_info (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_probe+0x278 (section: .text) -> kernel_panic_sysfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_update_client+0x78 (section: .text) -> oops_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: shtc1_update_client+0xd4 (section: .text) -> panic_on_taint_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: humidity1_input_show+0x3c (section: .text) -> alloc_taint_buf (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0x54 (section: .text) -> irqfixup_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0xdc (section: .text) -> irqfixup_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0xe0 (section: .text) -> irqpoll_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0xf8 (section: .text) -> L0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0x160 (section: .text) -> irqpoll_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: thermal_thresholds_add+0x1d4 (section: .text) -> L0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_irq+0x24 (section: .text) -> .Lpcadd_hi855 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_irq+0x28 (section: .text) -> .Lpcadd_hi856 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_irq+0x5c (section: .text) -> .Lpcadd_hi857 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_irq+0x60 (section: .text) -> .Lpcadd_hi858 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_read_temp+0x10 (section: .text) -> .Lpcadd_hi859 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x1c (section: .text) -> .Lpcadd_hi860 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x20 (section: .text) -> .Lpcadd_hi861 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x8c (section: .text) -> .Lpcadd_hi862 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0xd8 (section: .text) -> .Lpcadd_hi863 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0xdc (section: .text) -> .Lpcadd_hi864 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0xfc (section: .text) -> .Lpcadd_hi865 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x100 (section: .text) -> .Lpcadd_hi866 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x128 (section: .text) -> .Lpcadd_hi860 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x12c (section: .text) -> .Lpcadd_hi867 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x160 (section: .text) -> .Lpcadd_hi868 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max77620_thermal_probe+0x194 (section: .text) -> .Lpcadd_hi869 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x40 (section: .text) -> .LVL2041 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x68 (section: .text) -> .LVL2038 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x6c (section: .text) -> .LVL2040 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x88 (section: .text) -> .LVL2033 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x8c (section: .text) -> .LVL2034 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x98 (section: .text) -> .LVL2053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xc8 (section: .text) -> .LVL2060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xcc (section: .text) -> .LVL2058 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xd0 (section: .text) -> .LVL2055 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xd4 (section: .text) -> .LVL2057 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xf8 (section: .text) -> .LVL2048 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0xfc (section: .text) -> .LVL2051 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x114 (section: .text) -> .LVL2074 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x118 (section: .text) -> .LVL2079 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x160 (section: .text) -> .LVL2084 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x164 (section: .text) -> .LVL2088 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x21c (section: .text) -> .LVL2090 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x220 (section: .text) -> .LVL2096 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x228 (section: .text) -> .LVL2060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x22c (section: .text) -> .LVL2103 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x234 (section: .text) -> .LVL2060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x238 (section: .text) -> .LVL2101 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adc_tm5_probe+0x11c (section: .text) -> check_cpu_stall_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adc_tm5_probe+0x234 (section: .text) -> rcu_boot_init_percpu_data.constprop.0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adc_tm5_gen3_set_trip_temp+0x7c (section: .text) -> rcu_init_one (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x178 (section: .text) -> .LBB9612 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x18c (section: .text) -> .LBB9613 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x190 (section: .text) -> .LBB9635 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x1e8 (section: .text) -> .LBB9638 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x1ec (section: .text) -> .LBB9641 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x214 (section: .text) -> .LBB9646 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x224 (section: .text) -> .LBB9648 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x228 (section: .text) -> .LBB9657 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __uniphier_watchdog_start+0x14 (section: .text) -> .LVL3032 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __uniphier_watchdog_start+0x134 (section: .text) -> .LVL3033 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_watchdog_ping+0x30 (section: .text) -> .LBB11624 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_wdt_probe+0x2c (section: .text) -> .LVL3054 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_wdt_probe+0x88 (section: .text) -> .LBB11625 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_wdt_probe+0xa4 (section: .text) -> .LVL3055 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_wdt_probe+0xac (section: .text) -> .LVL3058 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: uniphier_wdt_probe+0xb0 (section: .text) -> .LBB11626 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_timeout_to_sel+0x8 (section: .text) -> .LVL4937 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_timeout_to_sel+0xc (section: .text) -> .LBI12279 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_restart+0x98 (section: .text) -> .LVL4941 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_stop+0x40 (section: .text) -> .LBI12286 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_stop+0x44 (section: .text) -> .LBB12286 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_set_timeout+0x78 (section: .text) -> .LVL4937 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da9062_wdt_start+0x40 (section: .text) -> .LBI12288 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
