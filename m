Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706305;
	b=FHnHG0oV0rwdMFFAirbnqSOIJZpIdwKp3+OmQeUvBPGCjSV9RUSHOnKbY6cGZdkzZ6HF
	 JgPC6tJsvo6XnsXXs3p2R6al4UpcLZm8hymmBOVuRglw1KueZ+Bq8/0s3+SUWI3XGpcmR
	 O2ajxjSoWUNlF+gKliPbCghUzd4LtIEsc9aktQ/a65rnjfXlXhrXsX8wNCmKLLkeJgf5w
	 R4XFrGrerNim2TEhyPp/v2lnkpYJYyVVPtGjGQnY3BOa09R4Tsk3+TWccoFZA0LWchAW1
	 iM10YxFf9zGh5dNqRGpbqCVN889o4Kg7jb9tXNADyHJZGULuuqmSWiPp/nprXNLVmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706305;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qW5VseA169RR3gBssem1ASIjMMZJMnC0sGWiW/dq3ls=;
	b=WyMptuXOU9N0cUxdYfb1WvVzwDMXUarhe8AfzBjt6D5iFLfiYyk85b2rnnMLSov77w1d
	 jVX5WHzsxcxY0yl1FwwLWm4oLfz6eLZkGYaFgdOELz742p2lCHJL/KmK7xhiHYTsvo3QK
	 L5tPdm+dyDSSQvDhYrEvQTuSKt0fCHUS7/KK98QbGp16Sl5AjDvoKYGMw68qhDvrVdmoX
	 a9qLQzAmj4HWKSmzCBVPe/j9hfs62qovUvza8pdEcIWwmDPYsLYVddOYfuv8xNDppYs8+
	 j58bvo7ttZsxkgwoOTmwWtbX5j3fkWt0b3sIp5SclslRzmEmegMKodNs8zhf1NzRLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtXN7Iid;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81F5606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 08:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81F5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtXN7Iid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798706305; x=1830242305;
  h=date:from:to:cc:subject:message-id;
  bh=qW5VseA169RR3gBssem1ASIjMMZJMnC0sGWiW/dq3ls=;
  b=EtXN7Iid74k7Bf/hMA8+8TQuttUBpUEOuVNYYKNwQsaVXCn+c5FfdtwY
   SWICyciso7MtQ/lHP7CYFsN8PQNqZEKsv0qSHb+63DiUPnNsvZwMmJQXj
   5KyQWvswyqdO0Oc0I73oVzr405p6vKDXm8AL2bJiqQsdqicwMgwHfOgRk
   11QYKS4ZchCh0M6jDvx511lyRkbUMeqgsrkquJ0xh7yyzPBLGPN1vJZ8Q
   r4bt/Jdc8KmwsIYNGJtv0MLADd6rDg93JWxA76hRxplKp7rBRZAHUQ0di
   OmdFTfY9EPFywgX0CBVDnjjf+CQZdU6gTuiLQiSJcJGbDG3GFTfliuYom
   A==;
X-CSE-ConnectionGUID: 2t6Ij3q2Q7mO3pwnSrRJxw==
X-CSE-MsgGUID: RdwNIpoKTp+s6VKxTJfd1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7606839"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7606839"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:37:59 -0800
X-CSE-ConnectionGUID: TssBaZLnTjiZo0YM5D14mg==
X-CSE-MsgGUID: gXplz7oZQAK/Xb905A2kww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22603097"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 31 Dec 2026 00:37:57 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjBfX-000000000MB-38fe;
	Thu, 31 Dec 2026 08:37:55 +0000
Date: Thu, 31 Dec 2026 09:37:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:235: excluding xdp_hw_metadata, bpftool not
 installed or not working
Message-ID: <20261231092923.rGds18Qs-lkp@intel.com>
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
TO: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
CC: Jakub Kicinski <kuba@kernel.org>

Hi Maciej,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: d01fb5c8113055e3d1b7f573261ae6a30abf4e53 selftests: net: move xdp_hw_metadata from selftests/bpf
date:   7 weeks ago
:::::: branch date: 31 hours ago
:::::: commit date: 7 weeks ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261231/20261231092923.rGds18Qs-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231092923.rGds18Qs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d01fb5c81130 ("selftests: net: move xdp_hw_metadata from selftests/bpf")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231092923.rGds18Qs-lkp@intel.com/

All errors (new ones prefixed by >>):

   Makefile:70: exec selftests: skipping binfmt_misc_bpf, needs clang, bpftool, vmlinux BTF and libbpf
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/fuse_mnt] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/fuse_symlink_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/fuse_readdir_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/fuse_acl_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/test_syncfs] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/fusectl_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse/write_extend_eof_test] Error 1
   make[1]: Target 'all' not remade because of errors.
   make[1]: *** [Makefile:117: tools/testing/selftests/hid/tools/sbin/bpftool] Error 2
   make[1]: Target 'all' not remade because of errors.
>> Makefile:235: excluding xdp_hw_metadata, bpftool not installed or not working
   Makefile:60: warning: overriding recipe for target 'emit_tests'
   ../lib.mk:183: warning: ignoring old recipe for target 'emit_tests'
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
   Makefile:14: excluding xskxceiver, bpftool not installed or not working


vim +235 Makefile

bcf637f54f6d251 Masahiro Yamada 2021-02-22  112  
bcf637f54f6d251 Masahiro Yamada 2021-02-22  113  ifeq ("$(origin C)", "command line")
bcf637f54f6d251 Masahiro Yamada 2021-02-22  114    KBUILD_CHECKSRC = $(C)
bcf637f54f6d251 Masahiro Yamada 2021-02-22  115  endif
bcf637f54f6d251 Masahiro Yamada 2021-02-22  116  ifndef KBUILD_CHECKSRC
bcf637f54f6d251 Masahiro Yamada 2021-02-22 @117    KBUILD_CHECKSRC = 0
bcf637f54f6d251 Masahiro Yamada 2021-02-22  118  endif
bcf637f54f6d251 Masahiro Yamada 2021-02-22  119  
bcf637f54f6d251 Masahiro Yamada 2021-02-22  120  export KBUILD_CHECKSRC
bcf637f54f6d251 Masahiro Yamada 2021-02-22  121  
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  122  # Enable "clippy" (a linter) as part of the Rust compilation.
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  123  #
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  124  # Use 'make CLIPPY=1' to enable it.
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  125  ifeq ("$(origin CLIPPY)", "command line")
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  126    KBUILD_CLIPPY := $(CLIPPY)
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  127  endif
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  128  
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  129  export KBUILD_CLIPPY
2f7ab1267dc9b2d Miguel Ojeda    2021-07-03  130  
bcf637f54f6d251 Masahiro Yamada 2021-02-22  131  # Use make M=dir or set the environment variable KBUILD_EXTMOD to specify the
bcf637f54f6d251 Masahiro Yamada 2021-02-22  132  # directory of external module to build. Setting M= takes precedence.
bcf637f54f6d251 Masahiro Yamada 2021-02-22  133  ifeq ("$(origin M)", "command line")
bcf637f54f6d251 Masahiro Yamada 2021-02-22  134    KBUILD_EXTMOD := $(M)
bcf637f54f6d251 Masahiro Yamada 2021-02-22  135  endif
bcf637f54f6d251 Masahiro Yamada 2021-02-22  136  
11b3d5175e6bc37 Masahiro Yamada 2024-11-10  137  ifeq ("$(origin MO)", "command line")
11b3d5175e6bc37 Masahiro Yamada 2024-11-10  138    KBUILD_EXTMOD_OUTPUT := $(MO)
11b3d5175e6bc37 Masahiro Yamada 2024-11-10  139  endif
11b3d5175e6bc37 Masahiro Yamada 2024-11-10  140  
bcf637f54f6d251 Masahiro Yamada 2021-02-22  141  $(if $(word 2, $(KBUILD_EXTMOD)), \
bcf637f54f6d251 Masahiro Yamada 2021-02-22  142  	$(error building multiple external modules is not supported))
bcf637f54f6d251 Masahiro Yamada 2021-02-22  143  
9a68fd7fd8b0505 Masahiro Yamada 2022-07-14  144  $(foreach x, % :, $(if $(findstring $x, $(KBUILD_EXTMOD)), \
9a68fd7fd8b0505 Masahiro Yamada 2022-07-14  145  	$(error module directory path cannot contain '$x')))
9a68fd7fd8b0505 Masahiro Yamada 2022-07-14  146  
74ee585b7eecd98 Masahiro Yamada 2021-06-02  147  # Remove trailing slashes
74ee585b7eecd98 Masahiro Yamada 2021-06-02  148  ifneq ($(filter %/, $(KBUILD_EXTMOD)),)
74ee585b7eecd98 Masahiro Yamada 2021-06-02  149  KBUILD_EXTMOD := $(shell dirname $(KBUILD_EXTMOD).)
74ee585b7eecd98 Masahiro Yamada 2021-06-02  150  endif
74ee585b7eecd98 Masahiro Yamada 2021-06-02  151  
bcf637f54f6d251 Masahiro Yamada 2021-02-22  152  export KBUILD_EXTMOD
bcf637f54f6d251 Masahiro Yamada 2021-02-22  153  
92ef432f027cffe Masahiro Yamada 2023-11-23  154  ifeq ("$(origin W)", "command line")
92ef432f027cffe Masahiro Yamada 2023-11-23  155    KBUILD_EXTRA_WARN := $(W)
92ef432f027cffe Masahiro Yamada 2023-11-23  156  endif
92ef432f027cffe Masahiro Yamada 2023-11-23  157  
92ef432f027cffe Masahiro Yamada 2023-11-23  158  export KBUILD_EXTRA_WARN
92ef432f027cffe Masahiro Yamada 2023-11-23  159  
25b146c5b8ceecd Masahiro Yamada 2019-03-30  160  # Kbuild will save output files in the current working directory.
25b146c5b8ceecd Masahiro Yamada 2019-03-30  161  # This does not need to match to the root of the kernel source tree.
25b146c5b8ceecd Masahiro Yamada 2019-03-30  162  #
25b146c5b8ceecd Masahiro Yamada 2019-03-30  163  # For example, you can do this:
25b146c5b8ceecd Masahiro Yamada 2019-03-30  164  #
25b146c5b8ceecd Masahiro Yamada 2019-03-30  165  #  cd /dir/to/store/output/files; make -f /dir/to/kernel/source/Makefile
25b146c5b8ceecd Masahiro Yamada 2019-03-30  166  #
25b146c5b8ceecd Masahiro Yamada 2019-03-30  167  # If you want to save output files in a different location, there are
25b146c5b8ceecd Masahiro Yamada 2019-03-30  168  # two syntaxes to specify it.
25b146c5b8ceecd Masahiro Yamada 2019-03-30  169  #
^1da177e4c3f415 Linus Torvalds  2005-04-16  170  # 1) O=
^1da177e4c3f415 Linus Torvalds  2005-04-16  171  # Use "make O=dir/to/store/output/files/"
^1da177e4c3f415 Linus Torvalds  2005-04-16  172  #
^1da177e4c3f415 Linus Torvalds  2005-04-16  173  # 2) Set KBUILD_OUTPUT
25b146c5b8ceecd Masahiro Yamada 2019-03-30  174  # Set the environment variable KBUILD_OUTPUT to point to the output directory.
25b146c5b8ceecd Masahiro Yamada 2019-03-30  175  # export KBUILD_OUTPUT=dir/to/store/output/files/; make
^1da177e4c3f415 Linus Torvalds  2005-04-16  176  #
^1da177e4c3f415 Linus Torvalds  2005-04-16  177  # The O= assignment takes precedence over the KBUILD_OUTPUT environment
^1da177e4c3f415 Linus Torvalds  2005-04-16  178  # variable.
^1da177e4c3f415 Linus Torvalds  2005-04-16  179  
^1da177e4c3f415 Linus Torvalds  2005-04-16  180  ifeq ("$(origin O)", "command line")
^1da177e4c3f415 Linus Torvalds  2005-04-16  181    KBUILD_OUTPUT := $(O)
^1da177e4c3f415 Linus Torvalds  2005-04-16  182  endif
^1da177e4c3f415 Linus Torvalds  2005-04-16  183  
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  184  ifdef KBUILD_EXTMOD
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  185      ifdef KBUILD_OUTPUT
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  186          objtree := $(realpath $(KBUILD_OUTPUT))
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  187          $(if $(objtree),,$(error specified kernel directory "$(KBUILD_OUTPUT)" does not exist))
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  188      else
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  189          objtree := $(abs_srctree)
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  190      endif
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  191      # If Make is invoked from the kernel directory (either kernel
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  192      # source directory or kernel build directory), external modules
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  193      # are built in $(KBUILD_EXTMOD) for backward compatibility,
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  194      # otherwise, built in the current directory.
8cd07cc6c88cab5 Masahiro Yamada 2024-11-10  195      output := $(or $(KBUILD_EXTMOD_OUTPUT),$(if $(filter $(CURDIR),$(objtree) $(abs_srctree)),$(KBUILD_EXTMOD)))
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  196      # KBUILD_EXTMOD might be a relative path. Remember its absolute path before
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  197      # Make changes the working directory.
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  198      srcroot := $(realpath $(KBUILD_EXTMOD))
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  199      $(if $(srcroot),,$(error specified external module directory "$(KBUILD_EXTMOD)" does not exist))
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  200  else
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  201      objtree := .
d17113601909eb4 Masahiro Yamada 2024-11-10  202      output := $(KBUILD_OUTPUT)
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  203  endif
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  204  
13b25489b6f8bd7 Masahiro Yamada 2024-11-10  205  export objtree srcroot
d17113601909eb4 Masahiro Yamada 2024-11-10  206  
d17113601909eb4 Masahiro Yamada 2024-11-10  207  # Do we want to change the working directory?
d17113601909eb4 Masahiro Yamada 2024-11-10  208  ifneq ($(output),)
7beba04eb305393 Masahiro Yamada 2023-12-16  209  # $(realpath ...) gets empty if the path does not exist. Run 'mkdir -p' first.
d17113601909eb4 Masahiro Yamada 2024-11-10  210  $(shell mkdir -p "$(output)")
25b146c5b8ceecd Masahiro Yamada 2019-03-30  211  # $(realpath ...) resolves symlinks
d17113601909eb4 Masahiro Yamada 2024-11-10  212  abs_output := $(realpath $(output))
d17113601909eb4 Masahiro Yamada 2024-11-10  213  $(if $(abs_output),,$(error failed to create output directory "$(output)"))
d17113601909eb4 Masahiro Yamada 2024-11-10  214  endif
25b146c5b8ceecd Masahiro Yamada 2019-03-30  215  
25b146c5b8ceecd Masahiro Yamada 2019-03-30  216  ifneq ($(words $(subst :, ,$(abs_srctree))), 1)
25b146c5b8ceecd Masahiro Yamada 2019-03-30  217  $(error source directory cannot contain spaces or colons)
25b146c5b8ceecd Masahiro Yamada 2019-03-30  218  endif
^1da177e4c3f415 Linus Torvalds  2005-04-16  219  
221cc2d27ddc49b Masahiro Yamada 2019-03-26  220  export sub_make_done := 1
221cc2d27ddc49b Masahiro Yamada 2019-03-26  221  
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  222  endif # sub_make_done
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  223  
5ea172165400e6e Masahiro Yamada 2024-11-10  224  ifeq ($(abs_output),$(CURDIR))
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  225  # Suppress "Entering directory ..." if we are at the final work directory.
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  226  no-print-directory := --no-print-directory
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  227  else
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  228  # Recursion to show "Entering directory ..."
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  229  need-sub-make := 1
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  230  endif
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  231  
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  232  ifeq ($(filter --no-print-directory, $(MAKEFLAGS)),)
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  233  # If --no-print-directory is unset, recurse once again to set it.
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  234  # You may end up recursing into __sub-make twice. This is needed due to the
5fc10e76fa2a96d Masahiro Yamada 2023-06-27 @235  # behavior change in GNU Make 4.4.1.
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  236  need-sub-make := 1
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  237  endif
5fc10e76fa2a96d Masahiro Yamada 2023-06-27  238  

:::::: The code at line 235 was first introduced by commit
:::::: 5fc10e76fa2a96d0207ed4d0cc9d16fb61371f71 kbuild: revive "Entering directory" for Make >= 4.4.1

:::::: TO: Masahiro Yamada <masahiroy@kernel.org>
:::::: CC: Masahiro Yamada <masahiroy@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
