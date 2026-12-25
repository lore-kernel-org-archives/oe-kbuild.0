Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190201;
	b=vuCX2w213gD8nsAIxQKIYoDzFq0YQb2QgxseVRqeey4MsZ3yYq2F2rhw88mtDYBYF8fU
	 +x0oNnPfPyGYyeL2RRujrMSkhsOwzkGB8kPGfaqe/eJt/GSxPEQW/70B/IDDZ3o+NVtyZ
	 iM9h8hzczh5WkE064f0SfgtEUmdLcgvMDZ3f9A3uU1KXaEcT2YmqSNrmga8xoZGxWX1F8
	 j37iSJFsxAC4O15dAUOhGRuhsouZ1pXQQhTvloJIbOH2TMZgDDg0plHTY23+WEbiw/vC+
	 QtW0xhiU/DmMTmfRuMx8oWdTmLOHCXAO71YNLECr0nkor2HmFkbm+2Q/NoWNEwQOwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DEvGPb/NWod1OPRjpU0nf06aLa91qSN10jMlegmmtMI=;
	b=cBXDJpUvP9pbH6ipwGnoXdKMe7BKxI1MJpuBsaE6AEZ3DwUl3i8Xp9s78+gpeJSFYFVC
	 kxe+6XWQSjbG4JzREeo3TqcgGzxmDAYlgCpgAwmTAqEtaZXflxlcBaWLEYjqGQGHkcFpY
	 N89R0EQmeoED+gEVF8cWIgFk9DGmPB3U090HSklc0qAvIW7tHqqg0b2f73OcyhrBf3tmD
	 w4pFBDtIVHAL4G0Ec/grFWx47lOdmzMyICqO5O2VVQ9TnyIjG4MfXzWqTC2UT6ujKp9TD
	 cnPc39LTwyuI6llO04vNUjK/ueTiUxMPQv0HiSzDVBKmMWdz8GLqmq/yT6/L7zjwplg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jb4dHnDl;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66217606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 09:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66217606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jb4dHnDl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798190201; x=1829726201;
  h=date:from:to:cc:subject:message-id;
  bh=DEvGPb/NWod1OPRjpU0nf06aLa91qSN10jMlegmmtMI=;
  b=Jb4dHnDljDE87iEUQdqzjtSCOYf7i6B9dUxkcI2wzzJT1gCmr0atNM48
   8d+u5LU1+guJPc6gMZCBrGJMEs/L5Vq96I+eO13iNYphd4hKOjlBEz2hp
   QoRae13W92P3gilE5zyXRTgeYcaXxflwvheTC+UIXUFxQv2XncuwWzEXC
   3GTI0msDKh3hCg0Lm/xzHXzGYznkPHpk7JnxuXhPGRMOkLlIVRT7UFCo7
   rKD9QHmcAZm3Ppzv9ZY3i/hJEFqNeyzdaV+Xh1VJPbzxedZ9boWH1ohWF
   w8Q2+Hmi7hsvNhPUgYF9brqcgBGEmy+GyJ4tcR3EIoSFVGt+tsRuJ8ihO
   A==;
X-CSE-ConnectionGUID: q2600s5mSBGd3X9l5pZuNQ==
X-CSE-MsgGUID: 34UEe2EeSXWCsHZImuxsNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7292809"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7292809"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:16:40 -0800
X-CSE-ConnectionGUID: hpzyWyEXQj68LqVm3sM7Nw==
X-CSE-MsgGUID: l65pdasHRTml8Ws2DxMQdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20005150"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 25 Dec 2026 01:16:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh1Pg-000000002I7-26je;
	Fri, 25 Dec 2026 09:16:36 +0000
Date: Fri, 25 Dec 2026 10:16:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [axboe:wait-lock 11/13] WARNING: modpost: vmlinux: section
 mismatch in reference: calibrate_8916+0x80 (section: .text) ->
 kfree_scale_init (section: .init.text)
Message-ID: <20261225101429.WZROYiYO-lkp@intel.com>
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
commit: 841187d8731e8cc33673cd8624beec7f7456a108 [11/13] pidfs: allow pidfs_exit() with interrupts off
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: loongarch-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261225/20261225101429.WZROYiYO-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225101429.WZROYiYO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225101429.WZROYiYO-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: ltc4260_value_show+0xc4 (section: .text) -> lpj_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ltc4260_bool_show+0x84 (section: .text) -> lpj_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_input_show+0x48 (section: .text) -> .Lpcadd_hi0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_limit_store+0x3c (section: .text) -> .Lpcadd_hi1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_limit_store+0x148 (section: .text) -> .Lpcadd_hi2 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x78 (section: .text) -> .Lpcadd_hi3 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0xcc (section: .text) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0xe8 (section: .text) -> .Lpcadd_hi5 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x124 (section: .text) -> .LANCHOR1 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x18c (section: .text) -> .Lpcadd_hi4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x190 (section: .text) -> find_tokens (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x1a0 (section: .text) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x1a4 (section: .text) -> .Lpcadd_hi10 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x1ac (section: .text) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x1b0 (section: .text) -> .Lpcadd_hi11 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x21c (section: .text) -> .Lpcadd_hi4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x220 (section: .text) -> .Lpcadd_hi12 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x2bc (section: .text) -> .Lpcadd_hi13 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max16065_probe+0x330 (section: .text) -> .Lpcadd_hi14 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_write+0x20 (section: .text) -> .Lpcadd_hi20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_write+0x28 (section: .text) -> .Lpcadd_hi21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_write+0x2c (section: .text) -> .Lpcadd_hi22 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_write+0x3c (section: .text) -> .Lpcadd_hi23 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_probe+0x20 (section: .text) -> .Lpcadd_hi24 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_probe+0x5c (section: .text) -> .Lpcadd_hi25 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_probe+0x60 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_probe_init+0x18 (section: .text) -> .Lpcadd_hi27 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct6775_i2c_probe_init+0x50 (section: .text) -> arch_kdebugfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_detect+0xd8 (section: .text) -> .LBI69 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_temp_is_visible+0x30 (section: .text) -> .LBI70 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_mode_show+0x58 (section: .text) -> .LBI77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_mode_show+0x94 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_enable_show+0x7c (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_enable_show+0x80 (section: .text) -> .LBI78 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_enable_show+0x94 (section: .text) -> .LBB78 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: beep_show+0x54 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: alarm_show+0x1c (section: .text) -> acpi_parse_p2_processor (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: alarm_show+0x68 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: temp_type_show+0x54 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pwm_store+0x6c (section: .text) -> acpi_parse_p1_processor (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fan_min_store+0x38 (section: .text) -> parse_acpi_topology (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: in_alarm_show+0x114 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x38 (section: .text) -> __acpi_unmap_table (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0xa0 (section: .text) -> acpi_boot_table_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0xb8 (section: .text) -> __acpi_map_table (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x16c (section: .text) -> __acpi_unmap_table (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x180 (section: .text) -> parse_acpi_topology (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x204 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x210 (section: .text) -> .LVL22 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x214 (section: .text) -> .LVL23 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x224 (section: .text) -> .LVL28 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nct7802_get_channel_config+0x228 (section: .text) -> .LVL35 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: step_time_show.isra.0+0x54 (section: .text) -> .LBB77 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pc87427_probe+0xb8 (section: .text) -> arch_populate_kprobe_blacklist (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read_labels+0x24 (section: .text) -> .LBI104 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read_labels+0x34 (section: .text) -> .LBB104 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_read+0x160 (section: .text) -> .LBB106 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x1c (section: .text) -> .LBI107 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x20 (section: .text) -> .LBB107 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x7c (section: .text) -> .LBI107 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0x90 (section: .text) -> .LBB109 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xb0 (section: .text) -> .LBB104 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xb4 (section: .text) -> .LBI112 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xd4 (section: .text) -> .LBI107 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mpfs_tvs_probe+0xec (section: .text) -> .LBB114 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sht21_temperature_show+0x40 (section: .text) -> fork_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_set_trips+0x210 (section: .text) -> .LFB6641 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe_common+0x10c (section: .text) -> .LVL925 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe_common+0x26c (section: .text) -> .LBB5868 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe_common+0x2b8 (section: .text) -> .LBB5875 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe_common+0x2e8 (section: .text) -> .LBI5869 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe+0x44 (section: .text) -> .LBI5871 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe+0x48 (section: .text) -> .LBB5871 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_probe+0x54 (section: .text) -> .LBI5876 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x94 (section: .text) -> .LBI5879 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x9c (section: .text) -> .LBB5879 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0xe0 (section: .text) -> .LVL940 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x110 (section: .text) -> .LBI5884 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x114 (section: .text) -> .LBB5884 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x11c (section: .text) -> .LVL936 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x128 (section: .text) -> .LBB5889 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x140 (section: .text) -> .LVL931 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x144 (section: .text) -> .LVL965 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x170 (section: .text) -> .LBI5855 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x174 (section: .text) -> .LBB5855 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x320 (section: .text) -> .LBI5857 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration+0x338 (section: .text) -> .LVL929 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration_legacy+0x9c (section: .text) -> .LBI5884 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_read_calibration_legacy+0x254 (section: .text) -> .LBI5857 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: compute_intercept_slope+0x4c (section: .text) -> .LBB5903 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: compute_intercept_slope+0xb8 (section: .text) -> .LBB5910 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: compute_intercept_slope+0xc0 (section: .text) -> .LBI5904 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_calibrate_nvmem+0x5c (section: .text) -> .LBI5906 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_temp_tsens_valid+0x3c (section: .text) -> .LBB5906 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_temp_tsens_valid+0x104 (section: .text) -> .LBI5911 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_critical_irq_thread+0x158 (section: .text) -> .LBI5914 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_critical_irq_thread+0x15c (section: .text) -> .LBB5914 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x220 (section: .text) -> .LVL957 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x22c (section: .text) -> .LVL914 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tsens_v2_calibration+0x238 (section: .text) -> .LVL941 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0x80 (section: .text) -> kfree_scale_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0x84 (section: .text) -> .LVL154 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0xa0 (section: .text) -> .LVL111 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0xbc (section: .text) -> .LVL107 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0xe8 (section: .text) -> .LVL113 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8916+0xec (section: .text) -> .LVL116 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x2c (section: .text) -> .LVL119 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x40 (section: .text) -> .LVL148 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x44 (section: .text) -> .LVL134 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x58 (section: .text) -> .LVL141 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x5c (section: .text) -> .LVL139 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x6c (section: .text) -> .LVL136 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x88 (section: .text) -> .LVL138 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0xa0 (section: .text) -> .LVL132 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x11c (section: .text) -> .LVL156 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x120 (section: .text) -> .LVL165 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x13c (section: .text) -> .LVL172 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x174 (section: .text) -> .LVL113 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x178 (section: .text) -> .LVL170 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x190 (section: .text) -> .LVL113 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: calibrate_8974+0x194 (section: .text) -> .LVL167 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_thermal_probe+0x328 (section: .text) -> .LBB9641 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_start+0x14 (section: .text) -> .LVL82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_start+0x18 (section: .text) -> .LVL83 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_ping+0x14 (section: .text) -> .LVL82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_ping+0x18 (section: .text) -> .LVL86 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_stop+0x14 (section: .text) -> .LVL82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_stop+0x18 (section: .text) -> .LVL89 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_set_timeout+0x14 (section: .text) -> .LVL82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_watchdog_set_timeout+0x18 (section: .text) -> .LVL90 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_raw_event_watchdog_template+0x20 (section: .text) -> .LVL91 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: trace_event_raw_event_watchdog_template+0x68 (section: .text) -> rmem_cma_validate (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: trace_event_raw_event_watchdog_set_timeout+0xc8 (section: .text) -> .LBB57 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: watchdog_unregister_device+0x18 (section: .text) -> .LVL36 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: watchdog_unregister_device+0x28 (section: .text) -> __rmem_cma_verify_node (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: watchdog_unregister_device+0x98 (section: .text) -> .LVL29 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: watchdog_unregister_device+0xa4 (section: .text) -> .LVL32 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: watchdog_check_min_max_timeout+0x28 (section: .text) -> .LVL33 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: watchdog_check_min_max_timeout+0x2c (section: .text) -> rmem_cma_validate (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: pnx4008_wdt_start+0x28 (section: .text) -> ntp_tick_adj_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x1cc (section: .text) -> .LVL2396 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x1d0 (section: .text) -> .LVL2397 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x1e8 (section: .text) -> .LVL2399 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x1ec (section: .text) -> .LVL2400 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x204 (section: .text) -> .LVL2408 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x208 (section: .text) -> .LVL2424 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x220 (section: .text) -> .LVL2425 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x224 (section: .text) -> .LVL2410 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x23c (section: .text) -> .LVL2414 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x240 (section: .text) -> .LVL2418 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_rb_report+0x258 (section: .text) -> early_enable_events (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_l3_add+0xec (section: .text) -> .LBB3150 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_l3_add+0x11c (section: .text) -> .LBB3152 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_l3_add+0x120 (section: .text) -> .LBB3161 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_l3_add+0x148 (section: .text) -> .LBB3163 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_l3_check+0xb4 (section: .text) -> setup_trace_event (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x3d8 (section: .text) -> .LBB5746 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x3f8 (section: .text) -> .LBB5748 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x3fc (section: .text) -> .LBB5750 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x41c (section: .text) -> .LBB5759 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x420 (section: .text) -> .LBB5761 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xgene_edac_probe+0x440 (section: .text) -> .LBB5773 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inject_ue_write+0x5c (section: .text) -> .LBI1203 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inject_ue_write+0x8c (section: .text) -> .LBB1203 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inject_ue_write+0xc8 (section: .text) -> .LBI1206 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: intr_handler+0x4c (section: .text) -> init_syscall_trace (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: intr_handler+0x104 (section: .text) -> .LBI1213 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x78 (section: .text) -> .LBI1216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0xa4 (section: .text) -> .LBB1216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x110 (section: .text) -> .LVL430 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x158 (section: .text) -> .LVL137 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x15c (section: .text) -> .LBI1221 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x170 (section: .text) -> .LBB1221 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x174 (section: .text) -> .LBB1228 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x1a0 (section: .text) -> .LBI1229 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x1a4 (section: .text) -> .LBB1229 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x1e0 (section: .text) -> init_syscall_trace (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x1e4 (section: .text) -> .LVL422 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x1f4 (section: .text) -> init_syscall_trace (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: edac_probe+0x200 (section: .text) -> .LVL432 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x48 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x4c (section: .text) -> .LVL264 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x58 (section: .text) -> .LVL266 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x5c (section: .text) -> .LVL268 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0xe0 (section: .text) -> .LVL271 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0xe4 (section: .text) -> .LVL272 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1c8 (section: .text) -> .LVL274 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1cc (section: .text) -> .LVL275 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1d0 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1d4 (section: .text) -> .LVL262 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1dc (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_table_index_unsorted+0x1e0 (section: .text) -> .LVL277 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: show_available_freqs+0x7c (section: .text) -> trace_boot_init_one_instance (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0x84 (section: .text) -> .LBI290 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0x88 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0x94 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0xdc (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0xe8 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0x11c (section: .text) -> ok_to_run_trace_benchmark (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_freq_table_sorted+0x128 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x20 (section: .text) -> .LVL271 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x5c (section: .text) -> .LVL215 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x60 (section: .text) -> .LVL216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x64 (section: .text) -> .LVL219 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x68 (section: .text) -> rv_init_interface (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x6c (section: .text) -> .LVL220 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x74 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_get_index+0x78 (section: .text) -> .LVL222 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x34 (section: .text) -> .LVL225 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x38 (section: .text) -> .LVL226 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x3c (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x40 (section: .text) -> .LVL227 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x48 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0x4c (section: .text) -> .LVL228 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xe4 (section: .text) -> .LVL231 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xe8 (section: .text) -> .LVL233 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xec (section: .text) -> .LVL263 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xf0 (section: .text) -> trace_boot_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xf8 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_verify+0xfc (section: .text) -> .LVL237 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_cpuinfo+0x50 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_cpuinfo+0x54 (section: .text) -> .LBI293 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cpufreq_frequency_table_cpuinfo+0xe4 (section: .text) -> .LVL263 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_voltage_tracking+0x74 (section: .text) -> .L138 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_voltage_tracking+0xcc (section: .text) -> .LBB1951 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_voltage_tracking+0x224 (section: .text) -> .LVL327 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x40 (section: .text) -> .LBB1955 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0xc8 (section: .text) -> .LBI1956 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0xe4 (section: .text) -> .LBB1956 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x15c (section: .text) -> .LBI1958 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x1b0 (section: .text) -> .LBB1958 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x1b4 (section: .text) -> .LVL328 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x214 (section: .text) -> .LBI1960 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x218 (section: .text) -> .LBB1960 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x2ac (section: .text) -> .LBI1962 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_set_target+0x2f0 (section: .text) -> .LBB1962 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_init+0x48 (section: .text) -> .LBB1964 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_init+0x9c (section: .text) -> .LVL329 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_init+0xa0 (section: .text) -> .LBI1965 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x54 (section: .text) -> .LBB1979 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x88 (section: .text) -> .LBB1982 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x11c (section: .text) -> .LVL344 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x120 (section: .text) -> .LBI1983 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_probe+0x138 (section: .text) -> .LBB1983 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_opp_notifier+0x11c (section: .text) -> .LBI1985 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_cpufreq_opp_notifier+0x120 (section: .text) -> .LBB1985 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: mmc_wait_for_cmd+0x94 (section: .text) -> pagecache_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_init_card+0xf0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_send_tuning_timeout+0x1e0 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_sd_init_card+0xb4 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mmc_sdio_init_card+0x218 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sd_uhs2_legacy_init+0xf4 (section: .text) -> ioprio_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sdhci_remove_host+0x78 (section: .text) -> extfrag_debug_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sdhci_card_event+0xb0 (section: .text) -> extfrag_debug_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x40c (section: .text) -> bdi_class_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x4b8 (section: .text) -> .Lpcadd_hi29 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x548 (section: .text) -> .Lpcadd_hi30 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x54c (section: .text) -> .Lpcadd_hi31 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x5c8 (section: .text) -> .Lpcadd_hi32 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x6a0 (section: .text) -> .Lpcadd_hi33 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x6a4 (section: .text) -> .Lpcadd_hi34 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x7c4 (section: .text) -> cgwb_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x7c8 (section: .text) -> .Lpcadd_hi36 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x7dc (section: .text) -> .Lpcadd_hi37 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x8c0 (section: .text) -> .Lpcadd_hi38 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x954 (section: .text) -> .Lpcadd_hi39 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0x958 (section: .text) -> set_mminit_loglevel (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0xa48 (section: .text) -> .LPFE6429 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0xcb0 (section: .text) -> default_bdi_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sdhci_setup_host+0xcb8 (section: .text) -> .LPFE6453 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: acpi_scmi_namespace_fwnode_parse+0x11c (section: .text) -> ioprio_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_rtc_alarm_set+0x2c (section: .text) -> pte_basic_tests (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_rtc_alarm_set+0xd4 (section: .text) -> pte_swap_exclusive_tests (section: .init.text)
<< WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_set_notify_enabled+0x54 (section: .text) -> phys_align_check.constprop.0 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_button_get+0xc0 (section: .text) -> phys_align_check.constprop.0 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0x80 (section: .text) -> swap_migration_tests.isra.0 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0x84 (section: .text) -> pte_advanced_tests (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0x88 (section: .text) -> destroy_args (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0x94 (section: .text) -> init_args (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0xd4 (section: .text) -> debug_vm_pgtable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_fill_custom_report+0xe0 (section: .text) -> need_page_owner (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_bbm_set_notify_enabled+0x110 (section: .text) -> early_page_owner_param (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_devm_notifier_match+0x34 (section: .text) -> .LVL55 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_devm_notifier_unregister+0x14 (section: .text) -> .LVL42 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_devm_notifier_unregister+0x1c (section: .text) -> .LVL57 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_devm_notifier_unregister+0x44 (section: .text) -> .LVL52 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: refcount_inc+0x44 (section: .text) -> .LVL46 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: refcount_inc+0x6c (section: .text) -> .LVL44 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x258 (section: .text) -> .LBB357 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x264 (section: .text) -> .LBB361 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x270 (section: .text) -> .LBB367 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x2a8 (section: .text) -> .LBB369 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x2ac (section: .text) -> .LBB377 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x2b8 (section: .text) -> .LBB384 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x2c4 (section: .text) -> .LBB386 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __scmi_event_handler_get_ops+0x2e0 (section: .text) -> .LBB389 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get_full+0xf0 (section: .text) -> alloc_tag_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iter_clk_describe_update_state+0x7c (section: .text) -> .LBI800 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iter_clk_possible_parents_update_state+0x54 (section: .text) -> .LVL198 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_determine_rate+0x4c (section: .text) -> .LBI810 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_rate_set+0x190 (section: .text) -> .LVL208 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_rate_set+0x194 (section: .text) -> .LBI817 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_rate_set+0x19c (section: .text) -> init_page_alloc_tagging (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x28 (section: .text) -> .LVL199 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x50 (section: .text) -> .LVL200 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x5c (section: .text) -> .LVL201 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x68 (section: .text) -> .LVL202 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0xb4 (section: .text) -> .LVL203 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x190 (section: .text) -> .LVL205 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x194 (section: .text) -> .LVL209 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x19c (section: .text) -> .LVL210 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_describe_rates_get.isra.0+0x25c (section: .text) -> init_page_alloc_tagging (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_attributes_get+0x40 (section: .text) -> .LBI987 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_protocol_init+0x6c (section: .text) -> .LBB991 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_clock_protocol_init+0x1c4 (section: .text) -> .LBB992 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_coeff_write_ctrl+0x104 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_load_coeff+0x88 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs_dsp_load+0x7c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __efi_mem_desc_lookup+0xfc (section: .text) -> init_fs_exec_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_misc_ctrl_probe+0x104 (section: .text) -> init_fs_dcache_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_misc_ctrl_probe+0x118 (section: .text) -> .LVL100 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: scmi_imx_misc_ctrl_probe+0x128 (section: .text) -> set_dhash_entries (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_lmh_profile_change+0x5c (section: .text) -> mg_debugfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_gpu_init_regs+0x14 (section: .text) -> .Lpcadd_hi41 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_gpu_init_regs+0x7c (section: .text) -> init_fs_inode_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_qtee_invoke_smc+0x80 (section: .text) -> .Lpcadd_hi46 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_qtee_invoke_smc+0xe0 (section: .text) -> .Lpcadd_hi47 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_qtee_callback_response+0x24 (section: .text) -> ihash_entries (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_qtee_callback_response+0x74 (section: .text) -> set_ihash_entries (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_qtee_callback_response+0xc8 (section: .text) -> inode_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_mem_protect_video_var+0x28 (section: .text) -> .Lpcadd_hi198 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_set_remote_state+0x28 (section: .text) -> .Lpcadd_hi199 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_set_remote_state+0x8c (section: .text) -> .Lpcadd_hi200 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_supported+0x20 (section: .text) -> .Lpcadd_hi201 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_supported+0xb0 (section: .text) -> inode_init_early (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_set_gpu_smmu_aperture+0x14 (section: .text) -> .Lpcadd_hi203 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_set_gpu_smmu_aperture+0x90 (section: .text) -> .Lpcadd_hi204 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_lmh_dcvsh+0x1c (section: .text) -> .Lpcadd_hi205 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_lmh_dcvsh+0xa8 (section: .text) -> .Lpcadd_hi206 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_lmh_dcvsh+0x134 (section: .text) -> init_fs_inode_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __qcom_scm_pas_get_rsc_table+0x20 (section: .text) -> init_fs_inode_sysctls (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_derive_sw_secret+0x148 (section: .text) -> .LPFE7226 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_pas_get_rsc_table+0x264 (section: .text) -> inode_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: qcom_scm_hdcp_available+0x24 (section: .text) -> inode_init_early (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: gb_hd_create+0x1c8 (section: .text) -> anon_inode_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pci_dio_reset.isra.0+0x50 (section: .text) -> mbcache_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: pci_dio_auto_attach+0x244 (section: .text) -> mbcache_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pci_dio_auto_attach+0x254 (section: .text) -> mbcache_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: set_atn+0x84 (section: .text) -> proc_boot_config_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bb_read+0xd0 (section: .text) -> .LBB206 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bb_read+0x17c (section: .text) -> .LBI200 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bb_read+0x2dc (section: .text) -> .LBI202 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bb_read+0x2e0 (section: .text) -> .LBB202 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bb_read+0x2e8 (section: .text) -> .LBI207 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast2700_mbox_send_data+0x58 (section: .text) -> .LVL97 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast2700_mbox_send_data+0x5c (section: .text) -> ext4_init_es (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast2700_mbox_send_data+0xa4 (section: .text) -> .LVL97 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast2700_mbox_send_data+0x118 (section: .text) -> .LVL97 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ast2700_mbox_probe+0x214 (section: .text) -> .LVL97 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rproc_elf_sanity_check+0x88 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_probe+0x268 (section: .text) -> L0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rpmsg_probe+0x59c (section: .text) -> ext4_init_pageio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: get_device_details+0x18c (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __devm_iio_device_register+0x44 (section: .text) -> .Lpcadd_hi164 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adxl355_setup+0x238 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0x2c (section: .text) -> init_nls_maccroatian (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0x58 (section: .text) -> exit_nls_maccroatian (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0x88 (section: .text) -> init_nls_macromanian (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0xc4 (section: .text) -> exit_nls_macromanian (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0xe0 (section: .text) -> exit_nls_macromanian (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: mma7455_core_probe+0xf4 (section: .text) -> exit_nls_macromanian (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: adc5_gen3_probe+0x148 (section: .text) -> fuse_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adc5_gen3_probe+0x24c (section: .text) -> fuse_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: rradc_read+0x110 (section: .text) -> ioprio_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inv_mpu_core_probe+0x3a8 (section: .text) -> iolatency_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: hp206c_conv_and_read+0x28 (section: .text) -> .Lpcadd_hi7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: hp206c_conv_and_read+0x74 (section: .text) -> .Lpcadd_hi8 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
