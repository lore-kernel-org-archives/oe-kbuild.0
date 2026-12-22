Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918517;
	b=UZLXh2soJRv6seBa32DdEWvuwHkZeIrcRUqC4nlNDk0TtLQiDzhTAAjl+avri4kHRyXf
	 NXiBY4B/7FG1Ilt/i3wq8R5Y2eiJ+V2snHEILDQfr8/wbi9hITPPuIODiJ7SSc+tOi7Mx
	 T7ZREqCemMIHdTUTlNx1+9n9Cr0kGT2Q2juGGnsEfHZc7L/sU0+hfcdtWN1A3gGLUc2/O
	 7dldm+dU4rZGALFbfwlAqgf7WYqkbmDxBC6oN+9ugnqRxh7LTswxUFdWejrhSEbMeo0DZ
	 M/zZm8i3GNAnd4lkVaK0Xk1YJGi0XK12C+I68p1VqkG/pGu9o9Afww99W6EsMfhzAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GzqPaAlASDvga0BsBY62nxZ62055liwO0473EGy1Ido=;
	b=T9sDn23bbNAVaSeTbo320WE+LPhvVO+oh68/MoPl8VDlPTZ14y8/mydFhArNDc/lltyL
	 55y686HJGIsdujX7tuyhakNiPfQC0MmhR12Afy5D+pbnZqDtHpVKanDT/p43FLK0Z+F6g
	 3inPvdLgBM9HtuWbEHQbePN5BJ2tUlAjkWojBHIKPXYowOTTyd0r2O5WMIlt0Y5QnZZsS
	 GPvMA5gr00xq2EggeMBymB4dsaDw/e3ZVuovmNKRpB5QYhj6hsippc/Q7mkoH3TvGkgFJ
	 IFSXwUrU0zsZck0XGgiqXsY5sLhoVanJhPwX5/yPz9/TGH4IGKCzunqsvlT0zH9RBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndsuJsXa;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7978C606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 05:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7978C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndsuJsXa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797918517; x=1829454517;
  h=date:from:to:cc:subject:message-id;
  bh=GzqPaAlASDvga0BsBY62nxZ62055liwO0473EGy1Ido=;
  b=ndsuJsXayq+8/G1cUVkyxQXAEbNKa3jqZdJnfBsJV8HT0b4edFctNP3H
   yTsYj7owZvD9Pm5vYijHMvMylgyd79LVHCW/cKhsLL97W/4TkoSuBGJhT
   0cEqNjBuXZauGfYcYj04Afx6YTk0iK+9jHl89lMoWR8DwqjTBINSgGUEb
   WBsAXF++JfmAFcxUJvy4rdDcMxJWFcxn6OQsOR7A/qHxoUxyYOBAIy9ti
   JIG7YKWj28SNQUlYjk10ORmUyRu386LJVNl1NSR4LWMjq2ExwhneEqsFd
   3rdW3S4MJIuftizt2y9t0z0H/MO0WT8ojB2SB3XA0WyzkqEo5T7dBlIJm
   w==;
X-CSE-ConnectionGUID: cKfv2O+DRsO978z0/nzPNg==
X-CSE-MsgGUID: iOTg1H45TxCdLBrKsRy3OQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7033445"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7033445"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:48:36 -0800
X-CSE-ConnectionGUID: MdJBks/YTkqxs7+/GIasog==
X-CSE-MsgGUID: 9uIih7RpTjeqvhPNwXMeAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="15594674"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 21 Dec 2026 21:48:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsjg-000000000g3-3pWe;
	Tue, 22 Dec 2026 05:48:32 +0000
Date: Tue, 22 Dec 2026 06:47:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}: Error: open CFI at the end of file;
 missing .cfi_endproc directive
Message-ID: <20261222064212.yL6mQLIQ-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Marco Elver <elver@google.com>
CC: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
CC: "Harry Yoo (Oracle)" <harry@kernel.org>

Hi Marco,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 0fc1bd38a19c108395d8338fb034f90c2d3fbe55 slab: improve KMALLOC_PARTITION_RANDOM randomness
date:   7 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 7 months ago
config: csky-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222064212.yL6mQLIQ-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222064212.yL6mQLIQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0fc1bd38a19c ("slab: improve KMALLOC_PARTITION_RANDOM randomness")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222064212.yL6mQLIQ-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/serial/mos7720.c: In function 'mos7720_open':
   drivers/usb/serial/mos7720.c:941:1: error: could not split insn
     941 | }
         | ^
   (insn:TI 90 371 568 (set (reg:SI 3 a3 [263])
           (xor:SI (reg:SI 2 a2 [orig:264 random_kmalloc_seed ] [264])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 191 [0xbf]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:264 random_kmalloc_seed ] [264])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/mos7720.c:941:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7fd321628d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   drivers/usb/serial/usb_wwan.c: In function 'usb_wwan_port_probe':
   drivers/usb/serial/usb_wwan.c:501:1: error: could not split insn
     501 | }
         | ^
   (insn:TI 215 387 712 (set (reg:SI 3 a3 [287])
           (xor:SI (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 15 [0xf]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/usb_wwan.c:501:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7f07ae464d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   drivers/usb/serial/io_edgeport.c: In function 'load_application_firmware':
   drivers/usb/serial/io_edgeport.c:2697:1: error: could not split insn
    2697 | }
         | ^
   (insn:TI 172 425 581 (set (reg:SI 3 a3 [318])
           (xor:SI (reg:SI 2 a2 [orig:319 random_kmalloc_seed ] [319])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 824 [0x338]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:319 random_kmalloc_seed ] [319])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/io_edgeport.c:2697:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7f873f9e0d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   drivers/usb/serial/sierra.c: In function 'sierra_open':
   drivers/usb/serial/sierra.c:813:1: error: could not split insn
     813 | }
         | ^
   (insn:TI 86 414 662 (set (reg:SI 0 a0 [271])
           (xor:SI (reg:SI 3 a3 [orig:272 random_kmalloc_seed ] [272])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 1605 [0x645]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 3 a3 [orig:272 random_kmalloc_seed ] [272])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/sierra.c:813:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7fa6211a2d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
