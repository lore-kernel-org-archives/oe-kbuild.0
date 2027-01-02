Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892954;
	b=K3L4lILJ0HvRSbikQ0aqOu4JkGaA9OlfsRCubJqQn8eR8jegmRKi6/4IL/oh7YRjA4Ol
	 gT+NLR0fmZ4li+6ZmRoxHZ36htEKCKDmpbBlFn9bno3evYAhUThqhWFhwBFqtNp62dQ9H
	 RrX+JFACfFbLq1e3NyGfy0UVzPZlj6283Hc6Q/gZKe0+qpNY+ysLlxLDDOKywiAEszesm
	 p02e6EBSvIwxyJnwousuUHAorsQd9YZJj8UlG9Db/VOMi0X4XiLtXbMzR3f7DFyTMsPyD
	 VM/k3BGJmnHrcIegwVUeeuGbIxBDewtddnD8xQG/1xw1UU3qytTRDij0gJDAXeloULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892954;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXYFPWqGpa89mSWvMtoy3x/d4il5Wy2RPEcabNVLoKY=;
	b=K8fl2W76DT9phyQO5OuMYNG5X7dCRTanq7zL+ZSxdgZlacU7VHWVEduQ4D0k9qX7PR8l
	 qGa72Hqbhoi/1jU1cUxkwLmoCjyyoiGcUJXahcTQQfkG/wfz+MmqHkbdmf0CPSMigeqzJ
	 D0rqF/p8S7JECKjN43Ocy2gpUw54eK7ntzqcY9rOt3mqWnrxD/ep1iOrWN5I/k6fedVHx
	 Q7OuckJNfW7CkKwSJoRm4VbCCSPSmoFFHo9kqd3NTqs5e+Yf3W4+Q3Ngk2kA4lvoPKiyb
	 DlTIRkQyWLXK87V56i87WNJD/0DkN328roIHPHZ7K5OSNjoXnMAq6+jKX6kkg50HCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+pHodKL;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60918606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 12:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60918606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+pHodKL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798892952; x=1830428952;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=dXYFPWqGpa89mSWvMtoy3x/d4il5Wy2RPEcabNVLoKY=;
  b=G+pHodKLLEpnwt+0OvPuulH/06pUdLv8qSYXp6WM103NIUWBd2sjFlNR
   jsTBhBca1uhzANCnLHpcu3Gy7cKaV59zWLk8Kt0USjTIT7JtH3uabuDXh
   s8YuJ3L1j3LvjgnMrPDR1AyEZU7XGfCagFwV1l/fnYVBF4Ezu8yOfF5Pc
   a2DrowgdJyd9DQ2k1x3BdHPlHEcl23gPz+Zrgztss3ROohTLiHQoQteC7
   P6QXQMrsZM258h91NzeAvHuC0Nt5JMoC56XCVrvKdViRJ2g05+uvtLXlJ
   oBbCDQmLl6I+qhiRt8qwvH3dj9kvxZFbeqqXDsYvThmVk4ilDsZGgSKQ/
   A==;
X-CSE-ConnectionGUID: NUS8+m+sSRORFOYP2mMCQA==
X-CSE-MsgGUID: LydmVIGkSF+yoD4HzGKJDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7751676"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7751676"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 04:29:11 -0800
X-CSE-ConnectionGUID: KjleGEv4QBWEml3rkq+dpA==
X-CSE-MsgGUID: QfcWMbbWTRmHidQH74sN/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="12771683"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Jan 2027 04:29:11 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjyEO-000000001HH-2muk;
	Sat, 02 Jan 2027 12:29:08 +0000
Date: Sat, 02 Jan 2027 13:28:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thomas-weissschuh:b4/kbuild-negative-value 2/2]
 arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative value
Message-ID: <20270102131742.0qgfiYP9-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh" <linux@weissschuh.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/kbuild-negative-value
head:   471e337fa1c6cbb4f7f5b7fcb27534fb0c0f778e
commit: 471e337fa1c6cbb4f7f5b7fcb27534fb0c0f778e [2/2] shift negative value
:::::: branch date: 62 minutes ago
:::::: commit date: 62 minutes ago
config: arc-randconfig-2200-20270102 (https://download.01.org/0day-ci/archi=
ve/20270102/20270102131742.0qgfiYP9-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20270102/20270102131742.0qgfiYP9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270102131742.0qgfiYP9-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/arc/kernel/disasm.c:13:
   arch/arc/kernel/disasm.c: In function 'disasm_instr':
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:50:40: note: in expansion of macro 'BITS'
    #define FIELD_s25(word)  sign_extend(((BITS(word, 0, 3) << 21) | \
                                           ^~~~
   arch/arc/kernel/disasm.c:73:4: note: in expansion of macro 'FIELD_s25'
       FIELD_s25(state->words[0]) :
       ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:51:7: note: in expansion of macro 'BITS'
         (BITS(word, 6, 15) << 11) | \
          ^~~~
   arch/arc/kernel/disasm.c:73:4: note: in expansion of macro 'FIELD_s25'
       FIELD_s25(state->words[0]) :
       ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:52:7: note: in expansion of macro 'BITS'
         (BITS(word, 17, 26) << 1)), 12)
          ^~~~
   arch/arc/kernel/disasm.c:73:4: note: in expansion of macro 'FIELD_s25'
       FIELD_s25(state->words[0]) :
       ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:48:40: note: in expansion of macro 'BITS'
    #define FIELD_s21(word)  sign_extend(((BITS(word, 6, 15) << 11) | \
                                           ^~~~
   arch/arc/kernel/disasm.c:74:4: note: in expansion of macro 'FIELD_s21'
       FIELD_s21(state->words[0]);
       ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:49:7: note: in expansion of macro 'BITS'
         (BITS(word, 17, 26) << 1)), 12)
          ^~~~
   arch/arc/kernel/disasm.c:74:4: note: in expansion of macro 'FIELD_s21'
       FIELD_s21(state->words[0]);
       ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:50:40: note: in expansion of macro 'BITS'
    #define FIELD_s25(word)  sign_extend(((BITS(word, 0, 3) << 21) | \
                                           ^~~~
   arch/arc/kernel/disasm.c:86:6: note: in expansion of macro 'FIELD_s25'
        (FIELD_s25(state->words[0]) & ~0x3) :
         ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:51:7: note: in expansion of macro 'BITS'
         (BITS(word, 6, 15) << 11) | \
          ^~~~
   arch/arc/kernel/disasm.c:86:6: note: in expansion of macro 'FIELD_s25'
        (FIELD_s25(state->words[0]) & ~0x3) :
         ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:52:7: note: in expansion of macro 'BITS'
         (BITS(word, 17, 26) << 1)), 12)
          ^~~~
   arch/arc/kernel/disasm.c:86:6: note: in expansion of macro 'FIELD_s25'
        (FIELD_s25(state->words[0]) & ~0x3) :
         ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:48:40: note: in expansion of macro 'BITS'
    #define FIELD_s21(word)  sign_extend(((BITS(word, 6, 15) << 11) | \
                                           ^~~~
   arch/arc/kernel/disasm.c:87:5: note: in expansion of macro 'FIELD_s21'
        FIELD_s21(state->words[0]);
        ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:49:7: note: in expansion of macro 'BITS'
         (BITS(word, 17, 26) << 1)), 12)
          ^~~~
   arch/arc/kernel/disasm.c:87:5: note: in expansion of macro 'FIELD_s21'
        FIELD_s21(state->words[0]);
        ^~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:46:39: note: in expansion of macro 'BITS'
    #define FIELD_s9(word)  sign_extend(((BITS(word, 15, 15) << 8) | \
                                          ^~~~
   arch/arc/kernel/disasm.c:92:13: note: in expansion of macro 'FIELD_s9'
       fieldA =3D FIELD_s9(state->words[0]) & ~0x3;
                ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:47:6: note: in expansion of macro 'BITS'
         BITS(word, 16, 23)), 9)
         ^~~~
   arch/arc/kernel/disasm.c:92:13: note: in expansion of macro 'FIELD_s9'
       fieldA =3D FIELD_s9(state->words[0]) & ~0x3;
                ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:103:15: note: in expansion of macro 'BITS'
      state->di =3D BITS(state->words[0], 11, 11);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:106:14: note: in expansion of macro 'BITS'
      state->x =3D BITS(state->words[0], 6, 6);
                 ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:107:15: note: in expansion of macro 'BITS'
      state->zz =3D BITS(state->words[0], 7, 8);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:108:15: note: in expansion of macro 'BITS'
      state->aa =3D BITS(state->words[0], 9, 10);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:37:26: note: in expansion of macro 'BITS'
    #define FIELD_B(word)  ((BITS((word), 12, 14)<<3) | \
                             ^~~~
   arch/arc/kernel/disasm.c:109:19: note: in expansion of macro 'FIELD_B'
      state->wb_reg =3D FIELD_B(state->words[0]);
                      ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:38:6: note: in expansion of macro 'BITS'
        (BITS((word), 24, 26)))
         ^~~~
   arch/arc/kernel/disasm.c:109:19: note: in expansion of macro 'FIELD_B'
      state->wb_reg =3D FIELD_B(state->words[0]);
                      ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:46:39: note: in expansion of macro 'BITS'
    #define FIELD_s9(word)  sign_extend(((BITS(word, 15, 15) << 8) | \
                                          ^~~~
   arch/arc/kernel/disasm.c:117:17: note: in expansion of macro 'FIELD_s9'
      state->src2 =3D FIELD_s9(state->words[0]);
                    ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:47:6: note: in expansion of macro 'BITS'
         BITS(word, 16, 23)), 9)
         ^~~~
   arch/arc/kernel/disasm.c:117:17: note: in expansion of macro 'FIELD_s9'
      state->src2 =3D FIELD_s9(state->words[0]);
                    ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:36:25: note: in expansion of macro 'BITS'
    #define FIELD_A(word)  (BITS((word), 0, 5))
                            ^~~~
   arch/arc/kernel/disasm.c:118:17: note: in expansion of macro 'FIELD_A'
      state->dest =3D FIELD_A(state->words[0]);
                    ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:124:15: note: in expansion of macro 'BITS'
      state->di =3D BITS(state->words[0], 5, 5);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:127:15: note: in expansion of macro 'BITS'
      state->aa =3D BITS(state->words[0], 3, 4);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:128:15: note: in expansion of macro 'BITS'
      state->zz =3D BITS(state->words[0], 1, 2);
                  ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:39:25: note: in expansion of macro 'BITS'
    #define FIELD_C(word)  (BITS((word), 6, 11))
                            ^~~~
   arch/arc/kernel/disasm.c:129:17: note: in expansion of macro 'FIELD_C'
      state->src1 =3D FIELD_C(state->words[0]);
                    ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:37:26: note: in expansion of macro 'BITS'
    #define FIELD_B(word)  ((BITS((word), 12, 14)<<3) | \
                             ^~~~
   arch/arc/kernel/disasm.c:136:19: note: in expansion of macro 'FIELD_B'
      state->wb_reg =3D FIELD_B(state->words[0]);
                      ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:38:6: note: in expansion of macro 'BITS'
        (BITS((word), 24, 26)))
         ^~~~
   arch/arc/kernel/disasm.c:136:19: note: in expansion of macro 'FIELD_B'
      state->wb_reg =3D FIELD_B(state->words[0]);
                      ^~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:46:39: note: in expansion of macro 'BITS'
    #define FIELD_s9(word)  sign_extend(((BITS(word, 15, 15) << 8) | \
                                          ^~~~
   arch/arc/kernel/disasm.c:144:17: note: in expansion of macro 'FIELD_s9'
      state->src3 =3D FIELD_s9(state->words[0]);
                    ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:47:6: note: in expansion of macro 'BITS'
         BITS(word, 16, 23)), 9)
         ^~~~
   arch/arc/kernel/disasm.c:144:17: note: in expansion of macro 'FIELD_s9'
      state->src3 =3D FIELD_s9(state->words[0]);
                    ^~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:35:29: note: in expansion of macro 'BITS'
    #define MINOR_OPCODE(word) (BITS((word), 16, 21))
                                ^~~~
   arch/arc/kernel/disasm.c:148:15: note: in expansion of macro 'MINOR_OPCO=
DE'
      subopcode =3D MINOR_OPCODE(state->words[0]);
                  ^~~~~~~~~~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/kernel/disasm.c:163:16: note: in expansion of macro 'BITS'
       op_format =3D BITS(state->words[0], 22, 23);
                   ^~~~
>> arch/arc/include/asm/disasm.h:32:53: warning: left shift of negative val=
ue [-Wshift-negative-value]
    #define BITS(word, s, e) (((word) >> (s)) & (~((-2) << ((e) - (s)))))
                                                        ^~
   arch/arc/include/asm/disasm.h:39:25: note: in expansion of macro 'BITS'
    #define FIELD_C(word)  (BITS((word), 6, 11))


vim +32 arch/arc/include/asm/disasm.h

e65ab5a875d9e8 Vineet Gupta 2013-01-30  30 =20
e65ab5a875d9e8 Vineet Gupta 2013-01-30  31  #define IS_BIT(word, n)		((word=
) & (1<<n))
e65ab5a875d9e8 Vineet Gupta 2013-01-30 @32  #define BITS(word, s, e)	(((wor=
d) >> (s)) & (~((-2) << ((e) - (s)))))
e65ab5a875d9e8 Vineet Gupta 2013-01-30  33 =20

:::::: The code at line 32 was first introduced by commit
:::::: e65ab5a875d9e8ad8ff37529c2ae844699fefad1 ARC: disassembly (needed by=
 kprobes/kgdb/unaligned-access-emul)

:::::: TO: Vineet Gupta <vgupta@synopsys.com>
:::::: CC: Vineet Gupta <vgupta@synopsys.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
