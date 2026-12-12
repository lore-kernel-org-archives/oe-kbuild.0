Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057704;
	b=dj9OEgS9YUEbUeE1oj2nqD92c7t7SV/o/HAMh229GE6auDQuU3ivo5fx4stZdiYS5apE
	 Z4a74AwIpnKDGDXa1XkVTCc2H3x+GGraMMEtOiOcL1Uykq7S41zV5TrFQ5Eg786rjLfel
	 JfFNxMxr6sQNvoDrVdzEvlid5d3xZyQP5m1WfM7TnuFWHGxg39XHFtW2ZMe5/PUnzsaJ7
	 pdE7Ix7wJiuZzezDMc1g8X80sdqYfSac2fKagr0GiIaO8943f3WXDeCMJLL65ZxAGuk2O
	 3SzPd15T+kqgk5JMXMeuSGTeCMJAaoC3u1RLz+vz8iVvPDL3B9pCnHsIkCvJlccAlOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F3BSEoOMTyGfhdaHtwiXF32P9xhVVbsxqkJcn6JUOzo=;
	b=LJoH3USk3fBaKf5toyvpqT0EtdZ+5b6NKNkV6+yKNdAA0RVw+NFbZrolNgoFdUGaVxDR
	 4mymL1XoOmM9tqafmy2DaQcnElW89v5YMMYhVg73d8BppBajCBwliK7+8++ALnjhRWXhW
	 +HPFL3xr4Gs2ffqoIU8JeuGyv7U2ihLMDQm/8s9LeRYFbdwy7mjc2Kxx63RG1yJYdO/nL
	 suzmS3dFgxPiJ2FCwClDBLGfOBV2Fq9Q0C4hQaCi86jnSH6vOVgyr5BFdaVEmVQgWvUKF
	 J7ZEgY45Ogs7pPtRa6CxitjNdYPXab4ol2hzEU6t3bYSFSjYxzQkLuAcyc9279+xs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N5HahjnE;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C514606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 06:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C514606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N5HahjnE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797057703; x=1828593703;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=F3BSEoOMTyGfhdaHtwiXF32P9xhVVbsxqkJcn6JUOzo=;
  b=N5HahjnEqYkfEp3U0kqKbMA2wrY06DpksfSkF1n3bA9rwVgPEH77iOWl
   PDxqeJ2xA8DuuRvgRW/Tsi2Hb0pK51XvpCvINSe3fy1T05SunJuAQDJ/q
   c/UOCk31XaPFeH7IBkKuUgn/W4qsrCkWRf33dAFwyHuatly/KXCbug2Go
   LVgUYaUduaBwb62NyqIaiEMHuhllAq2KlV4F4ta2ILnXSVZp0CZ2tGNzu
   WNyynhsz33/UwMmkFuDH25ecgWLd4h2gVngizrex1SijbRkxExq7J5sR8
   HZFU3iVn5jMKol1+ajtu3AuJesWi3+rmrFbg0Flxipmwm9/r+iXz6sFR/
   w==;
X-CSE-ConnectionGUID: 8qzRnse/QKun2jO/pqXQpA==
X-CSE-MsgGUID: rRKExM4yTcKSsoHvmWDnhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5998211"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5998211"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:41:43 -0800
X-CSE-ConnectionGUID: Ie7EyuhETkOC9n6TDlGaOw==
X-CSE-MsgGUID: LkRWQD1ZSyaDXfiVH0NfZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16132844"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 11 Dec 2026 22:41:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcGnb-0000000027H-1Gy2;
	Sat, 12 Dec 2026 06:41:39 +0000
Date: Sat, 12 Dec 2026 07:40:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: {standard input}: Error: open CFI at the end of file;
 missing .cfi_endproc directive
Message-ID: <20261212073431.bVR98euD-lkp@intel.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Marco Elver <elver@google.com>
CC: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
CC: "Harry Yoo (Oracle)" <harry@kernel.org>

Hi Marco,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   c7e6e95444f8ce006354c276220cbcf1948d086a
commit: 0fc1bd38a19c108395d8338fb034f90c2d3fbe55 slab: improve KMALLOC_PART=
ITION_RANDOM randomness
date:   7 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 7 months ago
config: csky-randconfig-2000-20261212 (https://download.01.org/0day-ci/arch=
ive/20261212/20261212073431.bVR98euD-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261212/20261212073431.bVR98euD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 0fc1bd38a19c ("slab: improve KMALLOC_PARTITION_RANDOM randomness")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212073431.bVR98euD-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/gpu/drm/drm_atomic_uapi.c: In function 'prepare_signaling.constp=
rop':
   drivers/gpu/drm/drm_atomic_uapi.c:1499:1: error: could not split insn
    1499 | }
         | ^
   (insn:TI 228 1618 2934 (set (reg:SI 3 a3 [orig:389 _216 ] [389])
           (xor:SI (reg:SI 2 a2 [orig:390 random_kmalloc_seed ] [390])
               (symbol_ref:SI ("*.LANCHOR1") [flags 0x182]))) "include/linu=
x/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:390 random_kmalloc_seed ] [3=
90])
           (expr_list:REG_EQUAL (xor:SI (mem/c:SI (reg/f:SI 17 l9 [544]) [1=
3 random_kmalloc_seed+0 S4 A32])
                   (symbol_ref:SI ("*.LANCHOR1") [flags 0x182]))
               (nil))))
   during RTL pass: final
   drivers/gpu/drm/drm_atomic_uapi.c:1499:1: internal compiler error: in fi=
nal_scan_insn_1, at final.cc:2823
   0x7f9962062d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/drm" -D KBUI=
LD_BASENAME=3D"drm_atomic_uapi" -D KBUILD_MODNAME=3D"drm" -D __KBUILD_MODNA=
ME=3Ddrm -include include/linux/compiler-version.h -include include/linux/k=
config.h -include include/linux/compiler_types.h -MMD drivers/gpu/drm/.drm_=
atomic_uapi.o.d drivers/gpu/drm/drm_atomic_uapi.c -quiet -dumpdir drivers/g=
pu/drm/ -dumpbase drm_atomic_uapi.c -dumpbase-ext .c -mlittle-endian -mcpu=
=3Dck810 -mfloat-abi=3Dsoft -mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dim=
plicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-type -W=
error=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-ad=
dress -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-protot=
ypes -Wno-main -Wno-type-limits -Wdangling-pointer=3D0 -Wvla-larger-than=3D1=
 -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initializa=
tion -Warray-bounds=3D0 -Wstringop-overflow=3D0 -Walloc-size-larger-than=3D1=
8446744073709551615EiB -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werr=
or=3Dincompatible-pointer-types -Werror=3Ddesignated-init -Wenum-conversion=
 -Wunused-const-variable=3D2 -Wno-maybe-uninitialized -Wno-error=3Dreturn-t=
ype -Wreturn-type -Wundef -Wextra -Wunused -Wno-unused-parameter -Wrestrict=
 -Wsuggest-attribute=3Dformat -Wold-style-definition -Wmissing-include-dirs=
 -Wunused-but-set-variable=3D3 -Wunused-const-variable=3D2 -Wpacked-not-ali=
gned -Wformat-overflow=3D1 -Wstringop-truncation -Wno-missing-field-initial=
izers -Wno-shift-negative-value -Wno-sign-compare -std=3Dgnu11 -fmacro-pref=
ix-map=3D=3D -fshort-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms-e=
xtensions -fno-tree-vectorize -fno-delete-null-pointer-checks -fno-allow-st=
ore-data-races -fno-stack-protector -fomit-frame-pointer -ftrivial-auto-var=
-init=3Dzero -fzero-init-padding-bits=3Dall -fno-stack-clash-protection -fd=
iagnostics-show-context=3D2 -fno-inline-functions-called-once -fstrict-flex=
-arrays=3D3 -fno-strict-overflow -fstack-check=3Dno -fconserve-stack -fno-b=
uiltin-wcslen -funsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/drm_syncobj.c: In function 'drm_syncobj_timeline_signal_=
ioctl':
   drivers/gpu/drm/drm_syncobj.c:1650:1: error: could not split insn
    1650 | }
         | ^
   (insn:TI 964 1507 2859 (set (reg:SI 3 a3 [orig:424 _145 ] [424])
           (xor:SI (reg:SI 2 a2 [orig:425 random_kmalloc_seed ] [425])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR1") [flags 0x18=
2])
                       (const_int 157 [0x9d]))))) "include/linux/slab.h":69=
8:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:425 random_kmalloc_seed ] [4=
25])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/drm_syncobj.c:1650:1: internal compiler error: in final_=
scan_insn_1, at final.cc:2823
   0x7fe661a36d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/drm" -D KBUI=
LD_BASENAME=3D"drm_syncobj" -D KBUILD_MODNAME=3D"drm" -D __KBUILD_MODNAME=
=3Ddrm -include include/linux/compiler-version.h -include include/linux/kco=
nfig.h -include include/linux/compiler_types.h -MMD drivers/gpu/drm/.drm_sy=
ncobj.o.d drivers/gpu/drm/drm_syncobj.c -quiet -dumpdir drivers/gpu/drm/ -d=
umpbase drm_syncobj.c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloa=
t-abi=3Dsoft -mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-function=
-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-=
prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-addr=
ess-of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wno-main =
-Wno-type-limits -Wdangling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-=
sign -Wcast-function-type -Wno-unterminated-string-initialization -Warray-b=
ounds=3D0 -Wstringop-overflow=3D0 -Walloc-size-larger-than=3D18446744073709=
551615EiB -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompat=
ible-pointer-types -Werror=3Ddesignated-init -Wenum-conversion -Wunused-con=
st-variable=3D2 -Wno-maybe-uninitialized -Wno-error=3Dreturn-type -Wreturn-=
type -Wundef -Wextra -Wunused -Wno-unused-parameter -Wrestrict -Wsuggest-at=
tribute=3Dformat -Wold-style-definition -Wmissing-include-dirs -Wunused-but=
-set-variable=3D3 -Wunused-const-variable=3D2 -Wpacked-not-aligned -Wformat=
-overflow=3D1 -Wstringop-truncation -Wno-missing-field-initializers -Wno-sh=
ift-negative-value -Wno-sign-compare -std=3Dgnu11 -fmacro-prefix-map=3D=3D =
-fshort-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms-extensions -fn=
o-tree-vectorize -fno-delete-null-pointer-checks -fno-allow-store-data-race=
s -fno-stack-protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero =
-fzero-init-padding-bits=3Dall -fno-stack-clash-protection -fdiagnostics-sh=
ow-context=3D2 -fno-inline-functions-called-once -fstrict-flex-arrays=3D3 -=
fno-strict-overflow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen=
 -funsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/drm_atomic_helper.c: In function 'drm_atomic_helper_setu=
p_commit':
   drivers/gpu/drm/drm_atomic_helper.c:2621:1: error: could not split insn
    2621 | }
         | ^
   (insn:TI 188 2352 4722 (set (reg:SI 3 a3 [orig:390 _180 ] [390])
           (xor:SI (reg:SI 2 a2 [orig:391 random_kmalloc_seed ] [391])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR1") [flags 0x18=
2])
                       (const_int 4 [0x4]))))) "include/linux/slab.h":698:5=
2 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:391 random_kmalloc_seed ] [3=
91])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/drm_atomic_helper.c:2621:1: internal compiler error: in =
final_scan_insn_1, at final.cc:2823
   0x7f4c19c39d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/drm_kms_help=
er" -D KBUILD_BASENAME=3D"drm_atomic_helper" -D KBUILD_MODNAME=3D"drm_kms_h=
elper" -D __KBUILD_MODNAME=3Ddrm_kms_helper -include include/linux/compiler=
-version.h -include include/linux/kconfig.h -include include/linux/compiler=
_types.h -MMD drivers/gpu/drm/.drm_atomic_helper.o.d drivers/gpu/drm/drm_at=
omic_helper.c -quiet -dumpdir drivers/gpu/drm/ -dumpbase drm_atomic_helper.=
c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -mdiv -=
mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-function-declaration -Werror=
=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-form=
at-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member=
 -Wmissing-declarations -Wmissing-prototypes -Wno-main -Wno-type-limits -Wd=
angling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-function=
-type -Wno-unterminated-string-initialization -Warray-bounds=3D0 -Wstringop=
-overflow=3D0 -Walloc-size-larger-than=3D18446744073709551615EiB -Wimplicit=
-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -=
Werror=3Ddesignated-init -Wenum-conversion -Wunused-const-variable=3D2 -Wno=
-maybe-uninitialized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -Wextra=
 -Wunused -Wno-unused-parameter -Wrestrict -Wsuggest-attribute=3Dformat -Wo=
ld-style-definition -Wmissing-include-dirs -Wunused-but-set-variable=3D3 -W=
unused-const-variable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1 -Wstri=
ngop-truncation -Wno-missing-field-initializers -Wno-shift-negative-value -=
Wno-sign-compare -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fshort-wchar -fno-c=
ommon -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tree-vectorize -fn=
o-delete-null-pointer-checks -fno-allow-store-data-races -fno-stack-protect=
or -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fzero-init-padding-=
bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-context=3D2 -fno-=
inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-strict-overflow =
-fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -funsigned-char -fa=
lign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/drm_gem_atomic_helper.c: In function 'drm_gem_plane_help=
er_prepare_fb':
   drivers/gpu/drm/drm_gem_atomic_helper.c:176:1: error: could not split in=
sn
     176 | }
         | ^
   (insn:TI 337 965 1975 (set (reg:SI 3 a3 [orig:286 _46 ] [286])
           (xor:SI (reg:SI 2 a2 [orig:287 random_kmalloc_seed ] [287])
               (symbol_ref:SI ("*.LANCHOR1") [flags 0x182]))) "include/linu=
x/slab.h":698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:287 random_kmalloc_seed ] [2=
87])
           (expr_list:REG_EQUAL (xor:SI (mem/c:SI (reg/f:SI 9 l5 [327]) [13=
 random_kmalloc_seed+0 S4 A32])
                   (symbol_ref:SI ("*.LANCHOR1") [flags 0x182]))
               (nil))))
   during RTL pass: final
   drivers/gpu/drm/drm_gem_atomic_helper.c:176:1: internal compiler error: =
in final_scan_insn_1, at final.cc:2823
   0x7fb363defd64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/drm_kms_help=
er" -D KBUILD_BASENAME=3D"drm_gem_atomic_helper" -D KBUILD_MODNAME=3D"drm_k=
ms_helper" -D __KBUILD_MODNAME=3Ddrm_kms_helper -include include/linux/comp=
iler-version.h -include include/linux/kconfig.h -include include/linux/comp=
iler_types.h -MMD drivers/gpu/drm/.drm_gem_atomic_helper.o.d drivers/gpu/dr=
m/drm_gem_atomic_helper.c -quiet -dumpdir drivers/gpu/drm/ -dumpbase drm_ge=
m_atomic_helper.c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-ab=
i=3Dsoft -mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prot=
otypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-=
of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wno-main -Wno=
-type-limits -Wdangling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign=
 -Wcast-function-type -Wno-unterminated-string-initialization -Warray-bound=
s=3D0 -Wstringop-overflow=3D0 -Walloc-size-larger-than=3D184467440737095516=
15EiB -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible=
-pointer-types -Werror=3Ddesignated-init -Wenum-conversion -Wunused-const-v=
ariable=3D2 -Wno-maybe-uninitialized -Wno-error=3Dreturn-type -Wreturn-type=
 -Wundef -Wextra -Wunused -Wno-unused-parameter -Wrestrict -Wsuggest-attrib=
ute=3Dformat -Wold-style-definition -Wmissing-include-dirs -Wunused-but-set=
-variable=3D3 -Wunused-const-variable=3D2 -Wpacked-not-aligned -Wformat-ove=
rflow=3D1 -Wstringop-truncation -Wno-missing-field-initializers -Wno-shift-=
negative-value -Wno-sign-compare -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fsh=
ort-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tr=
ee-vectorize -fno-delete-null-pointer-checks -fno-allow-store-data-races -f=
no-stack-protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fze=
ro-init-padding-bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-c=
ontext=3D2 -fno-inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-=
strict-overflow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -fu=
nsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c: In function 'amdgpu_disco=
very_sysfs_ips.isra':
   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:1248:1: error: could not s=
plit insn
    1248 | }
         | ^
   (insn:TI 328 1053 2005 (set (reg:SI 3 a3 [orig:358 _196 ] [358])
           (xor:SI (reg:SI 2 a2 [orig:359 random_kmalloc_seed ] [359])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x18=
2])
                       (const_int 1349 [0x545]))))) "include/linux/slab.h":=
698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:359 random_kmalloc_seed ] [3=
59])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:1248:1: internal compiler =
error: in final_scan_insn_1, at final.cc:2823
   0x7f845ea49d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"amdgpu_discovery" -D KBUILD_MODNAME=3D"amdgpu"=
 -D __KBUILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -in=
clude include/linux/kconfig.h -include include/linux/compiler_types.h -MMD =
drivers/gpu/drm/amd/amdgpu/.amdgpu_discovery.o.d drivers/gpu/drm/amd/amdgpu=
/amdgpu_discovery.c -quiet -dumpdir drivers/gpu/drm/amd/amdgpu/ -dumpbase a=
mdgpu_discovery.c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-ab=
i=3Dsoft -mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-function-dec=
laration -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prot=
otypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-=
of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wno-main -Wno=
-type-limits -Wdangling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign=
 -Wcast-function-type -Wno-unterminated-string-initialization -Warray-bound=
s=3D0 -Wstringop-overflow=3D0 -Walloc-size-larger-than=3D184467440737095516=
15EiB -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible=
-pointer-types -Werror=3Ddesignated-init -Wenum-conversion -Wunused-const-v=
ariable=3D2 -Wno-maybe-uninitialized -Wno-error=3Dreturn-type -Wreturn-type=
 -Wundef -Wextra -Wunused -Wno-unused-parameter -Wrestrict -Wsuggest-attrib=
ute=3Dformat -Wold-style-definition -Wmissing-include-dirs -Wunused-but-set=
-variable=3D3 -Wunused-const-variable=3D2 -Wpacked-not-aligned -Wformat-ove=
rflow=3D1 -Wstringop-truncation -Wno-missing-field-initializers -Wno-shift-=
negative-value -Wno-sign-compare -Wno-override-init -std=3Dgnu11 -fmacro-pr=
efix-map=3D=3D -fshort-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms=
-extensions -fno-tree-vectorize -fno-delete-null-pointer-checks -fno-allow-=
store-data-races -fno-stack-protector -fomit-frame-pointer -ftrivial-auto-v=
ar-init=3Dzero -fzero-init-padding-bits=3Dall -fno-stack-clash-protection -=
fdiagnostics-show-context=3D2 -fno-inline-functions-called-once -fstrict-fl=
ex-arrays=3D3 -fno-strict-overflow -fstack-check=3Dno -fconserve-stack -fno=
-builtin-wcslen -funsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/../pm/amdgpu_pm.c: In function 'amdgpu_od_set=
_init':
   drivers/gpu/drm/amd/amdgpu/../pm/amdgpu_pm.c:4712:1: error: could not sp=
lit insn
    4712 | }
         | ^
   (insn:TI 1513 2049 3922 (set (reg:SI 3 a3 [orig:552 _409 ] [552])
           (xor:SI (reg:SI 2 a2 [orig:553 random_kmalloc_seed ] [553])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR2") [flags 0x18=
2])
                       (const_int 33 [0x21]))))) "include/linux/slab.h":698=
:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:553 random_kmalloc_seed ] [5=
53])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/../pm/amdgpu_pm.c:4712:1: internal compiler e=
rror: in final_scan_insn_1, at final.cc:2823
   0x7f2c7b22bd64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"amdgpu_pm" -D KBUILD_MODNAME=3D"amdgpu" -D __K=
BUILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include i=
nclude/linux/kconfig.h -include include/linux/compiler_types.h -MMD drivers=
/gpu/drm/amd/amdgpu/../pm/.amdgpu_pm.o.d drivers/gpu/drm/amd/amdgpu/../pm/a=
mdgpu_pm.c -quiet -dumpdir drivers/gpu/drm/amd/amdgpu/../pm/ -dumpbase amdg=
pu_pm.c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -=
mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-function-declaration -=
Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wn=
o-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-=
member -Wmissing-declarations -Wmissing-prototypes -Wno-main -Wno-type-limi=
ts -Wdangling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-fu=
nction-type -Wno-unterminated-string-initialization -Warray-bounds=3D0 -Wst=
ringop-overflow=3D0 -Walloc-size-larger-than=3D18446744073709551615EiB -Wim=
plicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-t=
ypes -Werror=3Ddesignated-init -Wenum-conversion -Wunused-const-variable=3D2=
 -Wno-maybe-uninitialized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -W=
extra -Wunused -Wno-unused-parameter -Wrestrict -Wsuggest-attribute=3Dforma=
t -Wold-style-definition -Wmissing-include-dirs -Wunused-but-set-variable=
=3D3 -Wunused-const-variable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1=
 -Wstringop-truncation -Wno-missing-field-initializers -Wno-shift-negative-=
value -Wno-sign-compare -Wno-override-init -std=3Dgnu11 -fmacro-prefix-map=
=3D=3D -fshort-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms-extensi=
ons -fno-tree-vectorize -fno-delete-null-pointer-checks -fno-allow-store-da=
ta-races -fno-stack-protector -fomit-frame-pointer -ftrivial-auto-var-init=
=3Dzero -fzero-init-padding-bits=3Dall -fno-stack-clash-protection -fdiagno=
stics-show-context=3D2 -fno-inline-functions-called-once -fstrict-flex-arra=
ys=3D3 -fno-strict-overflow -fstack-check=3Dno -fconserve-stack -fno-builti=
n-wcslen -funsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/../pm/legacy-dpm/si_dpm.c: In function 'si_pa=
rse_power_table':
   drivers/gpu/drm/amd/amdgpu/../pm/legacy-dpm/si_dpm.c:7399:1: error: coul=
d not split insn
    7399 | }
         | ^
   (insn:TI 585 1148 1986 (set (reg:SI 3 a3 [orig:459 _249 ] [459])
           (xor:SI (reg:SI 2 a2 [orig:460 random_kmalloc_seed ] [460])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR5") [flags 0x18=
2])
                       (const_int 2485 [0x9b5]))))) "include/linux/slab.h":=
698:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:460 random_kmalloc_seed ] [4=
60])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/../pm/legacy-dpm/si_dpm.c:7399:1: internal co=
mpiler error: in final_scan_insn_1, at final.cc:2823
   0x7fd23a1b7d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"si_dpm" -D KBUILD_MODNAME=3D"amdgpu" -D __KBUI=
LD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include incl=
ude/linux/kconfig.h -include include/linux/compiler_types.h -MMD drivers/gp=
u/drm/amd/amdgpu/../pm/legacy-dpm/.si_dpm.o.d drivers/gpu/drm/amd/amdgpu/..=
/pm/legacy-dpm/si_dpm.c -quiet -dumpdir drivers/gpu/drm/amd/amdgpu/../pm/le=
gacy-dpm/ -dumpbase si_dpm.c -dumpbase-ext .c -mlittle-endian -mcpu=3Dck810=
 -mfloat-abi=3Dsoft -mdiv -mno-stack-size -g -O2 -Wall -Werror=3Dimplicit-f=
unction-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Ds=
trict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wn=
o-address-of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wno=
-main -Wno-type-limits -Wdangling-pointer=3D0 -Wvla-larger-than=3D1 -Wno-po=
inter-sign -Wcast-function-type -Wno-unterminated-string-initialization -Wa=
rray-bounds=3D0 -Wstringop-overflow=3D0 -Walloc-size-larger-than=3D18446744=
073709551615EiB -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Din=
compatible-pointer-types -Werror=3Ddesignated-init -Wenum-conversion -Wunus=
ed-const-variable=3D2 -Wno-maybe-uninitialized -Wno-error=3Dreturn-type -Wr=
eturn-type -Wundef -Wextra -Wunused -Wno-unused-parameter -Wrestrict -Wsugg=
est-attribute=3Dformat -Wold-style-definition -Wmissing-include-dirs -Wunus=
ed-but-set-variable=3D3 -Wunused-const-variable=3D2 -Wpacked-not-aligned -W=
format-overflow=3D1 -Wstringop-truncation -Wno-missing-field-initializers -=
Wno-shift-negative-value -Wno-sign-compare -Wno-override-init -std=3Dgnu11 =
-fmacro-prefix-map=3D=3D -fshort-wchar -fno-common -fno-PIE -fno-strict-ali=
asing -fms-extensions -fno-tree-vectorize -fno-delete-null-pointer-checks -=
fno-allow-store-data-races -fno-stack-protector -fomit-frame-pointer -ftriv=
ial-auto-var-init=3Dzero -fzero-init-padding-bits=3Dall -fno-stack-clash-pr=
otection -fdiagnostics-show-context=3D2 -fno-inline-functions-called-once -=
fstrict-flex-arrays=3D3 -fno-strict-overflow -fstack-check=3Dno -fconserve-=
stack -fno-builtin-wcslen -funsigned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/dce_v8_0.c: In function 'dce_v8_0_sw_init':
   drivers/gpu/drm/amd/amdgpu/dce_v8_0.c:2772:1: error: could not split insn
    2772 | }
         | ^
   (insn:TI 334 969 1616 (set (reg:SI 3 a3 [orig:342 _107 ] [342])
           (xor:SI (reg:SI 2 a2 [orig:343 random_kmalloc_seed ] [343])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x18=
2])
                       (const_int 704 [0x2c0]))))) "include/linux/slab.h":6=
98:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:343 random_kmalloc_seed ] [3=
43])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/dce_v8_0.c:2772:1: internal compiler error: i=
n final_scan_insn_1, at final.cc:2823
   0x7fdaca021d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"dce_v8_0" -D KBUILD_MODNAME=3D"amdgpu" -D __KB=
UILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include in=
clude/linux/kconfig.h -include include/linux/compiler_types.h -MMD drivers/=
gpu/drm/amd/amdgpu/.dce_v8_0.o.d drivers/gpu/drm/amd/amdgpu/dce_v8_0.c -qui=
et -dumpdir drivers/gpu/drm/amd/amdgpu/ -dumpbase dce_v8_0.c -dumpbase-ext =
.c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -mdiv -mno-stack-size -=
g -O2 -Wall -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int =
-Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-security -Wno=
-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-decla=
rations -Wmissing-prototypes -Wno-main -Wno-type-limits -Wdangling-pointer=
=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-function-type -Wno-unte=
rminated-string-initialization -Warray-bounds=3D0 -Wstringop-overflow=3D0 -=
Walloc-size-larger-than=3D18446744073709551615EiB -Wimplicit-fallthrough=3D5=
 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Werror=3Ddesigna=
ted-init -Wenum-conversion -Wunused-const-variable=3D2 -Wno-maybe-uninitial=
ized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -Wextra -Wunused -Wno-u=
nused-parameter -Wrestrict -Wsuggest-attribute=3Dformat -Wold-style-definit=
ion -Wmissing-include-dirs -Wunused-but-set-variable=3D3 -Wunused-const-var=
iable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1 -Wstringop-truncation =
-Wno-missing-field-initializers -Wno-shift-negative-value -Wno-sign-compare=
 -Wno-override-init -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fshort-wchar -fn=
o-common -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tree-vectorize =
-fno-delete-null-pointer-checks -fno-allow-store-data-races -fno-stack-prot=
ector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fzero-init-paddi=
ng-bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-context=3D2 -f=
no-inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-strict-overfl=
ow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -funsigned-char =
-falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/dce_v10_0.c: In function 'dce_v10_0_sw_init':
   drivers/gpu/drm/amd/amdgpu/dce_v10_0.c:2853:1: error: could not split in=
sn
    2853 | }
         | ^
   (insn:TI 324 879 1519 (set (reg:SI 3 a3 [orig:335 _105 ] [335])
           (xor:SI (reg:SI 2 a2 [orig:336 random_kmalloc_seed ] [336])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR0") [flags 0x18=
2])
                       (const_int 708 [0x2c4]))))) "include/linux/slab.h":6=
98:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:336 random_kmalloc_seed ] [3=
36])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/dce_v10_0.c:2853:1: internal compiler error: =
in final_scan_insn_1, at final.cc:2823
   0x7f5becb63d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"dce_v10_0" -D KBUILD_MODNAME=3D"amdgpu" -D __K=
BUILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include i=
nclude/linux/kconfig.h -include include/linux/compiler_types.h -MMD drivers=
/gpu/drm/amd/amdgpu/.dce_v10_0.o.d drivers/gpu/drm/amd/amdgpu/dce_v10_0.c -=
quiet -dumpdir drivers/gpu/drm/amd/amdgpu/ -dumpbase dce_v10_0.c -dumpbase-=
ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -mdiv -mno-stack-si=
ze -g -O2 -Wall -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-=
int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-security =
-Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-d=
eclarations -Wmissing-prototypes -Wno-main -Wno-type-limits -Wdangling-poin=
ter=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-function-type -Wno-u=
nterminated-string-initialization -Warray-bounds=3D0 -Wstringop-overflow=3D0=
 -Walloc-size-larger-than=3D18446744073709551615EiB -Wimplicit-fallthrough=
=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Werror=3Ddes=
ignated-init -Wenum-conversion -Wunused-const-variable=3D2 -Wno-maybe-unini=
tialized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -Wextra -Wunused -W=
no-unused-parameter -Wrestrict -Wsuggest-attribute=3Dformat -Wold-style-def=
inition -Wmissing-include-dirs -Wunused-but-set-variable=3D3 -Wunused-const=
-variable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1 -Wstringop-truncat=
ion -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-sign-com=
pare -Wno-override-init -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fshort-wchar=
 -fno-common -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tree-vector=
ize -fno-delete-null-pointer-checks -fno-allow-store-data-races -fno-stack-=
protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fzero-init-p=
adding-bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-context=3D2=
 -fno-inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-strict-ove=
rflow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -funsigned-ch=
ar -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c: In function 'amdgpu_cs_p2_syncob=
j_timeline_signal.isra':
   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c:578:1: error: could not split insn
     578 | }
         | ^
   (insn:TI 308 626 1326 (set (reg:SI 0 a0 [orig:296 _62 ] [296])
           (xor:SI (reg:SI 3 a3 [orig:297 random_kmalloc_seed ] [297])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR1") [flags 0x18=
2])
                       (const_int 2 [0x2]))))) "include/linux/slab.h":698:5=
2 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 3 a3 [orig:297 random_kmalloc_seed ] [2=
97])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c:578:1: internal compiler error: i=
n final_scan_insn_1, at final.cc:2823
   0x7f177dd5bd64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"amdgpu_cs" -D KBUILD_MODNAME=3D"amdgpu" -D __K=
BUILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include i=
nclude/linux/kconfig.h -include include/linux/compiler_types.h -MMD drivers=
/gpu/drm/amd/amdgpu/.amdgpu_cs.o.d drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c -=
quiet -dumpdir drivers/gpu/drm/amd/amdgpu/ -dumpbase amdgpu_cs.c -dumpbase-=
ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -mdiv -mno-stack-si=
ze -g -O2 -Wall -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-=
int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-security =
-Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-d=
eclarations -Wmissing-prototypes -Wno-main -Wno-type-limits -Wdangling-poin=
ter=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-function-type -Wno-u=
nterminated-string-initialization -Warray-bounds=3D0 -Wstringop-overflow=3D0=
 -Walloc-size-larger-than=3D18446744073709551615EiB -Wimplicit-fallthrough=
=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Werror=3Ddes=
ignated-init -Wenum-conversion -Wunused-const-variable=3D2 -Wno-maybe-unini=
tialized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -Wextra -Wunused -W=
no-unused-parameter -Wrestrict -Wsuggest-attribute=3Dformat -Wold-style-def=
inition -Wmissing-include-dirs -Wunused-but-set-variable=3D3 -Wunused-const=
-variable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1 -Wstringop-truncat=
ion -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-sign-com=
pare -Wno-override-init -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fshort-wchar=
 -fno-common -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tree-vector=
ize -fno-delete-null-pointer-checks -fno-allow-store-data-races -fno-stack-=
protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fzero-init-p=
adding-bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-context=3D2=
 -fno-inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-strict-ove=
rflow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -funsigned-ch=
ar -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
--
   drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c: In function 'amdgpu_ras_add_cri=
tical_region':
   drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c:5725:1: error: could not split i=
nsn
    5725 | }
         | ^
   (insn:TI 229 596 1165 (set (reg:SI 3 a3 [orig:275 _78 ] [275])
           (xor:SI (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [276])
               (const:SI (plus:SI (symbol_ref:SI ("*.LANCHOR1") [flags 0x18=
2])
                       (const_int 536 [0x218]))))) "include/linux/slab.h":6=
98:52 288 {cskyv2_xorsi3}
        (expr_list:REG_DEAD (reg:SI 2 a2 [orig:276 random_kmalloc_seed ] [2=
76])
           (nil)))
   during RTL pass: final
   drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c:5725:1: internal compiler error:=
 in final_scan_insn_1, at final.cc:2823
   0x7fa0a70c2d64 __libc_start_main
   	???:0
   ../lib/gcc/csky-linux/16.2.0/ -D __KERNEL__ -D KBUILD_EXTRA_WARN1 -D CSK=
YCPU_DEF_NAME=3D"ck810ft" -D KBUILD_MODFILE=3D"drivers/gpu/drm/amd/amdgpu/a=
mdgpu" -D KBUILD_BASENAME=3D"amdgpu_ras" -D KBUILD_MODNAME=3D"amdgpu" -D __=
KBUILD_MODNAME=3Damdgpu -include include/linux/compiler-version.h -include =
include/linux/kconfig.h -include include/linux/compiler_types.h -MMD driver=
s/gpu/drm/amd/amdgpu/.amdgpu_ras.o.d drivers/gpu/drm/amd/amdgpu/amdgpu_ras.=
c -quiet -dumpdir drivers/gpu/drm/amd/amdgpu/ -dumpbase amdgpu_ras.c -dumpb=
ase-ext .c -mlittle-endian -mcpu=3Dck810 -mfloat-abi=3Dsoft -mdiv -mno-stac=
k-size -g -O2 -Wall -Werror=3Dimplicit-function-declaration -Werror=3Dimpli=
cit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-secur=
ity -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissi=
ng-declarations -Wmissing-prototypes -Wno-main -Wno-type-limits -Wdangling-=
pointer=3D0 -Wvla-larger-than=3D1 -Wno-pointer-sign -Wcast-function-type -W=
no-unterminated-string-initialization -Warray-bounds=3D0 -Wstringop-overflo=
w=3D0 -Walloc-size-larger-than=3D18446744073709551615EiB -Wimplicit-fallthr=
ough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Werror=
=3Ddesignated-init -Wenum-conversion -Wunused-const-variable=3D2 -Wno-maybe=
-uninitialized -Wno-error=3Dreturn-type -Wreturn-type -Wundef -Wextra -Wunu=
sed -Wno-unused-parameter -Wrestrict -Wsuggest-attribute=3Dformat -Wold-sty=
le-definition -Wmissing-include-dirs -Wunused-but-set-variable=3D3 -Wunused=
-const-variable=3D2 -Wpacked-not-aligned -Wformat-overflow=3D1 -Wstringop-t=
runcation -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-si=
gn-compare -Wno-override-init -std=3Dgnu11 -fmacro-prefix-map=3D=3D -fshort=
-wchar -fno-common -fno-PIE -fno-strict-aliasing -fms-extensions -fno-tree-=
vectorize -fno-delete-null-pointer-checks -fno-allow-store-data-races -fno-=
stack-protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero -fzero-=
init-padding-bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-cont=
ext=3D2 -fno-inline-functions-called-once -fstrict-flex-arrays=3D3 -fno-str=
ict-overflow -fstack-check=3Dno -fconserve-stack -fno-builtin-wcslen -funsi=
gned-char -falign-functions=3D64 -o -
   Please submit a full bug report, with preprocessed source (by using -fre=
port-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
>> {standard input}: Error: open CFI at the end of file; missing .cfi_endpr=
oc directive
..

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
