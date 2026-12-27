Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389417;
	b=HgdsL20H1X6iO5SitbB2pTZe4yPhDCgfXvtE5qLfuAxx931OiQbTPMJx0/fKEhFDCPb3
	 6Tl0wauIL5IwFg6+9bGUNwN/cSOiDolFmS0rInIeuzPESFbVkEnPdx6O8PTHBPoiZ9RKu
	 fnqrjD/4UJSca12n/Dz2KtUvnJPSrrW+uchSU3sfSzpairE2VFy0kccoZfExSScE2XL7Z
	 YV+ZCrh5DfVY21UKMWVPEuJWTWtyrPR4xlSqzsHF6xfDuXcVgC2fIADnpPq1LFF/7XPgi
	 0+8xnVr8NumRUMqJKjA+NUkxyqy/nFE9Y1GKWU5DdXIqb2mZo8ToHsPyKiiG/3boaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oWCm956dDv4tn21O47TlK5MiH1LXqZU586ZCvK8QSPg=;
	b=2MOyKh7QEHILeNMTrD/tS+nrG4kUviIC2wA12U+baaRmud2C5QkiT2GjnNvrA/5qV8m3
	 b0eeQ3AyFfcnNOUTWUlWA7+yTcUJh4gTvWFEwZEf36tU4e2rDY3eHPOKh9OkfxRF75Zlp
	 JgbE0H+hoitrZ1YRP3NSgza6GP1aBgktSUb4vfItNLDrsQfbGCArGYV8TAShxo01sfQUU
	 8EwiPtoNfSjwm9Ru5kcUzSz1AkwXk4WYk2gdhoEGF7/zKIPk1fc0YITrGF1ctcYiBAZg+
	 sMYRclWgVNe230wtdqoYkfdFmz2Yz0xQa6aEzeES40AW4yHxjGT9j8sFVnWYuAifCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RSB0hEci;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407CF606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 16:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RSB0hEci
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798389416; x=1829925416;
  h=date:from:to:cc:subject:message-id;
  bh=kO/wHuiXRzJuU5UX6NyiY/NAP4QVD8V2ezyyxqSKDPA=;
  b=RSB0hEciWmWA6m+cGtVYvcKeZ3W0xaRAWk4gsK3d3F8NLIQjtSQadyf7
   ODGSeI4tkalSnwv0NcyFpsZ22vxwDY5nfl+LS+6msIWxcsvCmxDO70cda
   udX34Y5pnFvnrDxj8kDrori1p/WppGPBIQNQHVWFXYmVX09vXWmEG3Ilv
   id5TmX202OJnG6RIpYE2ZJfTeenf/qcY4N5sG4MYJRYDXPfM6/ifZL91j
   ck7WKGCQZdY8ggX42Nd6Xw81tQRGK+4uIG4o3EHnXZ0yTBC/DB+ZZfvtT
   ID3C8wBCwfphb4W6G8dNCGcpAbd/mvbv7BR5pAxn2Bk3SG2gbJOAb1llI
   A==;
X-CSE-ConnectionGUID: GR5RfSHOTyyXAADepIYdXw==
X-CSE-MsgGUID: 2VbbFRQvRYWwaxgH69CTag==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="310822"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="310822"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 08:36:55 -0800
X-CSE-ConnectionGUID: J/N4RquWT/+Zjtqpsclp7Q==
X-CSE-MsgGUID: /YXfoqLhQ9OsjaES62+3YA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20008799"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 27 Dec 2026 08:36:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhrEq-000000003Qp-1aza;
	Sun, 27 Dec 2026 16:36:52 +0000
Date: Sun, 27 Dec 2026 17:36:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [westeri-thunderbolt:wip 58/58] ERROR: modpost:
 __ex_table+0x1cfc references non-executable section '.printk_index'
Message-ID: <20261227173544.Nk8Vyn3q-lkp@intel.com>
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
CC: linux-usb@vger.kernel.org
TO: Mika Westerberg <westeri@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git wip
head:   9d31f37e0f157732376729b6ee412b7974142188
commit: 5350261f7f48a67dbf6abc8a8d9654e679be80f2 [58/58] thunderbolt: Add support for Preferred Single Data Path DROM entry
:::::: branch date: 5 hours ago
:::::: commit date: 10 hours ago
config: riscv-randconfig-2001-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227173544.Nk8Vyn3q-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227173544.Nk8Vyn3q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261227173544.Nk8Vyn3q-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: __ex_table+0x1a7c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1a80 (section: __ex_table) -> .LASF673 (section: .debug_str)
ERROR: modpost: __ex_table+0x1a80 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1a88 (section: __ex_table) -> .LASF675 (section: .debug_str)
ERROR: modpost: __ex_table+0x1a88 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1a8c (section: __ex_table) -> .LASF669 (section: .debug_str)
ERROR: modpost: __ex_table+0x1a8c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1a94 (section: __ex_table) -> .LASF678 (section: .debug_str)
ERROR: modpost: __ex_table+0x1a94 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1a98 (section: __ex_table) -> .LASF669 (section: .debug_str)
ERROR: modpost: __ex_table+0x1a98 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1aa0 (section: __ex_table) -> .LASF681 (section: .debug_str)
ERROR: modpost: __ex_table+0x1aa0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1aa4 (section: __ex_table) -> .LASF669 (section: .debug_str)
ERROR: modpost: __ex_table+0x1aa4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1af8 (section: __ex_table) -> .LVUS455 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1af8 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b00 (section: __ex_table) -> .LASF415 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b00 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b04 (section: __ex_table) -> .LASF417 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b04 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b0c (section: __ex_table) -> .LASF419 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b0c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b10 (section: __ex_table) -> .LASF421 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b10 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b18 (section: __ex_table) -> .LASF423 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b18 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b1c (section: __ex_table) -> .LASF417 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b1c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b24 (section: __ex_table) -> .LASF426 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b24 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b28 (section: __ex_table) -> .LASF417 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b28 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b30 (section: __ex_table) -> .LASF429 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b30 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b34 (section: __ex_table) -> .LASF417 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b34 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b3c (section: __ex_table) -> .LASF2508 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b3c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b40 (section: __ex_table) -> .LASF2510 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b40 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b78 (section: __ex_table) -> .LASF791 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b78 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b7c (section: __ex_table) -> .LASF793 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b7c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b84 (section: __ex_table) -> .LASF795 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b84 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b88 (section: __ex_table) -> .LASF797 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b88 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b90 (section: __ex_table) -> .LASF799 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b90 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b94 (section: __ex_table) -> .LASF801 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b94 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1b9c (section: __ex_table) -> .LASF803 (section: .debug_str)
ERROR: modpost: __ex_table+0x1b9c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ba0 (section: __ex_table) -> .LASF805 (section: .debug_str)
ERROR: modpost: __ex_table+0x1ba0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ba8 (section: __ex_table) -> .LASF807 (section: .debug_str)
ERROR: modpost: __ex_table+0x1ba8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1bac (section: __ex_table) -> .LASF809 (section: .debug_str)
ERROR: modpost: __ex_table+0x1bac references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c2c (section: __ex_table) -> .LASF167 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c2c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c30 (section: __ex_table) -> .LASF169 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c30 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c38 (section: __ex_table) -> .LASF171 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c38 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c3c (section: __ex_table) -> .LASF173 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c3c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c98 (section: __ex_table) -> .LASF1577 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c98 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1c9c (section: __ex_table) -> .LASF1579 (section: .debug_str)
ERROR: modpost: __ex_table+0x1c9c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ca4 (section: __ex_table) -> .LLRL86 (section: .debug_rnglists)
ERROR: modpost: __ex_table+0x1ca4 references non-executable section '.debug_rnglists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ca8 (section: __ex_table) -> .LVUS87 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1ca8 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cb0 (section: __ex_table) -> .LASF2547 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1cb0 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cb4 (section: __ex_table) -> .LASF2549 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1cb4 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cbc (section: __ex_table) -> .LASF37 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cbc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cc0 (section: __ex_table) -> .LASF39 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cc0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cc8 (section: __ex_table) -> .LASF41 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cc8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ccc (section: __ex_table) -> .LASF39 (section: .debug_str)
ERROR: modpost: __ex_table+0x1ccc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cd4 (section: __ex_table) -> .LASF1403 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cd4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cd8 (section: __ex_table) -> .LASF1405 (section: .debug_str)
ERROR: modpost: __ex_table+0x1cd8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ce0 (section: __ex_table) -> .LASF1407 (section: .debug_str)
ERROR: modpost: __ex_table+0x1ce0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1ce4 (section: __ex_table) -> .LASF1409 (section: .debug_str)
ERROR: modpost: __ex_table+0x1ce4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cf8 (section: __ex_table) -> __initcall__kmod_qe__367_654_qe_init4 (section: .initcall4.init)
ERROR: modpost: __ex_table+0x1cf8 references non-executable section '.initcall4.init'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1cfc (section: __ex_table) -> _entry_ptr (section: .printk_index)
>> ERROR: modpost: __ex_table+0x1cfc references non-executable section '.printk_index'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d04 (section: __ex_table) -> _entry_ptr (section: .printk_index)
ERROR: modpost: __ex_table+0x1d04 references non-executable section '.printk_index'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d08 (section: __ex_table) -> _entry_ptr (section: .printk_index)
ERROR: modpost: __ex_table+0x1d08 references non-executable section '.printk_index'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d28 (section: __ex_table) -> .LASF2918 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1d28 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d2c (section: __ex_table) -> .LASF2920 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1d2c references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d34 (section: __ex_table) -> .LASF2922 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1d34 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d38 (section: __ex_table) -> .LASF2920 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1d38 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d40 (section: __ex_table) -> .LASF614 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d40 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1d44 (section: __ex_table) -> .LASF616 (section: .debug_str)
ERROR: modpost: __ex_table+0x1d44 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1da0 (section: __ex_table) -> .LASF7033 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1da0 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1da4 (section: __ex_table) -> .LASF7035 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1da4 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1dac (section: __ex_table) -> .LASF7037 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1dac references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1db0 (section: __ex_table) -> .LASF7039 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1db0 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1db8 (section: __ex_table) -> .LASF7041 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1db8 references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1dbc (section: __ex_table) -> .LASF7043 (section: .debug_line_str)
ERROR: modpost: __ex_table+0x1dbc references non-executable section '.debug_line_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1dd4 (section: __ex_table) -> .LLST65 (section: .debug_loclists)
ERROR: modpost: __ex_table+0x1dd4 references non-executable section '.debug_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e00 (section: __ex_table) -> .LASF3374 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e00 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e04 (section: __ex_table) -> .LASF3376 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e04 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e0c (section: __ex_table) -> .LASF3378 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e0c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e10 (section: __ex_table) -> .LASF3376 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e10 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e18 (section: __ex_table) -> .LASF3381 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e18 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e1c (section: __ex_table) -> .LASF3383 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e1c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e48 (section: __ex_table) -> .LASF965 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e48 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e4c (section: __ex_table) -> .LASF967 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e4c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e54 (section: __ex_table) -> .LASF969 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e54 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e58 (section: __ex_table) -> .LASF971 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e58 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e60 (section: __ex_table) -> .LASF973 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e60 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e64 (section: __ex_table) -> .LASF971 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e64 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e6c (section: __ex_table) -> .LASF976 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e6c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e70 (section: __ex_table) -> .LASF971 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e70 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e78 (section: __ex_table) -> .LASF979 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e78 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1e7c (section: __ex_table) -> .LASF967 (section: .debug_str)
ERROR: modpost: __ex_table+0x1e7c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: tps6287x_regulator_driver_exit+0xc (section: .exit.text) -> .LVL457 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps_65023_cleanup+0x8 (section: .exit.text) -> .LM1033 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps_65023_cleanup+0xc (section: .exit.text) -> .LM1037 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps65185_i2c_driver_exit+0x8 (section: .exit.text) -> .LM81 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps65185_i2c_driver_exit+0xc (section: .exit.text) -> .LM95 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: atlantis_reset_driver_exit+0x8 (section: .exit.text) -> .LM476 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: atlantis_reset_driver_exit+0xc (section: .exit.text) -> .LM483 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nouveau_drm_exit+0x0 (section: .exit.text) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sharp_memory_spi_driver_exit+0x8 (section: .exit.text) -> .LBB153 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: apds9802als_driver_exit+0xc (section: .exit.text) -> gcc_sm8150_driver_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tps6594_esm_driver_exit+0xc (section: .exit.text) -> .LBI520 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vfio_cdx_driver_exit+0x8 (section: .exit.text) -> .LVL31 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vfio_cdx_driver_exit+0xc (section: .exit.text) -> .LVL38 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lcd2s_i2c_driver_exit+0x8 (section: .exit.text) -> .LBB502 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lcd2s_i2c_driver_exit+0xc (section: .exit.text) -> .LBI516 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: twidjoy_drv_exit+0x8 (section: .exit.text) -> .LBE623 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_rtc_driver_exit+0x8 (section: .exit.text) -> .L1892 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_rtc_driver_exit+0xc (section: .exit.text) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvvrs_rtc_driver_exit+0x8 (section: .exit.text) -> .LM14933 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nvvrs_rtc_driver_exit+0xc (section: .exit.text) -> .LM14945 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_mux_gpio_driver_exit+0x8 (section: .exit.text) -> .LM6945 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: i2c_mux_gpio_driver_exit+0xc (section: .exit.text) -> .LM6953 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adv7175_driver_exit+0xc (section: .exit.text) -> check_cpu_stall_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: exit_rc_map_norwood+0x8 (section: .exit.text) -> event_trace_enable_again (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: exit_rc_map_norwood+0xc (section: .exit.text) -> .LM8316 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mlxreg_fan_driver_exit+0x8 (section: .exit.text) -> .LM7589 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: npcm7xx_pwm_fan_driver_exit+0x8 (section: .exit.text) -> .LM1941 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: npcm7xx_pwm_fan_driver_exit+0xc (section: .exit.text) -> .LM1951 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_j72xx_bandgap_sensor_driver_exit+0x8 (section: .exit.text) -> .LM2103 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: k3_j72xx_bandgap_sensor_driver_exit+0xc (section: .exit.text) -> .LM2125 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ep93xx_wdt_driver_exit+0xc (section: .exit.text) -> .LBB34 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: CPU_FREQ_GOV_CONSERVATIVE_exit+0xc (section: .exit.text) -> .LVL1568 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: max98363_sdw_driver_exit+0x8 (section: .exit.text) -> .LVL113 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nau8821_driver_exit+0x8 (section: .exit.text) -> .L31 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra20_das_driver_exit+0x8 (section: .exit.text) -> .LM411 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tegra20_das_driver_exit+0xc (section: .exit.text) -> .LM415 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: raw_diag_exit+0x8 (section: .exit.text) -> .LM228 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: raw_diag_exit+0xc (section: .exit.text) -> .LM235 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
