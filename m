Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699349;
	b=dE++/WZtNorN1GgXagOqL9lc4yzSEYG3GJxbq/mIS8bwVHe8GC3UXlcfSHKYaCMRcuhR
	 ZxCRRpjVRyqPy5qXDQ2ALsHfWdD8TWtIro3f2brDPxs/jHBcgwJcJh8XdPWTUSU4IfSIQ
	 Zj1SlmPH96lgSCmbVgcwh7o3jq0KGjuIxq/qky1HNBdOGMR2VAxyzjAaIPnSnzfGk/FxH
	 ExJFry0T/FC+9Dis4Kkx6mgNat9Xkf7Y2HgKBbcGCyeCRg7BaFy51WppkRGsqhAw5HqSL
	 n1Dip9+qoQHjwVzblmUh/crbTggcKIN+8vgzWAQJSH3/gRRg4UubdFp5X7tiSzPaMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PqfNJAEsKGk3pe9KoV53BUmZkQ5xxwRlWhTUrVfClM4=;
	b=ddf5JBCOVfk5ufyiOVkG39hfZpFgXSDs6CcRLHXYPPvQVNgC0r2fzxQ6OmdW4Vb8wimB
	 zfpnQcQKNtUY28SpvUhsfXSlwY0XHU+qIzrzMHW6dIBbcoOJkEU9Rx674kRVhZKuJlobO
	 PQtfn8d1GbGtmQxB5LEFyd2s8TagR096e3CTN1oMGc4Qo4wibEXISqNg1V/+rtXjmJhKm
	 cz6yefKDD0Njtyus4IMDuTzXKUmNQlBFWVIiNQ9bcOeWHR+j25fRFOfCNooDaMfeBmdXL
	 6iCaNMf4NO1yngKJ9avMvOR86FKNk+/26txpGrwTkRVGdwk/DzygHc60p43Q6W1nK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JEytCEFR;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4110606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 03:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4110606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JEytCEFR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796699347; x=1828235347;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=62mz3G+4rhsDZUQfeYEYCWUWrJvLNIyrFYsNElJspQ4=;
  b=JEytCEFR6h0lcxnpT4PPmnO/jcTv3J1YTWmZiKjcnCKYe3G8tEVCPHnk
   CKwwjFhXzHbUNPkIurOEWijAZn/lGxDZ0cGpdsNGjyzyYQBYQOIsCmTOl
   JIf0dK8zZcqZuxH7bJAEEfcsw9xvN62tinfO0kQLVDwpET4lSqo9vh0eP
   f8xJYkUdxtBbiJYRs72RtB6nxM2Wp08nqKmmpZePuN5cSBxNnWWAEND7Z
   8GA8dPI8q+QdRJu3r4ffEd41Zz3gSk6hLIlF5vKTSSNANgqSBgLoxfx0G
   8ZiAVvougSfgb1pml/RHpDVh+pow2fngrs2QAH07H0tWPTAwt34XyOzjM
   w==;
X-CSE-ConnectionGUID: UR3daHV9QH+IXdZqTaOW1g==
X-CSE-MsgGUID: ZfuUxPYISgyDs9ANaATzIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58083"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58083"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:09:06 -0800
X-CSE-ConnectionGUID: e9GUVx4hTxCJNYMgdzC+tA==
X-CSE-MsgGUID: U0mMQGn/R2O1ZMVKg97yKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14888050"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 07 Dec 2026 19:09:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xalZf-000000005kw-3XRr;
	Tue, 08 Dec 2026 03:09:03 +0000
Date: Tue, 08 Dec 2026 04:08:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [congwang:riscv-vector-discard 3/5]
 arch/riscv/kernel/signal.c:130:9: error: implicit declaration of function
 '__riscv_v_vstate_clean'; did you mean 'riscv_v_vstate_query'?
Message-ID: <20261208040415.PND4CV2l-lkp@intel.com>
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
TO: daichengrong <daichengrong@iscas.ac.cn>
CC: Cong Wang <cwang@multikernel.io>
CC: Andy Chiu <tchiu@tenstorrent.com>

Hi daichengrong,

FYI, the error/warning still remains.

tree:   https://github.com/congwang/linux.git riscv-vector-discard
head:   4a222b450d82d74f5ce3fa19949352c4f58737a3
commit: 19973bf52f3795693ec7baaa5812d33009dbcd6e [3/5] riscv: clarify vecto=
r state semantics on syscall and context switch
:::::: branch date: 6 days ago
:::::: commit date: 12 days ago
config: riscv-randconfig-2007-20261208 (https://download.01.org/0day-ci/arc=
hive/20261208/20261208040415.PND4CV2l-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 12.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261208/20261208040415.PND4CV2l-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208040415.PND4CV2l-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/riscv/kernel/signal.c: In function '__restore_v_state':
>> arch/riscv/kernel/signal.c:130:9: error: implicit declaration of functio=
n '__riscv_v_vstate_clean'; did you mean 'riscv_v_vstate_query'? [-Werror=
=3Dimplicit-function-declaration]
     130 |         __riscv_v_vstate_clean(regs);
         |         ^~~~~~~~~~~~~~~~~~~~~~
         |         riscv_v_vstate_query
   cc1: some warnings being treated as errors


vim +130 arch/riscv/kernel/signal.c

8ee0b41898fa26 Greentime Hu 2023-06-05  107 =20
8ee0b41898fa26 Greentime Hu 2023-06-05  108  /*
8ee0b41898fa26 Greentime Hu 2023-06-05  109   * Restore Vector extension co=
ntext from the user's signal frame. This function
8ee0b41898fa26 Greentime Hu 2023-06-05  110   * assumes a valid extension h=
eader. So magic and size checking must be done by
8ee0b41898fa26 Greentime Hu 2023-06-05  111   * the caller.
8ee0b41898fa26 Greentime Hu 2023-06-05  112   */
8ee0b41898fa26 Greentime Hu 2023-06-05  113  static long __restore_v_state(=
struct pt_regs *regs, void __user *sc_vec)
8ee0b41898fa26 Greentime Hu 2023-06-05  114  {
8ee0b41898fa26 Greentime Hu 2023-06-05  115  	long err;
8ee0b41898fa26 Greentime Hu 2023-06-05  116  	struct __sc_riscv_v_state __u=
ser *state =3D sc_vec;
8ee0b41898fa26 Greentime Hu 2023-06-05  117  	void __user *datap;
8ee0b41898fa26 Greentime Hu 2023-06-05  118 =20
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  119  	/*
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  120  	 * Mark the vstate =
as clean prior performing the actual copy,
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  121  	 * to avoid getting=
 the vstate incorrectly clobbered by the
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  122  	 * discarded vector=
 state.
19973bf52f3795 daichengrong 2026-03-19  123  	 *
19973bf52f3795 daichengrong 2026-03-19  124  	 * This also allows user to m=
odify vregs through the signal
19973bf52f3795 daichengrong 2026-03-19  125  	 * interface at a syscall sto=
p. e.g. to support user space
19973bf52f3795 daichengrong 2026-03-19  126  	 * context switching.
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  127  	 */
018fe0700c569b Guobin Zhang 2026-10-20  128  	preempt_disable();
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  129  	riscv_v_vstate_set_=
restore(current, regs);
19973bf52f3795 daichengrong 2026-03-19 @130  	__riscv_v_vstate_clean(regs);
018fe0700c569b Guobin Zhang 2026-10-20  131  	preempt_enable();
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  132 =20
8ee0b41898fa26 Greentime Hu 2023-06-05  133  	/* Copy everything of __sc_ri=
scv_v_state except datap. */
8ee0b41898fa26 Greentime Hu 2023-06-05  134  	err =3D __copy_from_user(&cur=
rent->thread.vstate, &state->v_state,
8ee0b41898fa26 Greentime Hu 2023-06-05  135  			       offsetof(struct __ri=
scv_v_ext_state, datap));
8ee0b41898fa26 Greentime Hu 2023-06-05  136  	if (unlikely(err))
8ee0b41898fa26 Greentime Hu 2023-06-05  137  		return err;
8ee0b41898fa26 Greentime Hu 2023-06-05  138 =20
8ee0b41898fa26 Greentime Hu 2023-06-05  139  	/* Copy the pointer datap its=
elf. */
8ee0b41898fa26 Greentime Hu 2023-06-05  140  	err =3D __get_user(datap, &st=
ate->v_state.datap);
8ee0b41898fa26 Greentime Hu 2023-06-05  141  	if (unlikely(err))
8ee0b41898fa26 Greentime Hu 2023-06-05  142  		return err;
8ee0b41898fa26 Greentime Hu 2023-06-05  143  	/*
8ee0b41898fa26 Greentime Hu 2023-06-05  144  	 * Copy the whole vector cont=
ent from user space datap. Use
8ee0b41898fa26 Greentime Hu 2023-06-05  145  	 * copy_from_user to prevent =
information leak.
8ee0b41898fa26 Greentime Hu 2023-06-05  146  	 */
c27fa53b858b4e Bj=C3=B6rn T=C3=B6pel  2024-04-03  147  	return copy_from_us=
er(current->thread.vstate.datap, datap, riscv_v_vsize);
8ee0b41898fa26 Greentime Hu 2023-06-05  148  }
818d78ba1b3f88 Andy Chiu    2025-11-12  149 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
