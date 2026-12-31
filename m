Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691514;
	b=mNh+GVidcdELPXZpdmgBrDPvTCppEVwd+mAcRstipteZXm56nLU8h2/Wu3mry9FXIb2K
	 7e9S7iHdAb/Q/gcWyBkW3a0IRHpUnUMln0kqjDiog29EO0etOUJj1k3p7FdvdX5EtDVex
	 tUHXht1m8N0V23WElIwwjQnZlVOgJHChp/ufyS3rwLs6C+VCdSGq+W0rDHHG8fq3nDkva
	 CIzsWZkB3uaKaVSgjb+lF0IaQ8S3pghBAN0WtRgi9d2hHfkWZMWP3PskPKoEH/Ir/ndUM
	 d5cmijEhFt/JRKRQSAKzWJlP9nqV1CLSubSb7wjwkwPZ/VgRUciWtEm8FwhP98gMfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q3ew/4LeBC7X4niLhnnRVFX9sM5ZRiN1AP39Ove5Qas=;
	b=c4ts4pjk1m7hvndSvXG+PY6J7OoGx/j0TH6T2HLudTzqBAjy6dSw3eKITXwHJ/yTEjTS
	 CdgYx8plTy9l7C3vEC2p0fFNS18Le0mPaY8GTnlu+j1mb2cZLerUYR6w5K43TMy5Y/dCp
	 UXaLeDvHYMTy+ATKoDaBsUj8HEk51h4k1jufxBrRdlrQxBV4rcA7D02EoSrRyYCKfbng4
	 CYuJR+NFoPjz8leEsPey/k3mfEykQNgI51aY5ir2ufdUDWKAvaUOB3vuYUMn9FUjG2Zh5
	 NNTGazt+FHoY1ILDCLfgU+cjOWUnK1KulSqqh1PjqRRDyv/3f9MRvyNE3aHDGAYwxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gl72JkRC;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C23B606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 04:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C23B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gl72JkRC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798691513; x=1830227513;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=q3ew/4LeBC7X4niLhnnRVFX9sM5ZRiN1AP39Ove5Qas=;
  b=Gl72JkRCYZGTbYXra4cY27CmvcqbvJ8aVAyPtHkzlNAJR4Xf2M1aDQ4v
   nB8FD3wOVOR24iYH7WCqu73vUQwxcJqUbvi1XAvcZGGMs9QZPyQwT4VKe
   TOxYYHk2vKBQjrRww6CB4GYvKN9Y/9jUSbp4nxBqR6tkLcT4KvZp4Rvr+
   VDLZRm6Cc76fmFLYLEuIBmCwJ3CrBxEMVTJhv7k637cECwrEMohYqHhG+
   BSeShCvpRQmarjjlgh9Cak7BiHBykEbOPdgCTuEjbHz9vA+oc4OHWF9Fs
   okUo9rFlvLhxt20kVCBfFNdCNOyUx8ZW4iZELVwlww1MF73kNCtLi/Lmh
   A==;
X-CSE-ConnectionGUID: iBw4grkKSrKyJap6FzLdmw==
X-CSE-MsgGUID: qCSnV1zlS26SrsFcGUkacQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7574415"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7574415"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 20:31:52 -0800
X-CSE-ConnectionGUID: qQnwrhfBTiy+UQu50Z3NCA==
X-CSE-MsgGUID: 7AOPzMh5QoCAYQ+7Xak14g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20486192"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 30 Dec 2026 20:31:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj7pN-000000000Gh-1RNn;
	Thu, 31 Dec 2026 04:31:49 +0000
Date: Thu, 31 Dec 2026 05:31:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:14: excluding xskxceiver, bpftool not installed or
 not working
Message-ID: <20261231052942.qW5YrJ19-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: "Bj=C3=B6rn T=C3=B6pel" <bjorn@kernel.org>

Hi Maciej,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: e8f9d82379881461fe2d7d181f633009970bdb81 selftests: xsk: move the A=
F_XDP test suite to selftests/net
date:   7 weeks ago
:::::: branch date: 27 hours ago
:::::: commit date: 7 weeks ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261=
231/20261231052942.qW5YrJ19-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261231/20261231052942.qW5YrJ19-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: e8f9d8237988 ("selftests: xsk: move the AF_XDP test suite to selft=
ests/net")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231052942.qW5YrJ19-lkp@intel.com/

All errors (new ones prefixed by >>):

   Makefile:70: exec selftests: skipping binfmt_misc_bpf, needs clang, bpft=
ool, vmlinux BTF and libbpf
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fuse_symlink_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fuse_mnt] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fuse_acl_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/test_syncfs] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fuse_readdir_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fusectl_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/write_extend_eof_test] Error 1
   make[1]: Target 'all' not remade because of errors.
   make[1]: *** [Makefile:117: tools/testing/selftests/hid/tools/sbin/bpfto=
ol] Error 2
   make[1]: Target 'all' not remade because of errors.
   Makefile:60: warning: overriding recipe for target 'emit_tests'
   ../lib.mk:183: warning: ignoring old recipe for target 'emit_tests'
   make[1]: Circular tools/testing/selftests/rseq/param_test <- tools/testi=
ng/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_compare_twice =
<- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_compare_twice =
<- tools/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tool=
s/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tool=
s/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid <- tool=
s/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare=
_twice <- tools/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare=
_twice <- tools/testing/selftests/rseq/param_test_compare_twice dependency =
dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare=
_twice <- tools/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/param_test_mm_cid_compare=
_twice <- tools/testing/selftests/rseq/param_test_mm_cid_compare_twice depe=
ndency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- to=
ols/testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- to=
ols/testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- to=
ols/testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- to=
ols/testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropp=
ed.
   make[1]: Circular tools/testing/selftests/rseq/syscall_errors_test <- to=
ols/testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/legacy_check <- tools/tes=
ting/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/slice_test <- tools/testi=
ng/selftests/rseq/slice_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/param_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/param_test_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/param_test_mm_cid dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/param_test_mm_cid_compare_twice dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/syscall_errors_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/legacy_check dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/slice_test dependency dropped.
   make[1]: Circular tools/testing/selftests/rseq/check_optimized <- tools/=
testing/selftests/rseq/check_optimized dependency dropped.
>> Makefile:14: excluding xskxceiver, bpftool not installed or not working


vim +14 Makefile

^1da177e4c3f415 Linus Torvalds  2005-04-16  13 =20
5f99665ee8f4335 Masahiro Yamada 2024-07-04 @14  ifeq ($(filter output-sync,=
$(.FEATURES)),)
5f99665ee8f4335 Masahiro Yamada 2024-07-04  15  $(error GNU Make >=3D 4.0 i=
s required. Your Make version is $(MAKE_VERSION))
87d599fc3955e59 Masahiro Yamada 2022-12-13  16  endif
87d599fc3955e59 Masahiro Yamada 2022-12-13  17 =20

:::::: The code at line 14 was first introduced by commit
:::::: 5f99665ee8f4335f334a5292b6d5b41a577fc2c0 kbuild: raise the minimum G=
NU Make requirement to 4.0

:::::: TO: Masahiro Yamada <masahiroy@kernel.org>
:::::: CC: Masahiro Yamada <masahiroy@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
