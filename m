Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193788;
	b=1aTGjc9meGSJy6CBieaXSYyCXvyF2IGDdr6ZaDpJnXu3iD1WZs1RoRvMHEVbGBuu0lsw
	 NEaN17GVlUdwRfIC3qcwsYX7/m+2tkqlGXyFDjJ9z7T7Q92Pfi4iem37BsmrehlESLB6B
	 ddzAyNTjEpmocJ5v7ck0Gg0zrVZPOTfXqf67U+c57QKhf/qYCFk7XJOv4fDyCei04GGNZ
	 5xA/2cW5rNObAjwsUKpu+ziCphCFQpcqWxv4x70ZUsiE+NH6ALB6h0LykVNL91TckGvH1
	 /87mjLLZJkAGuJnOiCq4feixba16Y0fxs8YGGhIHrXFtTUGWCePFJw8Spzwg8OWUo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D1JovW2So8zb19jIdE4OKxbnvBY2IcooVeSFB1W25kU=;
	b=1Oz3pL7Naqd0EphY3i3GEmypGFJq8/lhFP7Z8sJNn5NenLlnrAQ6AP95NFQVB8BeleYe
	 VJc+ENFCylDF2ejPgVLp7E7YBSpfec9nrppiupY/dMUUrVVGxYIWXIS6W9YEVWSbOd2bR
	 OytbviBNI9cxDHZHWw/59GuQc1dyLqnOt+WJFD9UGP4JRYzoaoZ2SXDPMEMCrCbUEiN2i
	 TzLF2zSmiCaL3z7TOOFdgsyf/R1etqzA74bX2+Wzr/cgCCVsGG0amrwgA2FxB/ey2Rbf5
	 u5xxpsG1ekQRWZMkQ+uf+IR+r0DEhqjjFGU0xkh4dZY8cyd6NZejeav1b8BSYJHaFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UwGHdkdv;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E191E606A327
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 20:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E191E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UwGHdkdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797193787; x=1828729787;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=D1JovW2So8zb19jIdE4OKxbnvBY2IcooVeSFB1W25kU=;
  b=UwGHdkdvD2eLVOFRWfo8FFYQv+tAOPiRttGpHpwG7//Bj1zoL9HRlpXj
   j5/3sFtIKY3cNVdDFAAG3Wwz8cotCghbJoM8IXpZab2s4t2+CenM33LdO
   Ngn/G1hXH1SnnUdXw3evgCK4YA8xbrAUwVrRrrXEZ/ycWq4C9SYUWFt+/
   fqkRspJAmaMloTnsoGMXvKraGefSA9blHYr2++Ukuq5SnITl5SwDa8rLz
   dtng5FFJWwKWdc/rfAgTmqdffI0pylYvkjIvRUSt2Guu5nD+0Rhl1KG7G
   AFzsiLLYtNUnTTIE8TTUMqz7kRf061RLnvG4tqe5yNrpgnoL9oBQXJDSn
   w==;
X-CSE-ConnectionGUID: SrsStK+8QB6bzzUwdxz/zw==
X-CSE-MsgGUID: TYGiDsIuQ/O4srzESdnLiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6238378"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6238378"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:29:46 -0800
X-CSE-ConnectionGUID: rX7/WcGyS4aT53tfKcrrpg==
X-CSE-MsgGUID: BzMvYSOgSEWQcn2ytLllkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16354014"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 13 Dec 2026 12:29:45 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcqCV-000000002e7-0J6c;
	Sun, 13 Dec 2026 20:29:43 +0000
Date: Sun, 13 Dec 2026 21:29:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [jimc:dyndbg-maple-clean 54/57] lib/dynamic_debug.c:120:2:
 error: call to '__compiletime_assert_746' declared with 'error' attribute:
 BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
Message-ID: <20261213212700.VgNdTOtq-lkp@intel.com>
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
:::::: Manual check reason: "__compiletime_assert_NNN"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Jim Cromie <jim.cromie@gmail.com>
TO: "=C5=81ukasz Bartosik" <ukaszb@chromium.org>

tree:   https://github.com/jimc/linux.git dyndbg-maple-clean
head:   c294f8ff57a11396c71c89929cb3093420d938aa
commit: 0a0a623e99bb925d4a19c07025d93f0e7167882a [54/57] dyndbg: Save _ddeb=
ug_site fields into a maple-tree
:::::: branch date: 4 hours ago
:::::: commit date: 4 days ago
config: hexagon-randconfig-2200-20261213 (https://download.01.org/0day-ci/a=
rchive/20261213/20261213212700.VgNdTOtq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 202=
6b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261213/20261213212700.VgNdTOtq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213212700.VgNdTOtq-lkp@intel.com/

All errors (new ones prefixed by >>):

>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:302:1: note: inlined by function 'desc_modname'
     302 | DEFINE_DYNDBG_SITE_ACCESSOR(modname, DD_TAG_MOD)
         | ^
   lib/dynamic_debug.c:291:22: note: expanded from macro 'DEFINE_DYNDBG_SIT=
E_ACCESSOR'
     291 |         unsigned long key =3D ddebug_site_tag_key((unsigned long=
)dp, tag); \
         |                             ^
   lib/dynamic_debug.c:1035:5: note: inlined by function '__dynamic_emit_pr=
efix'
    1035 |                                 desc_modname(desc));
         |                                 ^
   lib/dynamic_debug.c:1056:10: note: inlined by function 'dynamic_emit_pre=
fix'
    1056 |                 return __dynamic_emit_prefix(desc, buf);
         |                        ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:300:1: note: inlined by function 'desc_function'
     300 | DEFINE_DYNDBG_SITE_ACCESSOR(function, DD_TAG_FUNC)
         | ^
   lib/dynamic_debug.c:291:22: note: expanded from macro 'DEFINE_DYNDBG_SIT=
E_ACCESSOR'
     291 |         unsigned long key =3D ddebug_site_tag_key((unsigned long=
)dp, tag); \
         |                             ^
   lib/dynamic_debug.c:1038:5: note: inlined by function '__dynamic_emit_pr=
efix'
    1038 |                                 desc_function(desc));
         |                                 ^
   lib/dynamic_debug.c:1056:10: note: inlined by function 'dynamic_emit_pre=
fix'
    1056 |                 return __dynamic_emit_prefix(desc, buf);
         |                        ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:301:1: note: inlined by function 'desc_filename'
     301 | DEFINE_DYNDBG_SITE_ACCESSOR(filename, DD_TAG_FILE)
         | ^
   lib/dynamic_debug.c:291:22: note: expanded from macro 'DEFINE_DYNDBG_SIT=
E_ACCESSOR'
     291 |         unsigned long key =3D ddebug_site_tag_key((unsigned long=
)dp, tag); \
         |                             ^
   lib/dynamic_debug.c:1041:17: note: inlined by function '__dynamic_emit_p=
refix'
    1041 |                                 trim_prefix(desc_filename(desc))=
);
         |                                             ^
   lib/dynamic_debug.c:1056:10: note: inlined by function 'dynamic_emit_pre=
fix'
    1056 |                 return __dynamic_emit_prefix(desc, buf);
         |                        ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:313:26: note: inlined by function 'ddebug_resolve_si=
te'
     313 |                 *file =3D mtree_load(mt, ddebug_site_tag_key(add=
r, DD_TAG_FILE)) ?: "unknown";
         |                                        ^
   lib/dynamic_debug.c:327:2: note: inlined by function 'ddebug_match_desc'
     327 |         ddebug_resolve_site(&dd_site_map, dp, NULL,
         |         ^
   lib/dynamic_debug.c:436:9: note: inlined by function 'ddebug_change'
     436 |                         if (!ddebug_match_desc(query, dp, di, se=
lected_class))
         |                              ^
   lib/dynamic_debug.c:757:11: note: inlined by function 'ddebug_exec_query'
     757 |         nfound =3D ddebug_change(&query, &modifiers);
         |                  ^
   lib/dynamic_debug.c:817:8: note: inlined by function 'ddebug_exec_querie=
s'
     817 |                 rc =3D ddebug_exec_query(query, modname);
         |                      ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:315:26: note: inlined by function 'ddebug_resolve_si=
te'
     315 |                 *func =3D mtree_load(mt, ddebug_site_tag_key(add=
r, DD_TAG_FUNC)) ?: "unknown";
         |                                        ^
   lib/dynamic_debug.c:327:2: note: inlined by function 'ddebug_match_desc'
     327 |         ddebug_resolve_site(&dd_site_map, dp, NULL,
         |         ^
   lib/dynamic_debug.c:436:9: note: inlined by function 'ddebug_change'
     436 |                         if (!ddebug_match_desc(query, dp, di, se=
lected_class))
         |                              ^
   lib/dynamic_debug.c:757:11: note: inlined by function 'ddebug_exec_query'
     757 |         nfound =3D ddebug_change(&query, &modifiers);
         |                  ^
   lib/dynamic_debug.c:817:8: note: inlined by function 'ddebug_exec_querie=
s'
     817 |                 rc =3D ddebug_exec_query(query, modname);
         |                      ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:301:1: note: inlined by function 'desc_filename'
     301 | DEFINE_DYNDBG_SITE_ACCESSOR(filename, DD_TAG_FILE)
         | ^
   lib/dynamic_debug.c:291:22: note: expanded from macro 'DEFINE_DYNDBG_SIT=
E_ACCESSOR'
     291 |         unsigned long key =3D ddebug_site_tag_key((unsigned long=
)dp, tag); \
         |                             ^
   lib/dynamic_debug.c:453:19: note: inlined by function 'ddebug_change'
     453 |                                   trim_prefix(desc_filename(dp))=
, dp->lineno,
         |                                               ^
   lib/dynamic_debug.c:757:11: note: inlined by function 'ddebug_exec_query'
     757 |         nfound =3D ddebug_change(&query, &modifiers);
         |                  ^
   lib/dynamic_debug.c:817:8: note: inlined by function 'ddebug_exec_querie=
s'
     817 |                 rc =3D ddebug_exec_query(query, modname);
         |                      ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:301:1: note: inlined by function 'desc_filename'
     301 | DEFINE_DYNDBG_SITE_ACCESSOR(filename, DD_TAG_FILE)
         | ^
   lib/dynamic_debug.c:291:22: note: expanded from macro 'DEFINE_DYNDBG_SIT=
E_ACCESSOR'
     291 |         unsigned long key =3D ddebug_site_tag_key((unsigned long=
)dp, tag); \
         |                             ^
   lib/dynamic_debug.c:333:8: note: inlined by function 'ddebug_match_desc'
     333 |                                    desc_filename(dp) ?: "?",
         |                                    ^
   lib/dynamic_debug.c:436:9: note: inlined by function 'ddebug_change'
     436 |                         if (!ddebug_match_desc(query, dp, di, se=
lected_class))
         |                              ^
   lib/dynamic_debug.c:757:11: note: inlined by function 'ddebug_exec_query'
     757 |         nfound =3D ddebug_change(&query, &modifiers);
         |                  ^
   lib/dynamic_debug.c:817:8: note: inlined by function 'ddebug_exec_querie=
s'
     817 |                 rc =3D ddebug_exec_query(query, modname);
         |                      ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:1730:24: note: inlined by function 'ddebug_store_tag=
ged_range'
    1730 |         unsigned long first =3D ddebug_site_tag_key((unsigned lo=
ng)start, tag);
         |                               ^
   lib/dynamic_debug.c:1800:4: note: inlined by function 'ddebug_grow_tree'
    1800 |                         ddebug_store_tagged_range(mt, range_star=
t, p, kind,
         |                         ^
   lib/dynamic_debug.c:1825:10: note: inlined by function 'ddebug_condense_=
sites'
    1825 |         funcs =3D ddebug_grow_tree(di, &dd_site_map,
         |                 ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:1730:24: note: inlined by function 'ddebug_store_tag=
ged_range'
    1730 |         unsigned long first =3D ddebug_site_tag_key((unsigned lo=
ng)start, tag);
         |                               ^
   lib/dynamic_debug.c:1808:2: note: inlined by function 'ddebug_grow_tree'
    1808 |         ddebug_store_tagged_range(mt, range_start, p, kind,
         |         ^
   lib/dynamic_debug.c:1825:10: note: inlined by function 'ddebug_condense_=
sites'
    1825 |         funcs =3D ddebug_grow_tree(di, &dd_site_map,
         |                 ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
>> lib/dynamic_debug.c:120:2: error: call to '__compiletime_assert_746' dec=
lared with 'error' attribute: BUILD_BUG_ON failed: sizeof(struct _ddebug) <=
 16
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:120:2: note: called by function 'ddebug_site_tag_key'
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   lib/dynamic_debug.c:313:26: note: inlined by function 'ddebug_resolve_si=
te'
     313 |                 *file =3D mtree_load(mt, ddebug_site_tag_key(add=
r, DD_TAG_FILE)) ?: "unknown";
         |                                        ^
   lib/dynamic_debug.c:1391:2: note: inlined by function 'ddebug_proc_show'
    1391 |         ddebug_resolve_site(&dd_site_map, dp, NULL, &filename, &=
function);
         |         ^
   lib/dynamic_debug.c:120:2: note: use '-gline-directives-only' (implied b=
y '-g1') or higher for more accurate inlining chain locations
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #con=
dition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON=
_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), =
msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compile=
time_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert=
_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compil=
etime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compi=
letime_assert'
     683 |                         prefix ## suffix();                     =
        \
         |                         ^
   <scratch space>:39:1: note: expanded from here
      39 | __compiletime_assert_746
         | ^
   10 errors generated.


vim +120 lib/dynamic_debug.c

0a0a623e99bb92 Jim Cromie 2026-09-06  117 =20
0a0a623e99bb92 Jim Cromie 2026-09-06  118  static inline unsigned long ddeb=
ug_site_tag_key(unsigned long addr, unsigned long tag)
0a0a623e99bb92 Jim Cromie 2026-09-06  119  {
0a0a623e99bb92 Jim Cromie 2026-09-06 @120  	BUILD_BUG_ON(sizeof(struct _dde=
bug) < 16);
0a0a623e99bb92 Jim Cromie 2026-09-06  121  	return tag | (addr >> 4);
0a0a623e99bb92 Jim Cromie 2026-09-06  122  }
0a0a623e99bb92 Jim Cromie 2026-09-06  123 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
