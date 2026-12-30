Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674522;
	b=X6F+D215WHBhNUfrA3lkTyXHmskqhMyeeQkgEqUYGVUNBf0UiR9NDAD87HNmWQm9INgk
	 wtQX7RWOte6B6Y3QTfvranW9Qzkqe7vKDF2UdUI7ogzyXLNXgsaDyMAutt4/gPND50j+U
	 0Hza8seR+am7jlicYB9bWQ2QLA7kjb35hAHONWuqD3to7ToUDbeB8xg9pCqF6nrOGXgsH
	 H2WZNCx/0YpEJNMLcNbeJrUp0QwprWyoBLk1QHWt4b+JKjga+MRUsCeEuRNeT7D8OxYwc
	 qCdICPOZpl+a/f5yS6oYIQsON49O5iLA9o3O7ZIWcZ+AZW98k/D9OGb9XliJgxq99EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wXHdX+FUf6YGDvV02KlDk3Q5GK7T/rZyHgpnoOnTxBw=;
	b=0rZ50OYnx2Y7Nue8JGRLskeJWHFaOzVXZwZy5t6uD+SsUI+VHu0zkplsqHPQe0YBfb26
	 b2mned5QUllCVW7bIIPKI+Mgr2+tO5NRyEjoeVcF3goED1SFhuEtag/vDDjSUE4QY3BZN
	 xbEsA7K8FJZ15ptykE6hUtK5CPzcfUu/XceBhV+6Ge6o0Kp5y6NWSz4oYIEtvkSvZgaR3
	 wDFrTJZ/NRWL90PqXSSCaipcUEpZSo4n4SJvBWYmY9/4MqTtTHepiPYiXL/flMIUCu9td
	 sBAQR6RKHMJe8bd5NJswuLhgxWkSjDJ1+/OWQDVnfixp4PH9N+XDpOo+YgMCdXOWQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="flby3/j3";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D991606A685
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 23:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D991606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flby3/j3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798674522; x=1830210522;
  h=date:from:to:cc:subject:message-id;
  bh=wXHdX+FUf6YGDvV02KlDk3Q5GK7T/rZyHgpnoOnTxBw=;
  b=flby3/j30VkCtPy5be9Za0XqKacCR+6bhPzLkkIcB2UtT7H9IYmbhOGx
   ZlBt6cVFfy96mc4vUwZtjB1i2NFL0kfYkb7DoaBgavP9gOoNyeql93Ilw
   WmeO2O677PavMCN8YY9NkObg7n2evLiYs/UtmwGv7z/j8ei47qTNIL2eO
   t1gZPcVpTKRsUGtWPg9EbHd4qYMg3Xy+EiT/S3xbgLoPituWhlSVARbkw
   LALeurmxzcEefMZpkjjHAgtfiOGmced7RjeLay2r44f5gqRurQ+nCocHy
   ihNj77jgDe5iB59Rjg3bA2CIx8iwa3Dm8qyx5kOvqFHjjVPbAGpSKewUt
   w==;
X-CSE-ConnectionGUID: Z3r42WbnTfqISBkGiMqiIg==
X-CSE-MsgGUID: 1T0msCOCQYC9dwbB1EMDEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7564025"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7564025"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 15:48:41 -0800
X-CSE-ConnectionGUID: 7INE/zMiSFq2LvauhyTbVA==
X-CSE-MsgGUID: Ud2ZChAUSpKrI2H0PXEkHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="12360355"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 30 Dec 2026 15:48:39 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj3PJ-0000000008p-1TK2;
	Wed, 30 Dec 2026 23:48:37 +0000
Date: Thu, 31 Dec 2026 00:47:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:66: exec selftests: skipping binfmt_misc_bpf, needs
 clang, bpftool, vmlinux BTF and libbpf
Message-ID: <20261231004807.lqwpyjgu-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: b36b990c50b1f581b9a7f35ae256f5542415fa69 selftests/exec: report the skipped binfmt_misc_bpf test on stderr
date:   3 months ago
:::::: branch date: 23 hours ago
:::::: commit date: 3 months ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261231/20261231004807.lqwpyjgu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231004807.lqwpyjgu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b36b990c50b1 ("selftests/exec: report the skipped binfmt_misc_bpf test on stderr")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231004807.lqwpyjgu-lkp@intel.com/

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
