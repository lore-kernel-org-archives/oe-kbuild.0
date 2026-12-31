Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684313;
	b=RTpgmeZfuBXURi+/sWG0y+Z5R+MT2yAzT4Pv5PjnfX33bzshFY7ncRQDCab2HFJE/yy6
	 pKuaqOBi5GfK3FCF2uoEOEqhi6Oi7f8FcDx5GKbqTx85L/JGOJ7R/Cf67IeVRhE4ACvkK
	 1RFL/3dCAfytYVRqioGHxSOcZhXWd6+vjQ7A3pbWnuYt1lOU4qJgsz60BJ4xEKT8LWdOj
	 CMkODFeg9dU9lS+FXsHu4qVHRNwmv7xCX5poNKCpCRp4SOluSbizpvRlqBpnWqRV+kPCC
	 Mit6KZ0zee463sd8VX7/+bbzYJV2+LeFCCIf+rk2pUfaa79AC4grL1wHpf8dbzLfhJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v9DQAjog2qM56JTtRedwX89UeogbybpsvqggQA39930=;
	b=FPSSluYQv0J2yOT3Q8YRi9QMKV/FUegZETcdy6t4CFHE6EqReRp+89WeDTCJcD91T18d
	 /aQxnNW4XGYD0NJs+/SKk1n61iNxQAPwXyf/CZcXREDwQk7RbjjAaE3IU+yjlB11H3Agk
	 ij+mICjAozTFK8Tk0ZMbGBE+xJ9jZX0SMpAN0xGGZ5TdE7wXC53QlC0bu9RvePqf0nHTz
	 NhqtSS3ZebksGkTMkT9k5kmFtlmvWz8Hbggdb/MSDlqMjtDOU4Ofpx2nsF3Hz/lDA5o7/
	 526sHcuROx4OoypPTr67/QdFQ8ylAz/h+EntufaF7TIrP4kvb/7edLlm1ofiPUu20SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmo99HRT;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7998606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7998606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmo99HRT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798684310; x=1830220310;
  h=date:from:to:cc:subject:message-id;
  bh=v9DQAjog2qM56JTtRedwX89UeogbybpsvqggQA39930=;
  b=hmo99HRTwD+jtDHgi/PTrc67GrFl8NEdsKJHnSWefcKbKGfLwFyg9bt9
   OfuIocconqxqr19OXvI0XP7Jcfn+1Hcyd47w7i6v8e6L4M+x2UljUZAHn
   lQ//gZw9RWUl9slw1+z3BHf42CbKnz2z6di2TtrmBTRCQG+4R0IyI1EmH
   +8fxayIE3xk2JaxzPNKgeYS7kTzFATGRgBtMY7NkcwTgjOjjvljN0bTFC
   vOxfTObFh+FdHBzJ0cdnSSMouWlDN8SVh6xrRQRETvPLeby4Mgje2KWV7
   88zizyKrTgg2C3+6rq9pgTbw+3oMD1jixSn8rVsrpgEhzCe/Y1Fb6x7v4
   Q==;
X-CSE-ConnectionGUID: 6tF+vIPqQdCP3os1Q+L68A==
X-CSE-MsgGUID: /ls0lnDNTo2CNW2s1A6B2g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7603206"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7603206"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:31:50 -0800
X-CSE-ConnectionGUID: Qi7YmUavT5qQmaTXHx2HRw==
X-CSE-MsgGUID: TsG5GI7GRpuh3+vwovQ+ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20560203"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 30 Dec 2026 18:31:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5xC-000000000E9-3P3o;
	Thu, 31 Dec 2026 02:31:46 +0000
Date: Thu, 31 Dec 2026 03:30:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}: Error: open CFI at the end of file;
 missing .cfi_endproc directive
Message-ID: <20261231032040.qLxJ5kUv-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 0fc1bd38a19c108395d8338fb034f90c2d3fbe55 slab: improve KMALLOC_PARTITION_RANDOM randomness
date:   8 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 8 months ago
config: csky-randconfig-2000-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231032040.qLxJ5kUv-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231032040.qLxJ5kUv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0fc1bd38a19c ("slab: improve KMALLOC_PARTITION_RANDOM randomness")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231032040.qLxJ5kUv-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/serial/usb-serial.c: In function 'usb_serial_probe':
   drivers/usb/serial/usb-serial.c:1171:1: error: could not split insn
    1171 | }
         | ^
   (insn 718 2028 3049 (set (reg:SI 3 a3 [560])
           (xor:SI (reg:SI 2 a2 [orig:561 random_kmalloc_seed ] [561])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR2") [flags 0x182])
                       (const_int 441 [0x1b9]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:561 random_kmalloc_seed ] [561])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/usb-serial.c:1171:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7ff138eadd64 __libc_start_main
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
   (insn 86 479 756 (set (reg:SI 3 a3 [275])
           (xor:SI (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [276])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 1669 [0x685]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [276])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/sierra.c:813:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7f7537e50d64 __libc_start_main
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
   (insn 215 390 727 (set (reg:SI 3 a3 [287])
           (xor:SI (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 60 [0x3c]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
           (nil)))
   during RTL pass: final
   drivers/usb/serial/usb_wwan.c:501:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7f78d8e52d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   usb_wwan.c: In function 'usb_wwan_port_probe':
   usb_wwan.c:501:1: error: could not split insn
     501 | }
         | ^
   (insn 215 390 727 (set (reg:SI 3 a3 [287])
           (xor:SI (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 60 [0x3c]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:288 random_kmalloc_seed ] [288])
           (nil)))
   during RTL pass: final
   usb_wwan.c:501:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7f17a5cecd64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   usb-serial.c: In function 'usb_serial_probe':
   usb-serial.c:1171:1: error: could not split insn
    1171 | }
         | ^
   (insn 718 2028 3049 (set (reg:SI 3 a3 [560])
           (xor:SI (reg:SI 2 a2 [orig:561 random_kmalloc_seed ] [561])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR2") [flags 0x182])
                       (const_int 441 [0x1b9]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:561 random_kmalloc_seed ] [561])
           (nil)))
   during RTL pass: final
   usb-serial.c:1171:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7efe3a4f1d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
--
   sierra.c: In function 'sierra_open':
   sierra.c:813:1: error: could not split insn
     813 | }
         | ^
   (insn 86 479 756 (set (reg:SI 3 a3 [275])
           (xor:SI (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [276])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x182])
                       (const_int 1669 [0x685]))))) "include/linux/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [276])
           (nil)))
   during RTL pass: final
   sierra.c:813:1: internal compiler error: in final_scan_insn_1, at final.cc:2865
   0x7fa76c175d64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   {standard input}: Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
