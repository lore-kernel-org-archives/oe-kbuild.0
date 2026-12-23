Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066903;
	b=FZVsCmfOUP30nInQzmkwwxNrgM+VZIwHZWSG3SIaCDYFGj2SittRqd4m1MP65AsU/Yqw
	 9cBO04h8WvQOsVUbGVcnQH+nSV0CpehJ7XMH+IK20dIJ8YZWocZ6r0VFNaJ9Ikr2xtxqm
	 UN9/nAnWnCyYEpyouKoL2PK6YuS34trAo8PM7JsY1BNqdml0Setrgy2V+cxMHY6BgjR13
	 M5VlXtdMivdYnmCTVxFu982QAzNvbusCiFi0//phpvglFH/ZGPA3QzY/fqaJPfD1yZ5bL
	 mqtYZ2GZP61N+Nur9gWcFErMtxmHRO0x4tW9q5QkU9Ah78dx+mTnwS2DN8vj4FCKcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066903;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yM5josS5ijPaVxfCnVkNWlIomhACbaqqG6dcS38Q9nE=;
	b=xsUgh8c+WaNWOkJ0JsQkcwHTJWh6ceEgKBfxF9XrL79DCo4/VfQFwCL43SrKt6VF118t
	 SnFcBzz7lhLQmG0YC82DklvIgNnO6TDpUpMi/L7EbBwkotrnGjTdzECU6QG5ZB7ol1fBV
	 4HXq4F4ThxquDB3c6E1eHki3pyYr/ur8WiOvY2KQREyf3z51wXhYXQBUEPli1Y649MVtl
	 pFbuQ9mqID0W6ALgDGmqcXeNcOjZGFa1UYNKznx47NGYJfHc3ZuUtv8BfyFtVJJa2B4ib
	 e7hUmcTuUL+Mzk5kN8jIFSgwCOvvF2CiWKwHUdH66B5VuagctmE/tHaj/BxQ8/qUEew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TK5mShks;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A49606A333
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 23:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TK5mShks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798066903; x=1829602903;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=yM5josS5ijPaVxfCnVkNWlIomhACbaqqG6dcS38Q9nE=;
  b=TK5mShksaAPXwL4CPfyT4BMXzhrWEE41NoxGEFprTsyZjuV1MXQ+qMFr
   akMbUY5b0F15eRpdQEvi4ENoYjqWo20qZ56N07BfRGd+wCInFoSGOfjss
   7LNao5aHsJIC3OYkFM9EMWyuhSuMYYTINBJ8M+MG/tOlLEY4kzBqzDJkU
   0C6gSoMyTz8lAHBm5+6rt/TbPaAu8MmLuOyhL/MJtbkUlqVzdvNGEgZHz
   RUBTOHD6kkV2ejkOwx7nhH/Em2wo5vgRyXF/Xy+LIzZvCL1Y42wY76Y8I
   A/Yw8Km103irGTekrKO/mCxaYyrq8Fdl+KNABkPjNAqnDK2Kn5zNY+n0+
   A==;
X-CSE-ConnectionGUID: ByXWJXOaQqe6PbxrGtao4A==
X-CSE-MsgGUID: RtTThBm0Sv2YOTGFxTgC8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7209154"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7209154"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:01:42 -0800
X-CSE-ConnectionGUID: D/u44s9JRriRSYFJfkPiuw==
X-CSE-MsgGUID: liwgOFFFREqDsZH4ADslqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21327696"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 23 Dec 2026 15:01:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgVL1-000000001WF-0sHj;
	Wed, 23 Dec 2026 23:01:39 +0000
Date: Thu, 24 Dec 2026 00:00:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Makefile:14: excluding xskxceiver, bpftool not installed or
 not working
Message-ID: <20261223235233.4YPGFwt9-lkp@intel.com>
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
head:   86d355d34e65da9a2d131bbebaa247b6b049823a
commit: e8f9d82379881461fe2d7d181f633009970bdb81 selftests: xsk: move the A=
F_XDP test suite to selftests/net
date:   6 weeks ago
:::::: branch date: 3 hours ago
:::::: commit date: 6 weeks ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261=
223/20261223235233.4YPGFwt9-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261223/20261223235233.4YPGFwt9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: e8f9d8237988 ("selftests: xsk: move the AF_XDP test suite to selft=
ests/net")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223235233.4YPGFwt9-lkp@intel.com/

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
/fuse_readdir_cache_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/test_syncfs] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/fusectl_test] Error 1
   make[1]: *** [../../lib.mk:226: tools/testing/selftests/filesystems/fuse=
/write_extend_eof_test] Error 1
   make[1]: Target 'all' not remade because of errors.
   make[1]: *** [Makefile:117: tools/testing/selftests/hid/host-tools/sbin/=
bpftool] Error 2
   make[1]: Target 'all' not remade because of errors.
   make[1]: *** No targets.  Stop.
   Makefile:60: warning: overriding recipe for target 'emit_tests'
   ../lib.mk:183: warning: ignoring old recipe for target 'emit_tests'
   make[1]: *** No targets.  Stop.
   make[1]: *** [../lib.mk:225: tools/testing/selftests/proc/proc-loadavg-0=
01] Error 1
   make[1]: *** [../lib.mk:226: tools/testing/selftests/proc/proc-tid0] Err=
or 1
   make[1]: *** [../lib.mk:225: tools/testing/selftests/proc/setns-dcache] =
Error 1
   make[1]: *** [../lib.mk:225: tools/testing/selftests/proc/proc-pid-vm] E=
rror 1
   make[1]: *** [../lib.mk:225: tools/testing/selftests/proc/setns-sysvipc]=
 Error 1
   make[1]: *** [../lib.mk:225: tools/testing/selftests/proc/thread-self] E=
rror 1
   make[1]: Target 'all' not remade because of errors.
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
   make[1]: *** [Makefile:67: tools/testing/selftests/rseq/param_test_mm_ci=
d_compare_twice] Error 1
   make[1]: Target 'all' not remade because of errors.
>> Makefile:14: excluding xskxceiver, bpftool not installed or not working


vim +14 Makefile

^1da177e4c3f41 Linus Torvalds  2005-04-16  13 =20
5f99665ee8f433 Masahiro Yamada 2024-07-04 @14  ifeq ($(filter output-sync,$=
(.FEATURES)),)
5f99665ee8f433 Masahiro Yamada 2024-07-04  15  $(error GNU Make >=3D 4.0 is=
 required. Your Make version is $(MAKE_VERSION))
87d599fc3955e5 Masahiro Yamada 2022-12-13  16  endif
87d599fc3955e5 Masahiro Yamada 2022-12-13  17 =20

:::::: The code at line 14 was first introduced by commit
:::::: 5f99665ee8f4335f334a5292b6d5b41a577fc2c0 kbuild: raise the minimum G=
NU Make requirement to 4.0

:::::: TO: Masahiro Yamada <masahiroy@kernel.org>
:::::: CC: Masahiro Yamada <masahiroy@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
