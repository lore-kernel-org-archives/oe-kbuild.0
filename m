Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951267;
	b=05TwT8jyvIydXx6C4+DwBRr9T72sMqhZDlPo5wOq2L+2X25NnuQqaXcpEimD+u0fFuyt
	 K9Zy+0u3P0sliehlB9gTTBqycS5dlageoprvhLAdltTuIXnAv5bg3b41UA2b3xSZa+y0U
	 hcl+w3fAMGsajuqaW9HXDB/fAML4dKNKnmsmm6I4ks30Dd5jao0mQmNs8atF2twi6QMxo
	 OOX1uuPwLjbhCe3mSJSDVj6qw16lqHeaC/RGhcJfUfLorO1TinlC0tVj82/XIN2K11jXL
	 RE6G2/9RE5z7b+kVC+mGSDxQtisPxJCOi1h8L/r5PfE80T1nDXanjH6pHDybSmtgaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951267;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0uriryB392+jx5pOJqJAu8T1YZj41UNJ+ZpOw3QpVeE=;
	b=SwBODRbroK1sJTEAFZUO8eOZhiL4O6DuS+hxPmEX9FwWr8dwr5YbC5bvQBAv+17+5svx
	 nzgBRidK5jC/6WvCbpf1DvveccmBhTaCp1xS9i0n3+lk7dBCr5zBkKAOX73XrBptTDpaU
	 b1CierzEOaR34goW4TYyDGgieHNBkXrqmZG7JiOS/17+Z/rTdEwiTsZ7xDGZfQpMshbyP
	 RCOP1vW5bNB5s8WTkhvG6vHOP0iFKOPK1Z0bvdPPvFfPKvx7n1wh/ANdBS84cXSARf8/T
	 yYj+k+z2I+y55jkBV/AO3L6K3sycmgp18CVPS+PBSSS3VSwRTDntEbw3sXG9+WDhUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nmv6jzTr;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCEA606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 14:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nmv6jzTr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951267; x=1829487267;
  h=date:from:to:cc:subject:message-id;
  bh=hvDDgGLok/PqtCkPKFeHU2ttHRKSeOwHSCIytPMiQ4A=;
  b=Nmv6jzTrsDROMS5vkB8q+vFGLX8Gw4lCaGBFRVWMdg7sqzss903lC4G/
   Y9srmDNuCKQiVIQ6iwGjncz7bcQLv4n+NDGe/cf8TnAwI+QsQj2sumAA/
   q6AJUYGs6MbqXBMLp1pt1B3uE5zyZOkiinA5qxZyzOKmRSnbtxHv0rh9+
   mep15PAILW/T9UhoYi7vbEUp2is3UGtFhTn1Ge1d5XWYzEY/+JMV509WJ
   xR1WHQmIh/+CfaihMo/WDfrsWUikTORcX2vaeBNUqjCByrpLczIuqjrS5
   H7CITg88Um3qqXagTNSriurfvCBP2mcqMNQt0nWZY8DS2Or7UpbG7Exv8
   Q==;
X-CSE-ConnectionGUID: jwMLqLg1TJiKyNevLH4slA==
X-CSE-MsgGUID: e9fyhIY2T0OqOHlz0TQrgA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1019886"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1019886"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:54:26 -0800
X-CSE-ConnectionGUID: JS5m3gNYQ5qwppIJgCx/Rg==
X-CSE-MsgGUID: FFZaWk9jRYuAENQzHO+VNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19233369"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 22 Dec 2026 06:54:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg1Fu-000000000u3-0CHi;
	Tue, 22 Dec 2026 14:54:22 +0000
Date: Tue, 22 Dec 2026 15:53:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:66: exec selftests: skipping binfmt_misc_bpf, needs
 clang, bpftool, vmlinux BTF and libbpf
Message-ID: <20261222155148.BpBaPiyp-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sasha Levin <sashal@kernel.org>
CC: Kees Cook <kees@kernel.org>

Hi Sasha,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: b36b990c50b1f581b9a7f35ae256f5542415fa69 selftests/exec: report the skipped binfmt_misc_bpf test on stderr
date:   10 weeks ago
:::::: branch date: 14 hours ago
:::::: commit date: 10 weeks ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261222/20261222155148.BpBaPiyp-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222155148.BpBaPiyp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b36b990c50b1 ("selftests/exec: report the skipped binfmt_misc_bpf test on stderr")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222155148.BpBaPiyp-lkp@intel.com/

All errors (new ones prefixed by >>):

>> Makefile:66: exec selftests: skipping binfmt_misc_bpf, needs clang, bpftool, vmlinux BTF and libbpf
   make[1]: *** [Makefile:117: tools/testing/selftests/hid/tools/sbin/bpftool] Error 2
   make[1]: Target 'all' not remade because of errors.
   Makefile:60: warning: overriding recipe for target 'emit_tests'
   ../lib.mk:182: warning: ignoring old recipe for target 'emit_tests'
   make[1]: *** No targets specified and no makefile found.  Stop.
   make[1]: Circular tools/testing/selftests/rseq/param_test <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_compare_twice <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_compare_twice <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare_twice <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare_twice <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare_twice <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare_twice <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- tools/testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/testing/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testing/selftests/rseq/slice_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/slice_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/testing/selftests/rseq/check_optimized dependency dropped.


vim +66 Makefile

3812b8c5c5d5272 Masahiro Yamada 2019-02-22  59  
066b7ed9558087a Michal Marek    2014-07-04  60  # Beautify output
066b7ed9558087a Michal Marek    2014-07-04  61  # ---------------------------------------------------------------------------
066b7ed9558087a Michal Marek    2014-07-04  62  #
8962b6b475bddc0 Masahiro Yamada 2022-12-23  63  # Most of build commands in Kbuild start with "cmd_". You can optionally define
8962b6b475bddc0 Masahiro Yamada 2022-12-23  64  # "quiet_cmd_*". If defined, the short log is printed. Otherwise, no log from
8962b6b475bddc0 Masahiro Yamada 2022-12-23  65  # that command is printed by default.
066b7ed9558087a Michal Marek    2014-07-04 @66  #
8962b6b475bddc0 Masahiro Yamada 2022-12-23  67  # e.g.)
8962b6b475bddc0 Masahiro Yamada 2022-12-23  68  #    quiet_cmd_depmod = DEPMOD  $(MODLIB)
8962b6b475bddc0 Masahiro Yamada 2022-12-23  69  #          cmd_depmod = $(srctree)/scripts/depmod.sh $(DEPMOD) $(KERNELRELEASE)
066b7ed9558087a Michal Marek    2014-07-04  70  #
066b7ed9558087a Michal Marek    2014-07-04  71  # A simple variant is to prefix commands with $(Q) - that's useful
066b7ed9558087a Michal Marek    2014-07-04  72  # for commands that shall be hidden in non-verbose mode.
066b7ed9558087a Michal Marek    2014-07-04  73  #
8962b6b475bddc0 Masahiro Yamada 2022-12-23  74  #    $(Q)$(MAKE) $(build)=scripts/basic
066b7ed9558087a Michal Marek    2014-07-04  75  #
6ae4b9868a8f723 Masahiro Yamada 2022-12-23  76  # If KBUILD_VERBOSE contains 1, the whole command is echoed.
6ae4b9868a8f723 Masahiro Yamada 2022-12-23  77  # If KBUILD_VERBOSE contains 2, the reason for rebuilding is printed.
066b7ed9558087a Michal Marek    2014-07-04  78  #
^1da177e4c3f415 Linus Torvalds  2005-04-16  79  # To put more focus on warnings, be less verbose as default
^1da177e4c3f415 Linus Torvalds  2005-04-16  80  # Use 'make V=1' to see the full commands
^1da177e4c3f415 Linus Torvalds  2005-04-16  81  

:::::: The code at line 66 was first introduced by commit
:::::: 066b7ed9558087a7957a1128f27d7a3462ff117f kbuild: Do not print the build directory with make -s

:::::: TO: Michal Marek <mmarek@suse.cz>
:::::: CC: Michal Marek <mmarek@suse.cz>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
