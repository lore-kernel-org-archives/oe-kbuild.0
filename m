Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866889;
	b=xBR6kValAcjEOLiFyVtsUm4d+c8zzHoYlFuaav9dgyGN178hIPmtSRT002Lc1X5sh9uP
	 h/qYT2qRn8EORX/WRPNEC9zuYEcNEmmnLm6+/AgnLjJuxrgzIxfkzsJE8qxWG+U6gAYHM
	 EVGDhxs+x+oHx7qyXPZzHyxFMie2gmYX8QZEOKr8zhSGQ1N3LLcUq4nUuJkDznw6yHs0n
	 a8m7KNh73j/E8OxN1U14EeVuqYJd57xpHVEFiXImIM2SrbaIqRC6fPR0HqlGrMX4CVxa6
	 nrmzGCsgyWfVHeMGbmeDRRBHlRPSKIk8A7zGWSAeEo+zJrMtlOwSpjycYDHIi+ZX62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9R2nTbeGzsSYnwxR07CJNmaIjni9FfNW+UevSApxTW4=;
	b=ISEIgg3lZ4f732bRWPwo7El/DkfE1X3UT7HPDixVBuV+LJ9t3RqwBR2f4E4rn6GOTpyX
	 jHdAsFEPP01MA8XODdakw9fDSLhwi6BSXhDwbNm4V/hLGa8/hbGnX0G/cb+tOGJ9EZX/h
	 TPs3TIQpyWxNNZYry96S1lSrtPH+wuAYeynGaKRfVoS/BEkX8mnyhq99RNw0F5HJvPkEa
	 uk4grX1YJD6oQmpUGbTaSZaT4G3cnEXBIwS8rsX2vcpvdrCbqXfoWVDSK1u/765NOzN8e
	 I2sHVGgTsoeMZb9796ZqwYqXG5JsPfpZZA5krEgj88Sqj8PfFUjdyOTZ3fIO5NDykcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LsWYIvuC;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479A1606A325
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 01:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LsWYIvuC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796866889; x=1828402889;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=9R2nTbeGzsSYnwxR07CJNmaIjni9FfNW+UevSApxTW4=;
  b=LsWYIvuC8BzYIh7xlCvCJWgAAhKPWigLzuVUwlz8VbXNrF1+OHm6/jF6
   Mjv1WUl4q52Li1NCD4P3jT7S1PQbRmaFLkPm99V6t51qzQtyeSZtXG55y
   Pv8VV/5BAF6yhm+ZX8HCNcLSrL9+WvnSghhoUsspGPQBJ9n2whyb6sBFr
   2nTm4q+NMp+bzHV6Lp/NwcWKOI4GLBf1uKiiiejkVih74YmrAjZUvVhSp
   YhxXwPPaEVvXg197je4CaQZDqFmymEMXEWEjTKPVMGWtT/Z+mfjzzrCcR
   BIjTZnTj0T7MVflglKn07Kl2Z4kGRhYw2TqsaRdbeXZoRRM9MI/7ucXDp
   w==;
X-CSE-ConnectionGUID: L4yXmjPLTqyxq0JBVtTx0w==
X-CSE-MsgGUID: TEST80w2S6ijmgUApxev+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795687"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795687"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:41:14 -0800
X-CSE-ConnectionGUID: JtxlLMN5TOSe+CAWLyr9UA==
X-CSE-MsgGUID: rZXKWBQOSTSIxPBBq8ob+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6939608"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 09 Dec 2026 17:41:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbT9i-000000001PP-0tKe;
	Thu, 10 Dec 2026 01:41:10 +0000
Date: Thu, 10 Dec 2026 02:40:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bpf-next:for-next 23/28] arch/x86/net/bpf_jit_comp.c:3716
 do_jit() error: we previously assumed 'env' could be null (see line 2936)
Message-ID: <20261210022747.6iZUGCDk-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Alexei Starovoitov <ast@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git fo=
r-next
head:   046068cca1bf427ec936cf2d7a6b5f98378458eb
commit: 2168e4adbd4b44527e2a93a99cbcfd28444e6f10 [23/28] bpf, x86: Turn cal=
ls in tail position into jumps
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: x86_64-randconfig-2200-20261209 (https://download.01.org/0day-ci/ar=
chive/20261210/20261210022747.6iZUGCDk-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210022747.6iZUGCDk-lkp@intel.com/

smatch warnings:
arch/x86/net/bpf_jit_comp.c:3716 do_jit() error: we previously assumed 'env=
' could be null (see line 2936)

vim +/env +3716 arch/x86/net/bpf_jit_comp.c

2539ded0907602 Alexei Starovoitov               2026-12-05  2726 =20
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2727  static in=
t do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *addr=
s, u8 *image,
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2728  		  u8 *r=
w_image, int oldproglen, struct jit_context *ctx, bool jmp_padding)
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2729  {
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  2730  	bool tai=
l_call_reachable =3D bpf_prog->aux->tail_call_reachable;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2731  	struct b=
pf_insn *insn =3D bpf_prog->insnsi;
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  2732  	bool cal=
lee_regs_used[4] =3D {};
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2733  	int insn=
_cnt =3D bpf_prog->len;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2734  	bool see=
n_exit =3D false;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2735  	u8 temp[=
BPF_MAX_INSN_SIZE + BPF_INSN_SAFETY];
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2736  	void __p=
ercpu *priv_frame_ptr =3D NULL;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2737  	u16 out_=
stack_arg_cnt, outgoing_rsp;
d6785657aff3aa Alexei Starovoitov               2026-12-07  2738  	bool set=
s_arena_base =3D bpf_prog_sets_arena_base(bpf_prog);
d6785657aff3aa Alexei Starovoitov               2026-12-07  2739  	u64 aren=
a_vm_start, user_vm_start =3D 0;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2740  	void __p=
ercpu *priv_stack_ptr;
ced50fc49f3bde Jiri Olsa                        2021-06-23  2741  	int i, e=
xcnt =3D 0;
ebf0ab370bcdcd Mykyta Yatsenko                  2026-10-22  2742  	int ilen=
, moved, proglen =3D 0;
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2743  	u8 *ip, =
*prog =3D temp;
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  2744  	u32 stac=
k_depth;
2539ded0907602 Alexei Starovoitov               2026-12-05  2745  	/* R11 h=
as the state of may_goto, so R10 is the temporary where one is enough */
2539ded0907602 Alexei Starovoitov               2026-12-05  2746  	bool has=
_may_goto =3D bpf_prog->aux->main_prog_aux->has_may_goto, r11_used;
2539ded0907602 Alexei Starovoitov               2026-12-05  2747  	u32 tmp =
=3D has_may_goto ? BPF_REG_AX : X86_REG_R11;
2539ded0907602 Alexei Starovoitov               2026-12-05  2748  	/* the s=
pill slot of R11. spill_off is 0 when the insn needs no spill. */
2539ded0907602 Alexei Starovoitov               2026-12-05  2749  	int r11_=
off =3D 0, spill_off;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2750  	int call=
ee_saved_size;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2751  	s32 outg=
oing_arg_base;
1298d494a71dbc Alexei Starovoitov               2026-11-04  2752  	/* the p=
rogram uses BPF_REG_ARENA_SP, which is R9 */
1298d494a71dbc Alexei Starovoitov               2026-11-04  2753  	bool are=
na_sp =3D bpf_prog->aux->arena_stack_size;
1298d494a71dbc Alexei Starovoitov               2026-11-04  2754  	/* it ha=
s to be saved around calls of helpers and kfuncs */
1298d494a71dbc Alexei Starovoitov               2026-11-04  2755  	bool are=
na_sp_save =3D arena_sp && calls_clobber_arena_sp(bpf_prog);
1298d494a71dbc Alexei Starovoitov               2026-11-04  2756  	s32 aren=
a_sp_off =3D 0;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  2757  	/* the b=
ytes emitted after the native call of the last call insn */
2539ded0907602 Alexei Starovoitov               2026-12-05  2758  	u8 after=
_call[sizeof_field(struct jit_landing, code)], *ret_addr;
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  2759  	/* how m=
any of them the landing of unwind_goto repeats, and that of cancel_goto */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  2760  	int afte=
r_call_len =3D 0, after_call_cancel_len =3D 0;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  2761  	/* the n=
umber of landings in this pass, and their size in bytes so far */
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  2762  	int nr_l=
andings =3D 0, tail =3D 0;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  2763  	bool sib=
ling_calls;
91c960b0056672 Brendan Jackman                  2021-01-14  2764  	int err;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2765 =20
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  2766  	stack_de=
pth =3D bpf_prog->aux->stack_depth;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2767  	out_stac=
k_arg_cnt =3D bpf_out_stack_arg_cnt(env, bpf_prog);
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2768  	priv_sta=
ck_ptr =3D bpf_prog->aux->priv_stack_ptr;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2769  	if (priv=
_stack_ptr) {
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2770  		priv_fr=
ame_ptr =3D priv_stack_ptr + PRIV_STACK_GUARD_SZ + round_up(stack_depth, 8);
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2771  		stack_d=
epth =3D 0;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2772  	}
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  2773 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  2774  	/*
2539ded0907602 Alexei Starovoitov               2026-12-05  2775  	 * A fun=
ction with the state in R11 spills it around the insns that clobber it.
2539ded0907602 Alexei Starovoitov               2026-12-05  2776  	 * Other=
 subprogs save it once, for their callers. A main prog need not preserve it.
2539ded0907602 Alexei Starovoitov               2026-12-05  2777  	 */
2539ded0907602 Alexei Starovoitov               2026-12-05  2778  	if (bpf_=
prog->aux->may_goto_in_reg || (has_may_goto && bpf_is_subprog(bpf_prog))) {
2539ded0907602 Alexei Starovoitov               2026-12-05  2779  		for (i =
=3D 0; i < insn_cnt && insn_preserves_r11(bpf_prog, insn + i); i++)
2539ded0907602 Alexei Starovoitov               2026-12-05  2780  			;
2539ded0907602 Alexei Starovoitov               2026-12-05  2781  		if (i <=
 insn_cnt) {
2539ded0907602 Alexei Starovoitov               2026-12-05  2782  			stack_=
depth =3D round_up(stack_depth, 8) + 8;
2539ded0907602 Alexei Starovoitov               2026-12-05  2783  			r11_of=
f =3D -stack_depth;
2539ded0907602 Alexei Starovoitov               2026-12-05  2784  		}
2539ded0907602 Alexei Starovoitov               2026-12-05  2785  	}
2539ded0907602 Alexei Starovoitov               2026-12-05  2786 =20
324c3ca6eed6fb Yonghong Song                    2026-05-12  2787  	/*
324c3ca6eed6fb Yonghong Song                    2026-05-12  2788  	 * Follo=
w x86-64 calling convention for both BPF-to-BPF and
324c3ca6eed6fb Yonghong Song                    2026-05-12  2789  	 * kfunc=
 calls:
324c3ca6eed6fb Yonghong Song                    2026-05-12  2790  	 *   - A=
rg 6 is passed in R9 register
324c3ca6eed6fb Yonghong Song                    2026-05-12  2791  	 *   - A=
rgs 7+ are passed on the stack at [rsp]
324c3ca6eed6fb Yonghong Song                    2026-05-12  2792  	 *
324c3ca6eed6fb Yonghong Song                    2026-05-12  2793  	 * Incom=
ing arg 6 is read from R9 (BPF r11+8 =E2=86=92 MOV from R9).
324c3ca6eed6fb Yonghong Song                    2026-05-12  2794  	 * Incom=
ing args 7+ are read from [rbp + 16], [rbp + 24], ...
324c3ca6eed6fb Yonghong Song                    2026-05-12  2795  	 * (BPF =
r11+16, r11+24, ... map directly with no offset change).
324c3ca6eed6fb Yonghong Song                    2026-05-12  2796  	 *
324c3ca6eed6fb Yonghong Song                    2026-05-12  2797  	 * tail_=
call_reachable is rejected by the verifier and priv_stack
324c3ca6eed6fb Yonghong Song                    2026-05-12  2798  	 * is di=
sabled by the JIT when stack args exist, so R9 is always
324c3ca6eed6fb Yonghong Song                    2026-05-12  2799  	 * avail=
able.
324c3ca6eed6fb Yonghong Song                    2026-05-12  2800  	 *
1298d494a71dbc Alexei Starovoitov               2026-11-04  2801  	 * Unles=
s the program uses BPF_REG_ARENA_SP. Then for BPF-to-BPF calls
1298d494a71dbc Alexei Starovoitov               2026-11-04  2802  	 * arg 6=
 is on the stack too: incoming args 6+ are at [rbp + 16], ...
1298d494a71dbc Alexei Starovoitov               2026-11-04  2803  	 * and o=
utgoing args 6+ are at [rsp], ... No trampoline is attached to
1298d494a71dbc Alexei Starovoitov               2026-11-04  2804  	 * subpr=
ogs of such program. For a kfunc call arg 6 is moved to R9 and
1298d494a71dbc Alexei Starovoitov               2026-11-04  2805  	 * rsp i=
s moved to arg 7.
1298d494a71dbc Alexei Starovoitov               2026-11-04  2806  	 * Helpe=
rs and kfuncs clobber R9. BPF_REG_ARENA_SP is stored in the frame
1298d494a71dbc Alexei Starovoitov               2026-11-04  2807  	 * befor=
e the call and is loaded from there after it.
1298d494a71dbc Alexei Starovoitov               2026-11-04  2808  	 *
324c3ca6eed6fb Yonghong Song                    2026-05-12  2809  	 * Stack=
 layout (high to low):
324c3ca6eed6fb Yonghong Song                    2026-05-12  2810  	 *   [rb=
p + 16 + ...]    incoming stack args 7+ (from caller)
324c3ca6eed6fb Yonghong Song                    2026-05-12  2811  	 *   [rb=
p + 8]           return address
324c3ca6eed6fb Yonghong Song                    2026-05-12  2812  	 *   [rb=
p]               saved rbp
324c3ca6eed6fb Yonghong Song                    2026-05-12  2813  	 *   [rb=
p - prog_stack]  program stack
324c3ca6eed6fb Yonghong Song                    2026-05-12  2814  	 *   [be=
low]             callee-saved regs
1298d494a71dbc Alexei Starovoitov               2026-11-04  2815  	 *   [be=
low]             BPF_REG_ARENA_SP, when it's used and there are calls
324c3ca6eed6fb Yonghong Song                    2026-05-12  2816  	 *   [be=
low]             outgoing args 7+ (=3D rsp)
324c3ca6eed6fb Yonghong Song                    2026-05-12  2817  	 */
d6785657aff3aa Alexei Starovoitov               2026-12-07  2818  	if (bpf_=
prog_uses_arena_insns(bpf_prog))
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2819  		user_vm=
_start =3D bpf_arena_get_user_vm_start(bpf_prog->aux->arena);
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  2820 =20
f663a03c8e35c5 Leon Hwang                       2024-06-10  2821  	detect_r=
eg_usage(insn, insn_cnt, callee_regs_used);
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  2822 =20
d5db017c0c8bdb Alexei Starovoitov               2026-12-07  2823  	if (bpf_=
prog->aux->direct_calls_only && !tail_call_reachable)
d5db017c0c8bdb Alexei Starovoitov               2026-12-07  2824  		emit_sh=
ort_prologue(&prog, stack_depth);
d5db017c0c8bdb Alexei Starovoitov               2026-12-07  2825  	else
0c92385dc05ee9 Peter Zijlstra                   2025-02-24  2826  		emit_pr=
ologue(&prog, image, stack_depth,
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  2827  			      =
bpf_prog_was_classic(bpf_prog), tail_call_reachable,
e0d2f33cfd08f2 Alexei Starovoitov               2026-12-01  2828  			      =
bpf_is_subprog(bpf_prog));
ca45c84afb8c91 Josh Poimboeuf                   2025-12-03  2829 =20
1c34522e8b78b3 Alexei Starovoitov               2026-11-25  2830  	bpf_prog=
->aux->ksym.fp_start =3D prog - temp - cfi_get_offset();
1c34522e8b78b3 Alexei Starovoitov               2026-11-25  2831  	bpf_prog=
->aux->ksym.fp_end =3D U32_MAX;
ca45c84afb8c91 Josh Poimboeuf                   2025-12-03  2832 =20
d6785657aff3aa Alexei Starovoitov               2026-12-07  2833  	if (sets=
_arena_base)
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  2834  		push_r1=
2(&prog);
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  2835  	push_cal=
lee_regs(&prog, callee_regs_used);
324c3ca6eed6fb Yonghong Song                    2026-05-12  2836 =20
324c3ca6eed6fb Yonghong Song                    2026-05-12  2837  	/* Compu=
te callee-saved register area size. */
324c3ca6eed6fb Yonghong Song                    2026-05-12  2838  	callee_s=
aved_size =3D 0;
d6785657aff3aa Alexei Starovoitov               2026-12-07  2839  	if (sets=
_arena_base)
324c3ca6eed6fb Yonghong Song                    2026-05-12  2840  		callee_=
saved_size +=3D 8; /* r12 */
e0d2f33cfd08f2 Alexei Starovoitov               2026-12-01  2841  	for (i =
=3D 0; i < 4; i++)
e0d2f33cfd08f2 Alexei Starovoitov               2026-12-01  2842  		if (cal=
lee_regs_used[i])
324c3ca6eed6fb Yonghong Song                    2026-05-12  2843  			callee=
_saved_size +=3D 8;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2844  	/*
324c3ca6eed6fb Yonghong Song                    2026-05-12  2845  	 * Base =
offset from rbp for translating BPF outgoing args 7+
324c3ca6eed6fb Yonghong Song                    2026-05-12  2846  	 * to na=
tive offsets. BPF uses negative offsets from r11
324c3ca6eed6fb Yonghong Song                    2026-05-12  2847  	 * (r11-=
8 for arg6, r11-16 for arg7, ...) while x86 uses
324c3ca6eed6fb Yonghong Song                    2026-05-12  2848  	 * posit=
ive offsets from rsp ([rsp+0] for arg7, [rsp+8] for
324c3ca6eed6fb Yonghong Song                    2026-05-12  2849  	 * arg8,=
 ...). Arg 6 goes to R9 directly.
324c3ca6eed6fb Yonghong Song                    2026-05-12  2850  	 *
324c3ca6eed6fb Yonghong Song                    2026-05-12  2851  	 * The t=
ranslation reverses direction:
324c3ca6eed6fb Yonghong Song                    2026-05-12  2852  	 *   nat=
ive_off =3D outgoing_arg_base - outgoing_rsp - bpf_off - 16
324c3ca6eed6fb Yonghong Song                    2026-05-12  2853  	 *
324c3ca6eed6fb Yonghong Song                    2026-05-12  2854  	 * Note =
that tail_call_reachable is guaranteed to be false when
324c3ca6eed6fb Yonghong Song                    2026-05-12  2855  	 * stack=
 args exist, so tcc pushes need not be accounted for.
324c3ca6eed6fb Yonghong Song                    2026-05-12  2856  	 */
324c3ca6eed6fb Yonghong Song                    2026-05-12  2857  	outgoing=
_arg_base =3D -(round_up(stack_depth, 8) + callee_saved_size);
1298d494a71dbc Alexei Starovoitov               2026-11-04  2858  	if (aren=
a_sp_save) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  2859  		/* make=
 the slot */
1298d494a71dbc Alexei Starovoitov               2026-11-04  2860  		push_r9=
(&prog);
1298d494a71dbc Alexei Starovoitov               2026-11-04  2861  		outgoin=
g_arg_base -=3D 8;
1298d494a71dbc Alexei Starovoitov               2026-11-04  2862  		arena_s=
p_off =3D outgoing_arg_base;
1298d494a71dbc Alexei Starovoitov               2026-11-04  2863  	}
324c3ca6eed6fb Yonghong Song                    2026-05-12  2864 =20
324c3ca6eed6fb Yonghong Song                    2026-05-12  2865  	/*
324c3ca6eed6fb Yonghong Song                    2026-05-12  2866  	 * Alloc=
ate outgoing stack arg area for args 7+ only.
324c3ca6eed6fb Yonghong Song                    2026-05-12  2867  	 * Arg 6=
 goes into r9 register, not on stack.
324c3ca6eed6fb Yonghong Song                    2026-05-12  2868  	 */
324c3ca6eed6fb Yonghong Song                    2026-05-12  2869  	outgoing=
_rsp =3D out_stack_arg_cnt > 1 ? (out_stack_arg_cnt - 1) * 8 : 0;
1298d494a71dbc Alexei Starovoitov               2026-11-04  2870  	if (aren=
a_sp)
1298d494a71dbc Alexei Starovoitov               2026-11-04  2871  		outgoin=
g_rsp =3D out_stack_arg_cnt * 8;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2872  	emit_sub=
_rsp(&prog, outgoing_rsp);
324c3ca6eed6fb Yonghong Song                    2026-05-12  2873 =20
d6785657aff3aa Alexei Starovoitov               2026-12-07  2874  	if (sets=
_arena_base) {
d6785657aff3aa Alexei Starovoitov               2026-12-07  2875  		arena_v=
m_start =3D bpf_arena_get_kern_vm_start(bpf_prog->aux->arena);
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  2876  		emit_mo=
v_imm64(&prog, X86_REG_R12,
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  2877  			      =
 arena_vm_start >> 32, (u32) arena_vm_start);
d6785657aff3aa Alexei Starovoitov               2026-12-07  2878  	}
93c5aecc35c614 Gary Lin                         2021-01-19  2879 =20
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2880  	if (priv=
_frame_ptr)
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2881  		emit_pr=
iv_frame_ptr(&prog, priv_frame_ptr);
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2882 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  2883  	if (r11_=
off && !bpf_prog->aux->may_goto_in_reg)
2539ded0907602 Alexei Starovoitov               2026-12-05  2884  		emit_st=
x(&prog, BPF_DW, BPF_REG_FP, X86_REG_R11, r11_off);
2539ded0907602 Alexei Starovoitov               2026-12-05  2885 =20
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  2886  	/* Only =
callee-saved regs are below the frame, and the callee needs nothing from it=
 */
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  2887  	sibling_=
calls =3D bpf_prog->aux->direct_calls_only && !tail_call_reachable && !aren=
a_sp &&
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  2888  			!priv_=
frame_ptr && !outgoing_rsp && !frame_escapes(bpf_prog);
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  2889 =20
93c5aecc35c614 Gary Lin                         2021-01-19  2890  	ilen =3D =
prog - temp;
1022a5498f6f74 Song Liu                         2022-02-04  2891  	if (rw_i=
mage)
1022a5498f6f74 Song Liu                         2022-02-04  2892  		memcpy(=
rw_image + proglen, temp, ilen);
93c5aecc35c614 Gary Lin                         2021-01-19  2893  	proglen =
+=3D ilen;
ebf0ab370bcdcd Mykyta Yatsenko                  2026-10-22  2894  	moved =
=3D addrs[0] - proglen;
93c5aecc35c614 Gary Lin                         2021-01-19  2895  	addrs[0]=
 =3D proglen;
93c5aecc35c614 Gary Lin                         2021-01-19  2896  	prog =3D =
temp;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  2897 =20
7c2e988f400e83 Alexei Starovoitov               2019-07-30  2898  	for (i =
=3D 1; i <=3D insn_cnt; i++, insn++) {
e430f34ee5192c Alexei Starovoitov               2014-06-06  2899  		const s=
32 imm32 =3D insn->imm;
e430f34ee5192c Alexei Starovoitov               2014-06-06  2900  		u32 dst=
_reg =3D insn->dst_reg;
e430f34ee5192c Alexei Starovoitov               2014-06-06  2901  		u32 src=
_reg =3D insn->src_reg;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2902) 		bo=
ol accesses_stack_only;
707e1331f52b0f Daniel Borkmann                  2026-10-13  2903  		u8 b3 =
=3D 0;
4c5de127598e1b Alexei Starovoitov               2021-02-01  2904  		u8 *sta=
rt_of_ldx;
622582786c9e04 Alexei Starovoitov               2014-05-13  2905  		s64 jmp=
_offset;
324c3ca6eed6fb Yonghong Song                    2026-05-12  2906  		s32 ins=
n_off;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2907) 		in=
t insn_idx;
622582786c9e04 Alexei Starovoitov               2014-05-13  2908  		u8 jmp_=
cond;
622582786c9e04 Alexei Starovoitov               2014-05-13  2909  		u8 *fun=
c;
93c5aecc35c614 Gary Lin                         2021-01-19  2910  		int nop=
s;
fa6979fde9f679 Daniel Borkmann                  2026-10-13  2911  		u32 jmp=
_op =3D BPF_OP(insn->code);
2539ded0907602 Alexei Starovoitov               2026-12-05  2912  		u32 fix=
up_flags;
fa6979fde9f679 Daniel Borkmann                  2026-10-13  2913  		s32 cmp=
_imm;
0a14842f5a3c0e Eric Dumazet                     2011-04-20  2914 =20
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2915  		if (pri=
v_frame_ptr) {
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2916  			if (sr=
c_reg =3D=3D BPF_REG_FP)
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2917  				src_r=
eg =3D X86_REG_R9;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2918 =20
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2919  			if (ds=
t_reg =3D=3D BPF_REG_FP)
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2920  				dst_r=
eg =3D X86_REG_R9;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2921  		}
7d1cd70d4b16ff Yonghong Song                    2024-11-12  2922 =20
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2923  		if (bpf=
_insn_is_indirect_target(env, bpf_prog, i - 1))
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2924  			EMIT_E=
NDBR();
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2925 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  2926  		r11_use=
d =3D false;
2539ded0907602 Alexei Starovoitov               2026-12-05  2927  		spill_o=
ff =3D 0;
2539ded0907602 Alexei Starovoitov               2026-12-05  2928  		if (bpf=
_prog->aux->may_goto_in_reg && !insn_preserves_r11(bpf_prog, insn))
2539ded0907602 Alexei Starovoitov               2026-12-05  2929  			spill_=
off =3D r11_off;
2539ded0907602 Alexei Starovoitov               2026-12-05  2930  		if (spi=
ll_off)
2539ded0907602 Alexei Starovoitov               2026-12-05  2931  			emit_s=
tx(&prog, BPF_DW, BPF_REG_FP, X86_REG_R11, spill_off);
2539ded0907602 Alexei Starovoitov               2026-12-05  2932 =20
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2933  		ip =3D =
image + addrs[i - 1] + (prog - temp);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2934) 		in=
sn_idx =3D i - 1 + bpf_prog->aux->subprog_start;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2935) 		ac=
cesses_stack_only =3D
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2936) 			e=
nv ? !env->insn_aux_data[insn_idx].non_stack_access :
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  2937) 			 =
     false;
2539ded0907602 Alexei Starovoitov               2026-12-05  2938  		fixup_f=
lags =3D bpf_insn_fault_unwinds(env, bpf_prog, i - 1) ?
e8732dace69fc6 Alexei Starovoitov               2026-12-01  2939  			      =
FIXUP_ARENA_UNWINDS : 0;
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  2940 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  2941  		switch =
(insn->code) {
622582786c9e04 Alexei Starovoitov               2014-05-13  2942  			/* ALU=
 */
622582786c9e04 Alexei Starovoitov               2014-05-13  2943  		case BP=
F_ALU | BPF_ADD | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2944  		case BP=
F_ALU | BPF_SUB | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2945  		case BP=
F_ALU | BPF_AND | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2946  		case BP=
F_ALU | BPF_OR | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2947  		case BP=
F_ALU | BPF_XOR | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2948  		case BP=
F_ALU64 | BPF_ADD | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2949  		case BP=
F_ALU64 | BPF_SUB | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2950  		case BP=
F_ALU64 | BPF_AND | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2951  		case BP=
F_ALU64 | BPF_OR | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  2952  		case BP=
F_ALU64 | BPF_XOR | BPF_X:
707e1331f52b0f Daniel Borkmann                  2026-10-13  2953  			emit_a=
lu_reg(&prog, BPF_OP(insn->code), dst_reg, src_reg,
74007cfc1f71e4 Brendan Jackman                  2021-01-14  2954  				     =
BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
622582786c9e04 Alexei Starovoitov               2014-05-13  2955  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  2956 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  2957  		case BP=
F_ALU64 | BPF_MOV | BPF_X:
770546ae9f4c1a Puranjay Mohan                   2024-03-24  2958  			if (in=
sn_is_cast_user(insn)) {
b878ba01b67adc Daniel Borkmann                  2026-10-13  2959  				/* mo=
v dst_reg32, src_reg32 to zero extend the low half */
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2960  				emit_=
mov_reg(&prog, false, dst_reg, src_reg);
2539ded0907602 Alexei Starovoitov               2026-12-05  2961  				/* mo=
v tmp, the high half of user_vm_start; or tmp, dst_reg */
2539ded0907602 Alexei Starovoitov               2026-12-05  2962  				emit_=
mov_imm64(&prog, tmp, user_vm_start >> 32, 0);
2539ded0907602 Alexei Starovoitov               2026-12-05  2963  				emit_=
alu_reg(&prog, BPF_OR, tmp, dst_reg, true);
b878ba01b67adc Daniel Borkmann                  2026-10-13  2964  				/* te=
st dst_reg32, dst_reg32; a NULL pointer stays NULL */
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2965  				maybe=
_emit_mod(&prog, dst_reg, dst_reg, false);
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2966  				EMIT2=
(0x85, add_2reg(0xC0, dst_reg, dst_reg));
2539ded0907602 Alexei Starovoitov               2026-12-05  2967  				/* cm=
ovne dst_reg, tmp */
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2968  				/* WA=
RNING: Intel swapped src/dst register encoding in CMOVcc !!! */
2539ded0907602 Alexei Starovoitov               2026-12-05  2969  				maybe=
_emit_mod(&prog, tmp, dst_reg, true);
2539ded0907602 Alexei Starovoitov               2026-12-05  2970  				EMIT3=
(0x0F, 0x45, add_2reg(0xC0, tmp, dst_reg));
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2971  				break;
7bdbf7446305cb Andrii Nakryiko                  2024-04-01  2972  			} else=
 if (insn_is_mov_percpu_addr(insn)) {
7bdbf7446305cb Andrii Nakryiko                  2024-04-01  2973  				/* mo=
v <dst>, <src> (if necessary) */
7bdbf7446305cb Andrii Nakryiko                  2024-04-01  2974  				EMIT_=
mov(dst_reg, src_reg);
1e9e0b85255e6e Andrii Nakryiko                  2024-04-03  2975  #ifdef CO=
NFIG_SMP
7bdbf7446305cb Andrii Nakryiko                  2024-04-01  2976  				/* ad=
d <dst>, gs:[<off>] */
5bbbce02e500d4 Vineet Gupta                     2026-08-14  2977  				EMIT2=
(0x65, add_2mod(0x48, 0, dst_reg));
462e5e2a5938d0 Alexei Starovoitov               2024-04-17  2978  				EMIT3=
(0x03, add_2reg(0x04, 0, dst_reg), 0x25);
1e9e0b85255e6e Andrii Nakryiko                  2024-04-03  2979  				EMIT(=
(u32)(unsigned long)&this_cpu_off, 4);
1e9e0b85255e6e Andrii Nakryiko                  2024-04-03  2980  #endif
7bdbf7446305cb Andrii Nakryiko                  2024-04-01  2981  				break;
2539ded0907602 Alexei Starovoitov               2026-12-05  2982  			} else=
 if (insn_is_may_goto_mov(insn)) {
2539ded0907602 Alexei Starovoitov               2026-12-05  2983  				emit_=
may_goto_mov(&prog, insn->off, insn, dst_reg);
2539ded0907602 Alexei Starovoitov               2026-12-05  2984  				break;
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2985  			}
142fd4d2dcf58b Alexei Starovoitov               2024-03-07  2986  			fallth=
rough;
622582786c9e04 Alexei Starovoitov               2014-05-13  2987  		case BP=
F_ALU | BPF_MOV | BPF_X:
8100928c881482 Yonghong Song                    2023-07-27  2988  			if (in=
sn->off =3D=3D 0)
4c38e2f386b4fc Daniel Borkmann                  2018-02-24  2989  				emit_=
mov_reg(&prog,
4c38e2f386b4fc Daniel Borkmann                  2018-02-24  2990  					    =
 BPF_CLASS(insn->code) =3D=3D BPF_ALU64,
4c38e2f386b4fc Daniel Borkmann                  2018-02-24  2991  					    =
 dst_reg, src_reg);
8100928c881482 Yonghong Song                    2023-07-27  2992  			else
8100928c881482 Yonghong Song                    2023-07-27  2993  				emit_=
movsx_reg(&prog, insn->off,
8100928c881482 Yonghong Song                    2023-07-27  2994  					    =
   BPF_CLASS(insn->code) =3D=3D BPF_ALU64,
8100928c881482 Yonghong Song                    2023-07-27  2995  					    =
   dst_reg, src_reg);
622582786c9e04 Alexei Starovoitov               2014-05-13  2996  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  2997 =20
e430f34ee5192c Alexei Starovoitov               2014-06-06  2998  			/* neg=
 dst */
622582786c9e04 Alexei Starovoitov               2014-05-13  2999  		case BP=
F_ALU | BPF_NEG:
622582786c9e04 Alexei Starovoitov               2014-05-13  3000  		case BP=
F_ALU64 | BPF_NEG:
707e1331f52b0f Daniel Borkmann                  2026-10-13  3001  			emit_n=
eg(&prog, dst_reg, BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
622582786c9e04 Alexei Starovoitov               2014-05-13  3002  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3003 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3004  		case BP=
F_ALU | BPF_ADD | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3005  		case BP=
F_ALU | BPF_SUB | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3006  		case BP=
F_ALU | BPF_AND | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3007  		case BP=
F_ALU | BPF_OR | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3008  		case BP=
F_ALU | BPF_XOR | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3009  		case BP=
F_ALU64 | BPF_ADD | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3010  		case BP=
F_ALU64 | BPF_SUB | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3011  		case BP=
F_ALU64 | BPF_AND | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3012  		case BP=
F_ALU64 | BPF_OR | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3013  		case BP=
F_ALU64 | BPF_XOR | BPF_K:
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3014  			if (BP=
F_OP(insn->code) =3D=3D BPF_AND &&
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3015  			    (i=
mm32 =3D=3D 0xff || imm32 =3D=3D 0xffff)) {
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3016  				/* mo=
vzx dst_reg, dst_reg8/16 */
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3017  				emit_=
movzx_reg(&prog, imm32 =3D=3D 0xff ? 8 : 16,
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3018  					    =
   dst_reg, dst_reg);
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3019  				break;
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3020  			}
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3021  			if (BP=
F_OP(insn->code) =3D=3D BPF_XOR && imm32 =3D=3D -1) {
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3022  				/* no=
t dst_reg */
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3023  				maybe=
_emit_1mod(&prog, dst_reg,
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3024  						BPF=
_CLASS(insn->code) =3D=3D BPF_ALU64);
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3025  				EMIT2=
(0xF7, add_1reg(0xD0, dst_reg));
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3026  				break;
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3027  			}
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3028 =20
707e1331f52b0f Daniel Borkmann                  2026-10-13  3029  			emit_a=
lu_imm(&prog, BPF_OP(insn->code), dst_reg, imm32,
6364d7d75a0e01 Jie Meng                         2021-10-06  3030  				     =
BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3031  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3032 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3033  		case BP=
F_ALU64 | BPF_MOV | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3034  		case BP=
F_ALU | BPF_MOV | BPF_K:
6fe8b9c1f41dfe Daniel Borkmann                  2018-02-24  3035  			emit_m=
ov_imm32(&prog, BPF_CLASS(insn->code) =3D=3D BPF_ALU64,
6fe8b9c1f41dfe Daniel Borkmann                  2018-02-24  3036  				     =
  dst_reg, imm32);
622582786c9e04 Alexei Starovoitov               2014-05-13  3037  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3038 =20
02ab695bb37ee9 Alexei Starovoitov               2014-09-04  3039  		case BP=
F_LD | BPF_IMM | BPF_DW:
6fe8b9c1f41dfe Daniel Borkmann                  2018-02-24  3040  			emit_m=
ov_imm64(&prog, dst_reg, insn[1].imm, insn[0].imm);
02ab695bb37ee9 Alexei Starovoitov               2014-09-04  3041  			insn++;
02ab695bb37ee9 Alexei Starovoitov               2014-09-04  3042  			i++;
02ab695bb37ee9 Alexei Starovoitov               2014-09-04  3043  			break;
02ab695bb37ee9 Alexei Starovoitov               2014-09-04  3044 =20
e430f34ee5192c Alexei Starovoitov               2014-06-06  3045  			/* dst=
 %=3D src, dst /=3D src, dst %=3D imm32, dst /=3D imm32 */
622582786c9e04 Alexei Starovoitov               2014-05-13  3046  		case BP=
F_ALU | BPF_MOD | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3047  		case BP=
F_ALU | BPF_DIV | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3048  		case BP=
F_ALU | BPF_MOD | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3049  		case BP=
F_ALU | BPF_DIV | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3050  		case BP=
F_ALU64 | BPF_MOD | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3051  		case BP=
F_ALU64 | BPF_DIV | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3052  		case BP=
F_ALU64 | BPF_MOD | BPF_K:
57a610f1c58fa4 Jie Meng                         2021-10-01  3053  		case BP=
F_ALU64 | BPF_DIV | BPF_K: {
57a610f1c58fa4 Jie Meng                         2021-10-01  3054  			bool i=
s64 =3D BPF_CLASS(insn->code) =3D=3D BPF_ALU64;
57a610f1c58fa4 Jie Meng                         2021-10-01  3055 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3056  			if (ds=
t_reg !=3D BPF_REG_0)
622582786c9e04 Alexei Starovoitov               2014-05-13  3057  				EMIT1=
(0x50); /* push rax */
57a610f1c58fa4 Jie Meng                         2021-10-01  3058  			if (ds=
t_reg !=3D BPF_REG_3)
622582786c9e04 Alexei Starovoitov               2014-05-13  3059  				EMIT1=
(0x52); /* push rdx */
622582786c9e04 Alexei Starovoitov               2014-05-13  3060 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3061  			if (BP=
F_SRC(insn->code) =3D=3D BPF_X) {
57a610f1c58fa4 Jie Meng                         2021-10-01  3062  				if (s=
rc_reg =3D=3D BPF_REG_0 ||
57a610f1c58fa4 Jie Meng                         2021-10-01  3063  				    s=
rc_reg =3D=3D BPF_REG_3) {
e430f34ee5192c Alexei Starovoitov               2014-06-06  3064  					/* m=
ov r11, src_reg */
e430f34ee5192c Alexei Starovoitov               2014-06-06  3065  					EMIT=
_mov(AUX_REG, src_reg);
57a610f1c58fa4 Jie Meng                         2021-10-01  3066  					src_=
reg =3D AUX_REG;
57a610f1c58fa4 Jie Meng                         2021-10-01  3067  				}
57a610f1c58fa4 Jie Meng                         2021-10-01  3068  			} else=
 {
e430f34ee5192c Alexei Starovoitov               2014-06-06  3069  				/* mo=
v r11, imm32 */
e430f34ee5192c Alexei Starovoitov               2014-06-06  3070  				EMIT3=
_off32(0x49, 0xC7, 0xC3, imm32);
57a610f1c58fa4 Jie Meng                         2021-10-01  3071  				src_r=
eg =3D AUX_REG;
57a610f1c58fa4 Jie Meng                         2021-10-01  3072  			}
622582786c9e04 Alexei Starovoitov               2014-05-13  3073 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3074  			if (ds=
t_reg !=3D BPF_REG_0)
e430f34ee5192c Alexei Starovoitov               2014-06-06  3075  				/* mo=
v rax, dst_reg */
57a610f1c58fa4 Jie Meng                         2021-10-01  3076  				emit_=
mov_reg(&prog, is64, BPF_REG_0, dst_reg);
622582786c9e04 Alexei Starovoitov               2014-05-13  3077 =20
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3078  			if (in=
sn->off =3D=3D 0) {
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3079  				/*
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3080  				 * xo=
r edx, edx
622582786c9e04 Alexei Starovoitov               2014-05-13  3081  				 * eq=
uivalent to 'xor rdx, rdx', but one byte less
d00a9dd21bdf79 Eric Dumazet                     2012-01-18  3082  				 */
707e1331f52b0f Daniel Borkmann                  2026-10-13  3083  				emit_=
mov_imm32(&prog, false, BPF_REG_3, 0);
622582786c9e04 Alexei Starovoitov               2014-05-13  3084 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3085  				/* di=
v src_reg */
6364d7d75a0e01 Jie Meng                         2021-10-06  3086  				maybe=
_emit_1mod(&prog, src_reg, is64);
57a610f1c58fa4 Jie Meng                         2021-10-01  3087  				EMIT2=
(0xF7, add_1reg(0xF0, src_reg));
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3088  			} else=
 {
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3089  				if (B=
PF_CLASS(insn->code) =3D=3D BPF_ALU)
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3090  					EMIT=
1(0x99); /* cdq */
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3091  				else
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3092  					EMIT=
2(0x48, 0x99); /* cqo */
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3093 =20
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3094  				/* id=
iv src_reg */
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3095  				maybe=
_emit_1mod(&prog, src_reg, is64);
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3096  				EMIT2=
(0xF7, add_1reg(0xF8, src_reg));
ec0e2da95f72d4 Yonghong Song                    2023-07-27  3097  			}
622582786c9e04 Alexei Starovoitov               2014-05-13  3098 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3099  			if (BP=
F_OP(insn->code) =3D=3D BPF_MOD &&
57a610f1c58fa4 Jie Meng                         2021-10-01  3100  			    ds=
t_reg !=3D BPF_REG_3)
57a610f1c58fa4 Jie Meng                         2021-10-01  3101  				/* mo=
v dst_reg, rdx */
57a610f1c58fa4 Jie Meng                         2021-10-01  3102  				emit_=
mov_reg(&prog, is64, dst_reg, BPF_REG_3);
57a610f1c58fa4 Jie Meng                         2021-10-01  3103  			else i=
f (BPF_OP(insn->code) =3D=3D BPF_DIV &&
57a610f1c58fa4 Jie Meng                         2021-10-01  3104  				 dst_=
reg !=3D BPF_REG_0)
57a610f1c58fa4 Jie Meng                         2021-10-01  3105  				/* mo=
v dst_reg, rax */
57a610f1c58fa4 Jie Meng                         2021-10-01  3106  				emit_=
mov_reg(&prog, is64, dst_reg, BPF_REG_0);
ffebe8b3e36979 Daniel Borkmann                  2026-11-08  3107 =20
57a610f1c58fa4 Jie Meng                         2021-10-01  3108  			if (ds=
t_reg !=3D BPF_REG_3)
622582786c9e04 Alexei Starovoitov               2014-05-13  3109  				EMIT1=
(0x5A); /* pop rdx */
57a610f1c58fa4 Jie Meng                         2021-10-01  3110  			if (ds=
t_reg !=3D BPF_REG_0)
622582786c9e04 Alexei Starovoitov               2014-05-13  3111  				EMIT1=
(0x58); /* pop rax */
aee636c4809fa5 Eric Dumazet                     2014-01-15  3112  			break;
57a610f1c58fa4 Jie Meng                         2021-10-01  3113  		}
622582786c9e04 Alexei Starovoitov               2014-05-13  3114 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3115  		case BP=
F_ALU | BPF_MUL | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3116  		case BP=
F_ALU64 | BPF_MUL | BPF_K:
eab118af696e3a Tianci Cao                       2026-10-23  3117  			if (bp=
f_insn_is_hmul(insn)) {
eab118af696e3a Tianci Cao                       2026-10-23  3118  				/* im=
ul/mul use AUX_REG as src. */
eab118af696e3a Tianci Cao                       2026-10-23  3119  				emit_=
mov_imm32(&prog, true, AUX_REG, imm32);
eab118af696e3a Tianci Cao                       2026-10-23  3120  				emit_=
hmul_aux(&prog, dst_reg,
eab118af696e3a Tianci Cao                       2026-10-23  3121  					    =
  insn->off =3D=3D BPF_SHMUL);
eab118af696e3a Tianci Cao                       2026-10-23  3122  				break;
eab118af696e3a Tianci Cao                       2026-10-23  3123  			}
eab118af696e3a Tianci Cao                       2026-10-23  3124 =20
36b383f5abc39f Daniel Borkmann                  2026-10-13  3125  			/*
36b383f5abc39f Daniel Borkmann                  2026-10-13  3126  			 * lea=
 for 3, 5 and 9, which LLVM leaves as a
36b383f5abc39f Daniel Borkmann                  2026-10-13  3127  			 * mul=
tiplication, but not for r13, which needs a
36b383f5abc39f Daniel Borkmann                  2026-10-13  3128  			 * dis=
placement as base and makes the lea a slow three
36b383f5abc39f Daniel Borkmann                  2026-10-13  3129  			 * ope=
rand form on Intel.
36b383f5abc39f Daniel Borkmann                  2026-10-13  3130  			 */
36b383f5abc39f Daniel Borkmann                  2026-10-13  3131  			if ((i=
mm32 =3D=3D 3 || imm32 =3D=3D 5 || imm32 =3D=3D 9) &&
36b383f5abc39f Daniel Borkmann                  2026-10-13  3132  			    !b=
ase_needs_disp(dst_reg)) {
36b383f5abc39f Daniel Borkmann                  2026-10-13  3133  				/* le=
a dst_reg, [dst_reg + dst_reg * (imm32 - 1)] */
36b383f5abc39f Daniel Borkmann                  2026-10-13  3134  				if (B=
PF_CLASS(insn->code) =3D=3D BPF_ALU64)
36b383f5abc39f Daniel Borkmann                  2026-10-13  3135  					EMIT=
1(add_3mod(0x48, dst_reg, dst_reg, dst_reg));
36b383f5abc39f Daniel Borkmann                  2026-10-13  3136  				else =
if (is_ereg(dst_reg))
36b383f5abc39f Daniel Borkmann                  2026-10-13  3137  					EMIT=
1(add_3mod(0x40, dst_reg, dst_reg, dst_reg));
36b383f5abc39f Daniel Borkmann                  2026-10-13  3138  				EMIT1=
(0x8D);
36b383f5abc39f Daniel Borkmann                  2026-10-13  3139  				emit_=
insn_suffix_SIB(&prog, dst_reg, dst_reg, dst_reg, 0,
36b383f5abc39f Daniel Borkmann                  2026-10-13  3140  						   =
  ilog2(imm32 - 1));
36b383f5abc39f Daniel Borkmann                  2026-10-13  3141  				break;
36b383f5abc39f Daniel Borkmann                  2026-10-13  3142  			}
36b383f5abc39f Daniel Borkmann                  2026-10-13  3143 =20
6364d7d75a0e01 Jie Meng                         2021-10-06  3144  			maybe_=
emit_mod(&prog, dst_reg, dst_reg,
6364d7d75a0e01 Jie Meng                         2021-10-06  3145  				     =
  BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
622582786c9e04 Alexei Starovoitov               2014-05-13  3146 =20
c0354077439bc9 Jie Meng                         2021-09-13  3147  			if (is=
_imm8(imm32))
c0354077439bc9 Jie Meng                         2021-09-13  3148  				/* im=
ul dst_reg, dst_reg, imm8 */
c0354077439bc9 Jie Meng                         2021-09-13  3149  				EMIT3=
(0x6B, add_2reg(0xC0, dst_reg, dst_reg),
c0354077439bc9 Jie Meng                         2021-09-13  3150  				     =
 imm32);
622582786c9e04 Alexei Starovoitov               2014-05-13  3151  			else
c0354077439bc9 Jie Meng                         2021-09-13  3152  				/* im=
ul dst_reg, dst_reg, imm32 */
c0354077439bc9 Jie Meng                         2021-09-13  3153  				EMIT2=
_off32(0x69,
c0354077439bc9 Jie Meng                         2021-09-13  3154  					    =
add_2reg(0xC0, dst_reg, dst_reg),
c0354077439bc9 Jie Meng                         2021-09-13  3155  					    =
imm32);
c0354077439bc9 Jie Meng                         2021-09-13  3156  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3157 =20
c0354077439bc9 Jie Meng                         2021-09-13  3158  		case BP=
F_ALU | BPF_MUL | BPF_X:
c0354077439bc9 Jie Meng                         2021-09-13  3159  		case BP=
F_ALU64 | BPF_MUL | BPF_X:
eab118af696e3a Tianci Cao                       2026-10-23  3160  			if (bp=
f_insn_is_hmul(insn)) {
eab118af696e3a Tianci Cao                       2026-10-23  3161  				/* im=
ul/mul use AUX_REG as src. */
eab118af696e3a Tianci Cao                       2026-10-23  3162  				emit_=
mov_reg(&prog, true, AUX_REG, src_reg);
eab118af696e3a Tianci Cao                       2026-10-23  3163  				emit_=
hmul_aux(&prog, dst_reg,
eab118af696e3a Tianci Cao                       2026-10-23  3164  					    =
  insn->off =3D=3D BPF_SHMUL);
eab118af696e3a Tianci Cao                       2026-10-23  3165  				break;
eab118af696e3a Tianci Cao                       2026-10-23  3166  			}
eab118af696e3a Tianci Cao                       2026-10-23  3167 =20
6364d7d75a0e01 Jie Meng                         2021-10-06  3168  			maybe_=
emit_mod(&prog, src_reg, dst_reg,
6364d7d75a0e01 Jie Meng                         2021-10-06  3169  				     =
  BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
622582786c9e04 Alexei Starovoitov               2014-05-13  3170 =20
c0354077439bc9 Jie Meng                         2021-09-13  3171  			/* imu=
l dst_reg, src_reg */
c0354077439bc9 Jie Meng                         2021-09-13  3172  			EMIT3(=
0x0F, 0xAF, add_2reg(0xC0, src_reg, dst_reg));
622582786c9e04 Alexei Starovoitov               2014-05-13  3173  			break;
c0354077439bc9 Jie Meng                         2021-09-13  3174 =20
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3175  			/* Shi=
fts */
622582786c9e04 Alexei Starovoitov               2014-05-13  3176  		case BP=
F_ALU | BPF_LSH | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3177  		case BP=
F_ALU | BPF_RSH | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3178  		case BP=
F_ALU | BPF_ARSH | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3179  		case BP=
F_ALU64 | BPF_LSH | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3180  		case BP=
F_ALU64 | BPF_RSH | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3181  		case BP=
F_ALU64 | BPF_ARSH | BPF_K:
707e1331f52b0f Daniel Borkmann                  2026-10-13  3182  			emit_s=
hift_imm(&prog, BPF_OP(insn->code), dst_reg,
707e1331f52b0f Daniel Borkmann                  2026-10-13  3183  				     =
  imm32, BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
622582786c9e04 Alexei Starovoitov               2014-05-13  3184  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3185 =20
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3186  		case BP=
F_ALU | BPF_LSH | BPF_X:
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3187  		case BP=
F_ALU | BPF_RSH | BPF_X:
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3188  		case BP=
F_ALU | BPF_ARSH | BPF_X:
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3189  		case BP=
F_ALU64 | BPF_LSH | BPF_X:
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3190  		case BP=
F_ALU64 | BPF_RSH | BPF_X:
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3191  		case BP=
F_ALU64 | BPF_ARSH | BPF_X:
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3192  			/*
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3193  			 * BMI=
2 shifts take the count from any register and,
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3194  			 * unl=
ike the cl forms, are a single uop on Intel, so
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3195  			 * pre=
fer them also when the count already is in rcx.
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3196  			 */
f2a5c00a80f145 Daniel Borkmann                  2026-10-13  3197  			if (bo=
ot_cpu_has(X86_FEATURE_BMI2)) {
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3198  				/* sh=
rx/sarx/shlx dst_reg, dst_reg, src_reg */
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3199  				bool =
w =3D (BPF_CLASS(insn->code) =3D=3D BPF_ALU64);
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3200  				u8 op;
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3201 =20
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3202  				switc=
h (BPF_OP(insn->code)) {
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3203  				case =
BPF_LSH:
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3204  					op =
=3D 1; /* prefix 0x66 */
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3205  					brea=
k;
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3206  				case =
BPF_RSH:
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3207  					op =
=3D 3; /* prefix 0xf2 */
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3208  					brea=
k;
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3209  				case =
BPF_ARSH:
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3210  					op =
=3D 2; /* prefix 0xf3 */
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3211  					brea=
k;
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3212  				}
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3213 =20
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3214  				emit_=
shiftx(&prog, dst_reg, src_reg, w, op);
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3215 =20
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3216  				break;
77d8f5d47bfbb5 Jie Meng                         2022-10-07  3217  			}
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3218 =20
81b35e7cad790e Jie Meng                         2022-10-07  3219  			if (sr=
c_reg !=3D BPF_REG_4) { /* common case */
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3220  				/* Ch=
eck for bad case when dst_reg =3D=3D rcx */
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3221  				if (d=
st_reg =3D=3D BPF_REG_4) {
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3222  					/* m=
ov r11, dst_reg */
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3223  					EMIT=
_mov(AUX_REG, dst_reg);
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3224  					dst_=
reg =3D AUX_REG;
81b35e7cad790e Jie Meng                         2022-10-07  3225  				} els=
e {
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3226  					EMIT=
1(0x51); /* push rcx */
81b35e7cad790e Jie Meng                         2022-10-07  3227  				}
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3228  				/* mo=
v rcx, src_reg */
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3229  				EMIT_=
mov(BPF_REG_4, src_reg);
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3230  			}
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3231 =20
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3232  			/* shl=
 %rax, %cl | shr %rax, %cl | sar %rax, %cl */
6364d7d75a0e01 Jie Meng                         2021-10-06  3233  			maybe_=
emit_1mod(&prog, dst_reg,
6364d7d75a0e01 Jie Meng                         2021-10-06  3234  					BPF_=
CLASS(insn->code) =3D=3D BPF_ALU64);
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3235 =20
e5f02caccfae94 Brendan Jackman                  2021-01-14  3236  			b3 =3D =
simple_alu_opcodes[BPF_OP(insn->code)];
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3237  			EMIT2(=
0xD3, add_1reg(b3, dst_reg));
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3238 =20
81b35e7cad790e Jie Meng                         2022-10-07  3239  			if (sr=
c_reg !=3D BPF_REG_4) {
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3240  				if (i=
nsn->dst_reg =3D=3D BPF_REG_4)
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3241  					/* m=
ov dst_reg, r11 */
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3242  					EMIT=
_mov(insn->dst_reg, AUX_REG);
81b35e7cad790e Jie Meng                         2022-10-07  3243  				else
81b35e7cad790e Jie Meng                         2022-10-07  3244  					EMIT=
1(0x59); /* pop rcx */
81b35e7cad790e Jie Meng                         2022-10-07  3245  			}
81b35e7cad790e Jie Meng                         2022-10-07  3246 =20
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3247  			break;
72b603ee8cfc6b Alexei Starovoitov               2014-08-25  3248 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3249  		case BP=
F_ALU | BPF_END | BPF_FROM_BE:
0845c3db7bf5c4 Yonghong Song                    2023-07-27  3250  		case BP=
F_ALU64 | BPF_END | BPF_FROM_LE:
e430f34ee5192c Alexei Starovoitov               2014-06-06  3251  			switch=
 (imm32) {
622582786c9e04 Alexei Starovoitov               2014-05-13  3252  			case 1=
6:
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3253  				/* Em=
it 'bswap eax' to swap lower 4 bytes */
e430f34ee5192c Alexei Starovoitov               2014-06-06  3254  				if (i=
s_ereg(dst_reg))
622582786c9e04 Alexei Starovoitov               2014-05-13  3255  					EMIT=
1(0x41);
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3256  				EMIT2=
(0x0F, add_1reg(0xC8, dst_reg));
343f845b375989 Alexei Starovoitov               2015-05-11  3257 =20
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3258  				/*
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3259  				 * Em=
it 'shr eax, 16' to move the swapped lower
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3260  				 * 2 =
bytes back down and zero extend
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3261  				 */
0847f6cb2e6aec Daniel Borkmann                  2026-10-13  3262  				emit_=
shift_imm(&prog, BPF_RSH, dst_reg, 16, false);
622582786c9e04 Alexei Starovoitov               2014-05-13  3263  				break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3264  			case 3=
2:
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3265  				/* Em=
it 'bswap eax' to swap lower 4 bytes */
e430f34ee5192c Alexei Starovoitov               2014-06-06  3266  				if (i=
s_ereg(dst_reg))
622582786c9e04 Alexei Starovoitov               2014-05-13  3267  					EMIT=
2(0x41, 0x0F);
622582786c9e04 Alexei Starovoitov               2014-05-13  3268  				else
622582786c9e04 Alexei Starovoitov               2014-05-13  3269  					EMIT=
1(0x0F);
e430f34ee5192c Alexei Starovoitov               2014-06-06  3270  				EMIT1=
(add_1reg(0xC8, dst_reg));
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3271  				break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3272  			case 6=
4:
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3273  				/* Em=
it 'bswap rax' to swap 8 bytes */
e430f34ee5192c Alexei Starovoitov               2014-06-06  3274  				EMIT3=
(add_1mod(0x48, dst_reg), 0x0F,
e430f34ee5192c Alexei Starovoitov               2014-06-06  3275  				     =
 add_1reg(0xC8, dst_reg));
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3276  				break;
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3277  			}
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3278  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3279 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3280  		case BP=
F_ALU | BPF_END | BPF_FROM_LE:
343f845b375989 Alexei Starovoitov               2015-05-11  3281  			switch=
 (imm32) {
343f845b375989 Alexei Starovoitov               2015-05-11  3282  			case 1=
6:
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3283  				/*
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3284  				 * Em=
it 'movzwl eax, ax' to zero extend 16-bit
343f845b375989 Alexei Starovoitov               2015-05-11  3285  				 * in=
to 64 bit
343f845b375989 Alexei Starovoitov               2015-05-11  3286  				 */
135b45cf05b9fc Daniel Borkmann                  2026-10-13  3287  				emit_=
movzx_reg(&prog, 16, dst_reg, dst_reg);
343f845b375989 Alexei Starovoitov               2015-05-11  3288  				break;
343f845b375989 Alexei Starovoitov               2015-05-11  3289  			case 3=
2:
a2c7a98301d9f9 Ingo Molnar                      2018-04-27  3290  				/* Em=
it 'mov eax, eax' to clear upper 32-bits */
343f845b375989 Alexei Starovoitov               2015-05-11  3291  				if (i=
s_ereg(dst_reg))
343f845b375989 Alexei Starovoitov               2015-05-11  3292  					EMIT=
1(0x45);
343f845b375989 Alexei Starovoitov               2015-05-11  3293  				EMIT2=
(0x89, add_2reg(0xC0, dst_reg, dst_reg));
343f845b375989 Alexei Starovoitov               2015-05-11  3294  				break;
343f845b375989 Alexei Starovoitov               2015-05-11  3295  			case 6=
4:
343f845b375989 Alexei Starovoitov               2015-05-11  3296  				/* no=
p */
343f845b375989 Alexei Starovoitov               2015-05-11  3297  				break;
343f845b375989 Alexei Starovoitov               2015-05-11  3298  			}
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3299  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3300 =20
f5e81d11175015 Daniel Borkmann                  2021-07-13  3301  			/* spe=
culation barrier */
f5e81d11175015 Daniel Borkmann                  2021-07-13  3302  		case BP=
F_ST | BPF_NOSPEC:
87c87ecd00c54e Peter Zijlstra                   2021-10-26  3303  			EMIT_L=
FENCE();
f5e81d11175015 Daniel Borkmann                  2021-07-13  3304  			break;
f5e81d11175015 Daniel Borkmann                  2021-07-13  3305 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3306  		case BP=
F_ST | BPF_MEM | BPF_B:
622582786c9e04 Alexei Starovoitov               2014-05-13  3307  		case BP=
F_ST | BPF_MEM | BPF_H:
622582786c9e04 Alexei Starovoitov               2014-05-13  3308  		case BP=
F_ST | BPF_MEM | BPF_W:
622582786c9e04 Alexei Starovoitov               2014-05-13  3309  		case BP=
F_ST | BPF_MEM | BPF_DW:
1298d494a71dbc Alexei Starovoitov               2026-11-04  3310  			if (ds=
t_reg =3D=3D BPF_REG_PARAMS && insn->off =3D=3D -8 && !arena_sp) {
324c3ca6eed6fb Yonghong Song                    2026-05-12  3311  				/* Ar=
g 6: store immediate in r9 register */
b3b45e9d72dfdc Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3312) 				=
emit_mov_imm64(&prog, X86_REG_R9, imm32 >> 31,
b3b45e9d72dfdc Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3313) 				=
	       imm32);
324c3ca6eed6fb Yonghong Song                    2026-05-12  3314  				break;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3315  			}
b3b45e9d72dfdc Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3316) 			i=
nsn_off =3D insn->off;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3317  			if (ds=
t_reg =3D=3D BPF_REG_PARAMS) {
324c3ca6eed6fb Yonghong Song                    2026-05-12  3318  				/*
324c3ca6eed6fb Yonghong Song                    2026-05-12  3319  				 * Ar=
gs 7+: reverse BPF negative offsets to
324c3ca6eed6fb Yonghong Song                    2026-05-12  3320  				 * x8=
6 positive rsp offsets.
324c3ca6eed6fb Yonghong Song                    2026-05-12  3321  				 * BP=
F off=3D-16 =E2=86=92 [rsp+0], off=3D-24 =E2=86=92 [rsp+8], ...
324c3ca6eed6fb Yonghong Song                    2026-05-12  3322  				 */
b3b45e9d72dfdc Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3323) 				=
insn_off =3D outgoing_arg_base - outgoing_rsp -
1298d494a71dbc Alexei Starovoitov               2026-11-04  3324  					   i=
nsn_off - (arena_sp ? 8 : 16);
324c3ca6eed6fb Yonghong Song                    2026-05-12  3325  				dst_r=
eg =3D BPF_REG_FP;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3326  			}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3327) 			i=
f (!accesses_stack_only) {
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3328) 				=
err =3D emit_kasan_check(env, &prog, dst_reg,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3329) 				=
		       insn_off,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3330) 				=
		       BPF_SIZE(insn->code), ip,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3331) 				=
		       true);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3332) 				=
if (err)
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3333) 				=
	return err;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3334) 			}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3335)=20
b3b45e9d72dfdc Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3336) 			e=
mit_st(&prog, insn, dst_reg, insn_off);
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3337  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3338 =20
e430f34ee5192c Alexei Starovoitov               2014-06-06  3339  			/* STX=
: *(u8*)(dst_reg + off) =3D src_reg */
622582786c9e04 Alexei Starovoitov               2014-05-13  3340  		case BP=
F_STX | BPF_MEM | BPF_B:
622582786c9e04 Alexei Starovoitov               2014-05-13  3341  		case BP=
F_STX | BPF_MEM | BPF_H:
622582786c9e04 Alexei Starovoitov               2014-05-13  3342  		case BP=
F_STX | BPF_MEM | BPF_W:
622582786c9e04 Alexei Starovoitov               2014-05-13  3343  		case BP=
F_STX | BPF_MEM | BPF_DW:
1298d494a71dbc Alexei Starovoitov               2026-11-04  3344  			if (ds=
t_reg =3D=3D BPF_REG_PARAMS && insn->off =3D=3D -8 && !arena_sp) {
324c3ca6eed6fb Yonghong Song                    2026-05-12  3345  				/* Ar=
g 6: store register value in r9 */
324c3ca6eed6fb Yonghong Song                    2026-05-12  3346  				EMIT_=
mov(X86_REG_R9, src_reg);
324c3ca6eed6fb Yonghong Song                    2026-05-12  3347  				break;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3348  			}
324c3ca6eed6fb Yonghong Song                    2026-05-12  3349  			insn_o=
ff =3D insn->off;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3350  			if (ds=
t_reg =3D=3D BPF_REG_PARAMS) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  3351  				insn_=
off =3D outgoing_arg_base - outgoing_rsp - insn_off -
1298d494a71dbc Alexei Starovoitov               2026-11-04  3352  					   (=
arena_sp ? 8 : 16);
324c3ca6eed6fb Yonghong Song                    2026-05-12  3353  				dst_r=
eg =3D BPF_REG_FP;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3354  			}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3355) 			i=
f (!accesses_stack_only) {
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3356) 				=
err =3D emit_kasan_check(env, &prog, dst_reg,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3357) 				=
		       insn_off,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3358) 				=
		       BPF_SIZE(insn->code), ip,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3359) 				=
		       true);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3360) 				=
if (err)
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3361) 				=
	return err;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3362) 			}
324c3ca6eed6fb Yonghong Song                    2026-05-12  3363  			emit_s=
tx(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn_off);
622582786c9e04 Alexei Starovoitov               2014-05-13  3364  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3365 =20
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3366  		case BP=
F_ST | BPF_PROBE_MEM32 | BPF_B:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3367  		case BP=
F_ST | BPF_PROBE_MEM32 | BPF_H:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3368  		case BP=
F_ST | BPF_PROBE_MEM32 | BPF_W:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3369  		case BP=
F_ST | BPF_PROBE_MEM32 | BPF_DW:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3370  			start_=
of_ldx =3D prog;
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3371  			emit_s=
t_r12(&prog, BPF_SIZE(insn->code), dst_reg, insn->off, insn->imm);
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3372  			goto p=
opulate_extable;
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3373 =20
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3374  			/* LDX=
: dst_reg =3D *(u8*)(src_reg + r12 + off) */
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3375  		case BP=
F_LDX | BPF_PROBE_MEM32 | BPF_B:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3376  		case BP=
F_LDX | BPF_PROBE_MEM32 | BPF_H:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3377  		case BP=
F_LDX | BPF_PROBE_MEM32 | BPF_W:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3378  		case BP=
F_LDX | BPF_PROBE_MEM32 | BPF_DW:
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3379  		case BP=
F_LDX | BPF_PROBE_MEM32SX | BPF_B:
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3380  		case BP=
F_LDX | BPF_PROBE_MEM32SX | BPF_H:
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3381  		case BP=
F_LDX | BPF_PROBE_MEM32SX | BPF_W:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3382  		case BP=
F_STX | BPF_PROBE_MEM32 | BPF_B:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3383  		case BP=
F_STX | BPF_PROBE_MEM32 | BPF_H:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3384  		case BP=
F_STX | BPF_PROBE_MEM32 | BPF_W:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3385  		case BP=
F_STX | BPF_PROBE_MEM32 | BPF_DW:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3386  			start_=
of_ldx =3D prog;
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3387  			if (BP=
F_CLASS(insn->code) =3D=3D BPF_LDX) {
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3388  				if (B=
PF_MODE(insn->code) =3D=3D BPF_PROBE_MEM32SX)
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3389  					emit=
_ldsx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3390  				else
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3391  					emit=
_ldx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3392  			} else=
 {
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3393  				emit_=
stx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
a91ae3c8931164 Kumar Kartikeya Dwivedi          2025-09-23  3394  			}
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3395  populate_=
extable:
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3396  			{
5c5240d020615f Puranjay Mohan                   2025-09-11  3397  				u32 a=
rena_reg, fixup_reg;
cf92a108601a3f Daniel Borkmann                  2026-08-11  3398  				bool =
is_write;
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3399 =20
5c5240d020615f Puranjay Mohan                   2025-09-11  3400  				/*
5c5240d020615f Puranjay Mohan                   2025-09-11  3401  				 * sr=
c_reg/dst_reg holds the address in the arena region with upper
5c5240d020615f Puranjay Mohan                   2025-09-11  3402  				 * 32=
-bits being zero because of a preceding addr_space_cast(r<n>,
5c5240d020615f Puranjay Mohan                   2025-09-11  3403  				 * 0x=
0, 0x1) instruction. This address is adjusted with the addition
5c5240d020615f Puranjay Mohan                   2025-09-11  3404  				 * of=
 arena_vm_start (see the implementation of BPF_PROBE_MEM32 and
5c5240d020615f Puranjay Mohan                   2025-09-11  3405  				 * BP=
F_PROBE_ATOMIC) before being used for the memory access. Pass
5c5240d020615f Puranjay Mohan                   2025-09-11  3406  				 * th=
e reg holding the unmodified 32-bit address to
5c5240d020615f Puranjay Mohan                   2025-09-11  3407  				 * ex=
_handler_bpf().
4cf8def58b779a Daniel Borkmann                  2026-08-06  3408  				 *
4cf8def58b779a Daniel Borkmann                  2026-08-06  3409  				 * A =
load-acquire is of BPF_STX class, but reads from src_reg
4cf8def58b779a Daniel Borkmann                  2026-08-06  3410  				 * in=
to dst_reg like a BPF_LDX does, hence it must not be
4cf8def58b779a Daniel Borkmann                  2026-08-06  3411  				 * tr=
eated as a store here.
5c5240d020615f Puranjay Mohan                   2025-09-11  3412  				 */
4cf8def58b779a Daniel Borkmann                  2026-08-06  3413  				if (B=
PF_CLASS(insn->code) =3D=3D BPF_LDX ||
4cf8def58b779a Daniel Borkmann                  2026-08-06  3414  				    b=
pf_atomic_is_load_acq(insn)) {
5c5240d020615f Puranjay Mohan                   2025-09-11  3415  					aren=
a_reg =3D reg2pt_regs[src_reg];
5c5240d020615f Puranjay Mohan                   2025-09-11  3416  					fixu=
p_reg =3D reg2pt_regs[dst_reg];
cf92a108601a3f Daniel Borkmann                  2026-08-11  3417  					is_w=
rite =3D false;
5c5240d020615f Puranjay Mohan                   2025-09-11  3418  				} els=
e {
cf92a108601a3f Daniel Borkmann                  2026-08-11  3419  					/*
cf92a108601a3f Daniel Borkmann                  2026-08-11  3420  					 * A=
 store has no destination register to clear,
cf92a108601a3f Daniel Borkmann                  2026-08-11  3421  					 * e=
xcept for a read-modify-write with BPF_FETCH,
cf92a108601a3f Daniel Borkmann                  2026-08-11  3422  					 * w=
hich also reads the old value into src_reg, or
cf92a108601a3f Daniel Borkmann                  2026-08-11  3423  					 * i=
nto r0 for a BPF_CMPXCHG. Either way the access
cf92a108601a3f Daniel Borkmann                  2026-08-11  3424  					 * i=
s still reported as a write.
cf92a108601a3f Daniel Borkmann                  2026-08-11  3425  					 */
cf92a108601a3f Daniel Borkmann                  2026-08-11  3426  					int =
load_reg =3D bpf_atomic_load_reg(insn);
cf92a108601a3f Daniel Borkmann                  2026-08-11  3427 =20
5c5240d020615f Puranjay Mohan                   2025-09-11  3428  					aren=
a_reg =3D reg2pt_regs[dst_reg];
cf92a108601a3f Daniel Borkmann                  2026-08-11  3429  					fixu=
p_reg =3D load_reg < 0 ? DONT_CLEAR :
cf92a108601a3f Daniel Borkmann                  2026-08-11  3430  						   =
 reg2pt_regs[load_reg];
cf92a108601a3f Daniel Borkmann                  2026-08-11  3431  					is_w=
rite =3D true;
5c5240d020615f Puranjay Mohan                   2025-09-11  3432  				}
5c5240d020615f Puranjay Mohan                   2025-09-11  3433 =20
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3434  				err =
=3D emit_arena_exentry(bpf_prog, image, rw_image, &excnt,
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3435  							 i=
mage + proglen + (start_of_ldx - temp),
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3436  							 p=
rog - start_of_ldx, fixup_reg, arena_reg,
e8732dace69fc6 Alexei Starovoitov               2026-12-01  3437  							 (=
is_write ? FIXUP_ARENA_WRITE : 0) |
2539ded0907602 Alexei Starovoitov               2026-12-05  3438  							 f=
ixup_flags, insn->off);
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3439  				if (e=
rr)
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3440  					retu=
rn err;
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3441  			}
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3442  			break;
2fe99eb0ccf2bb Alexei Starovoitov               2024-03-07  3443 =20
e430f34ee5192c Alexei Starovoitov               2014-06-06  3444  			/* LDX=
: dst_reg =3D *(u8*)(src_reg + off) */
622582786c9e04 Alexei Starovoitov               2014-05-13  3445  		case BP=
F_LDX | BPF_MEM | BPF_B:
3dec541b2e632d Alexei Starovoitov               2019-10-15  3446  		case BP=
F_LDX | BPF_PROBE_MEM | BPF_B:
622582786c9e04 Alexei Starovoitov               2014-05-13  3447  		case BP=
F_LDX | BPF_MEM | BPF_H:
3dec541b2e632d Alexei Starovoitov               2019-10-15  3448  		case BP=
F_LDX | BPF_PROBE_MEM | BPF_H:
622582786c9e04 Alexei Starovoitov               2014-05-13  3449  		case BP=
F_LDX | BPF_MEM | BPF_W:
3dec541b2e632d Alexei Starovoitov               2019-10-15  3450  		case BP=
F_LDX | BPF_PROBE_MEM | BPF_W:
622582786c9e04 Alexei Starovoitov               2014-05-13  3451  		case BP=
F_LDX | BPF_MEM | BPF_DW:
3dec541b2e632d Alexei Starovoitov               2019-10-15  3452  		case BP=
F_LDX | BPF_PROBE_MEM | BPF_DW:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3453  			/* LDX=
S: dst_reg =3D *(s8*)(src_reg + off) */
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3454  		case BP=
F_LDX | BPF_MEMSX | BPF_B:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3455  		case BP=
F_LDX | BPF_MEMSX | BPF_H:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3456  		case BP=
F_LDX | BPF_MEMSX | BPF_W:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3457  		case BP=
F_LDX | BPF_PROBE_MEMSX | BPF_B:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3458  		case BP=
F_LDX | BPF_PROBE_MEMSX | BPF_H:
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3459  		case BP=
F_LDX | BPF_PROBE_MEMSX | BPF_W:
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3460  			insn_o=
ff =3D insn->off;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3461  			if (sr=
c_reg =3D=3D BPF_REG_PARAMS) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  3462  				if (i=
nsn_off =3D=3D 8 && !arena_sp) {
324c3ca6eed6fb Yonghong Song                    2026-05-12  3463  					/* I=
ncoming arg 6: read from r9 */
324c3ca6eed6fb Yonghong Song                    2026-05-12  3464  					EMIT=
_mov(dst_reg, X86_REG_R9);
324c3ca6eed6fb Yonghong Song                    2026-05-12  3465  					brea=
k;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3466  				}
1298d494a71dbc Alexei Starovoitov               2026-11-04  3467  				if (a=
rena_sp)
1298d494a71dbc Alexei Starovoitov               2026-11-04  3468  					insn=
_off +=3D 8;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3469  				src_r=
eg =3D BPF_REG_FP;
324c3ca6eed6fb Yonghong Song                    2026-05-12  3470  				/*
324c3ca6eed6fb Yonghong Song                    2026-05-12  3471  				 * In=
coming args 7+: native_off =3D=3D bpf_off
324c3ca6eed6fb Yonghong Song                    2026-05-12  3472  				 * (r=
11+16 =E2=86=92 [rbp+16], r11+24 =E2=86=92 [rbp+24], ...)
324c3ca6eed6fb Yonghong Song                    2026-05-12  3473  				 * No=
 offset adjustment needed.
324c3ca6eed6fb Yonghong Song                    2026-05-12  3474  				 */
324c3ca6eed6fb Yonghong Song                    2026-05-12  3475  			}
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3476 =20
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3477  			if (BP=
F_MODE(insn->code) =3D=3D BPF_PROBE_MEM ||
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3478  			    BP=
F_MODE(insn->code) =3D=3D BPF_PROBE_MEMSX) {
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3479  				/* Co=
nservatively check that src_reg + insn->off is a kernel address:
b599d7d26d6ad1 Puranjay Mohan                   2024-04-24  3480  				 *   =
src_reg + insn->off > TASK_SIZE_MAX + PAGE_SIZE
b599d7d26d6ad1 Puranjay Mohan                   2024-04-24  3481  				 *   =
and
b599d7d26d6ad1 Puranjay Mohan                   2024-04-24  3482  				 *   =
src_reg + insn->off < VSYSCALL_ADDR
181576ebd87d90 Daniel Borkmann                  2026-10-13  3483  				 *
181576ebd87d90 Daniel Borkmann                  2026-10-13  3484  				 * Th=
e check is done on src_reg + insn->off - VSYSCALL_ADDR
181576ebd87d90 Daniel Borkmann                  2026-10-13  3485  				 * ag=
ainst the next power of two above the limit. Addresses
181576ebd87d90 Daniel Borkmann                  2026-10-13  3486  				 * be=
tween the limit and that power of two are non-canonical
181576ebd87d90 Daniel Borkmann                  2026-10-13  3487  				 * an=
d would fault anyway, so they get zeroed a bit earlier.
588a25e92458c6 Alexei Starovoitov               2021-12-14  3488  				 */
588a25e92458c6 Alexei Starovoitov               2021-12-14  3489 =20
b599d7d26d6ad1 Puranjay Mohan                   2024-04-24  3490  				u64 l=
imit =3D TASK_SIZE_MAX + PAGE_SIZE - VSYSCALL_ADDR;
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3491  				u8 *e=
nd_of_jmp;
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3492 =20
74309a9294a749 Daniel Borkmann                  2026-10-13  3493  				/*
2539ded0907602 Alexei Starovoitov               2026-12-05  3494  				 * le=
a tmp, [src_reg + insn->off - VSYSCALL_ADDR]
74309a9294a749 Daniel Borkmann                  2026-10-13  3495  				 *
74309a9294a749 Daniel Borkmann                  2026-10-13  3496  				 * VS=
YSCALL_ADDR is a small negative number, so the
74309a9294a749 Daniel Borkmann                  2026-10-13  3497  				 * wh=
ole offset fits into the 32-bit displacement.
74309a9294a749 Daniel Borkmann                  2026-10-13  3498  				 */
74309a9294a749 Daniel Borkmann                  2026-10-13  3499  				BUILD=
_BUG_ON((long)(s32)VSYSCALL_ADDR !=3D (long)VSYSCALL_ADDR);
2539ded0907602 Alexei Starovoitov               2026-12-05  3500  				EMIT2=
(add_2mod(0x48, src_reg, tmp), 0x8D);
2539ded0907602 Alexei Starovoitov               2026-12-05  3501  				emit_=
insn_suffix(&prog, src_reg, tmp,
74309a9294a749 Daniel Borkmann                  2026-10-13  3502  						 in=
sn->off - (s32)VSYSCALL_ADDR);
b599d7d26d6ad1 Puranjay Mohan                   2024-04-24  3503 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  3504  				/* sh=
r tmp, fls64(limit) */
2539ded0907602 Alexei Starovoitov               2026-12-05  3505  				emit_=
shift_imm(&prog, BPF_RSH, tmp, fls64(limit), true);
588a25e92458c6 Alexei Starovoitov               2021-12-14  3506 =20
181576ebd87d90 Daniel Borkmann                  2026-10-13  3507  				/* if=
 not zero, goto load */
181576ebd87d90 Daniel Borkmann                  2026-10-13  3508  				EMIT2=
(X86_JNE, 0);
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3509  				end_o=
f_jmp =3D prog;
588a25e92458c6 Alexei Starovoitov               2021-12-14  3510 =20
4c5de127598e1b Alexei Starovoitov               2021-02-01  3511  				/* xo=
r dst_reg, dst_reg */
4c5de127598e1b Alexei Starovoitov               2021-02-01  3512  				emit_=
mov_imm32(&prog, false, dst_reg, 0);
4c5de127598e1b Alexei Starovoitov               2021-02-01  3513  				/* jm=
p byte_after_ldx */
4c5de127598e1b Alexei Starovoitov               2021-02-01  3514  				EMIT2=
(0xEB, 0);
4c5de127598e1b Alexei Starovoitov               2021-02-01  3515 =20
181576ebd87d90 Daniel Borkmann                  2026-10-13  3516  				/* po=
pulate jmp_offset for JNE above to jump to start_of_ldx */
4c5de127598e1b Alexei Starovoitov               2021-02-01  3517  				start=
_of_ldx =3D prog;
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3518  				end_o=
f_jmp[-1] =3D start_of_ldx - end_of_jmp;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3519) 			}=
 else if (!accesses_stack_only) {
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3520) 				=
err =3D emit_kasan_check(env, &prog, src_reg,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3521) 				=
		       insn_off,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3522) 				=
		       BPF_SIZE(insn->code), ip,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3523) 				=
		       false);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3524) 				=
if (err)
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3525) 				=
	return err;
4c5de127598e1b Alexei Starovoitov               2021-02-01  3526  			}
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3527  			if (BP=
F_MODE(insn->code) =3D=3D BPF_PROBE_MEMSX ||
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3528  			    BP=
F_MODE(insn->code) =3D=3D BPF_MEMSX)
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3529  				emit_=
ldsx(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn_off);
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3530  			else
90156f4bfa21ad Dave Marchevsky                  2022-12-16  3531  				emit_=
ldx(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn_off);
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3532  			if (BP=
F_MODE(insn->code) =3D=3D BPF_PROBE_MEM ||
1f9a1ea821ff25 Yonghong Song                    2023-07-27  3533  			    BP=
F_MODE(insn->code) =3D=3D BPF_PROBE_MEMSX) {
3dec541b2e632d Alexei Starovoitov               2019-10-15  3534  				struc=
t exception_table_entry *ex;
328aac5ecd119e Ravi Bangoria                    2021-06-22  3535  				u8 *_=
insn =3D image + proglen + (start_of_ldx - temp);
3dec541b2e632d Alexei Starovoitov               2019-10-15  3536  				s64 d=
elta;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3537 =20
4c5de127598e1b Alexei Starovoitov               2021-02-01  3538  				/* po=
pulate jmp_offset for JMP above */
4c5de127598e1b Alexei Starovoitov               2021-02-01  3539  				start=
_of_ldx[-1] =3D prog - start_of_ldx;
4c5de127598e1b Alexei Starovoitov               2021-02-01  3540 =20
3dec541b2e632d Alexei Starovoitov               2019-10-15  3541  				if (!=
bpf_prog->aux->extable)
3dec541b2e632d Alexei Starovoitov               2019-10-15  3542  					brea=
k;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3543 =20
3dec541b2e632d Alexei Starovoitov               2019-10-15  3544  				if (e=
xcnt >=3D bpf_prog->aux->num_exentries) {
3dec541b2e632d Alexei Starovoitov               2019-10-15  3545  					pr_e=
rr("ex gen bug\n");
3dec541b2e632d Alexei Starovoitov               2019-10-15  3546  					retu=
rn -EFAULT;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3547  				}
3dec541b2e632d Alexei Starovoitov               2019-10-15  3548  				ex =
=3D &bpf_prog->aux->extable[excnt++];
3dec541b2e632d Alexei Starovoitov               2019-10-15  3549 =20
3dec541b2e632d Alexei Starovoitov               2019-10-15  3550  				delta=
 =3D _insn - (u8 *)&ex->insn;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3551  				if (!=
is_simm32(delta)) {
3dec541b2e632d Alexei Starovoitov               2019-10-15  3552  					pr_e=
rr("extable->insn doesn't fit into 32-bit\n");
3dec541b2e632d Alexei Starovoitov               2019-10-15  3553  					retu=
rn -EFAULT;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3554  				}
1022a5498f6f74 Song Liu                         2022-02-04  3555  				/* sw=
itch ex to rw buffer for writes */
1022a5498f6f74 Song Liu                         2022-02-04  3556  				ex =
=3D (void *)rw_image + ((void *)ex - (void *)image);
1022a5498f6f74 Song Liu                         2022-02-04  3557 =20
3dec541b2e632d Alexei Starovoitov               2019-10-15  3558  				ex->i=
nsn =3D delta;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3559 =20
4b5305decc8436 Peter Zijlstra                   2021-11-10  3560  				ex->d=
ata =3D EX_TYPE_BPF;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3561 =20
3dec541b2e632d Alexei Starovoitov               2019-10-15  3562  				if (d=
st_reg > BPF_REG_9) {
3dec541b2e632d Alexei Starovoitov               2019-10-15  3563  					pr_e=
rr("verifier error\n");
3dec541b2e632d Alexei Starovoitov               2019-10-15  3564  					retu=
rn -EFAULT;
3dec541b2e632d Alexei Starovoitov               2019-10-15  3565  				}
3dec541b2e632d Alexei Starovoitov               2019-10-15  3566  				/*
3dec541b2e632d Alexei Starovoitov               2019-10-15  3567  				 * Co=
mpute size of x86 insn and its target dest x86 register.
3dec541b2e632d Alexei Starovoitov               2019-10-15  3568  				 * ex=
_handler_bpf() will use lower 8 bits to adjust
3dec541b2e632d Alexei Starovoitov               2019-10-15  3569  				 * pt=
_regs->ip to jump over this x86 instruction
3dec541b2e632d Alexei Starovoitov               2019-10-15  3570  				 * an=
d upper bits to figure out which pt_regs to zero out.
3dec541b2e632d Alexei Starovoitov               2019-10-15  3571  				 * En=
d result: x86 insn "mov rbx, qword ptr [rax+0x14]"
3dec541b2e632d Alexei Starovoitov               2019-10-15  3572  				 * of=
 4 bytes will be ignored and rbx will be zero inited.
3dec541b2e632d Alexei Starovoitov               2019-10-15  3573  				 */
5c5240d020615f Puranjay Mohan                   2025-09-11  3574  				ex->f=
ixup =3D FIELD_PREP(FIXUP_INSN_LEN_MASK, prog - start_of_ldx) |
5c5240d020615f Puranjay Mohan                   2025-09-11  3575  					    =
FIELD_PREP(FIXUP_REG_MASK, reg2pt_regs[dst_reg]);
3dec541b2e632d Alexei Starovoitov               2019-10-15  3576  			}
0a14842f5a3c0e Eric Dumazet                     2011-04-20  3577  			break;
622582786c9e04 Alexei Starovoitov               2014-05-13  3578 =20
5341c9a4d83300 Peilin Ye                        2025-03-04  3579  		case BP=
F_STX | BPF_ATOMIC | BPF_B:
5341c9a4d83300 Peilin Ye                        2025-03-04  3580  		case BP=
F_STX | BPF_ATOMIC | BPF_H:
5341c9a4d83300 Peilin Ye                        2025-03-04  3581  			if (!b=
pf_atomic_is_load_store(insn)) {
5341c9a4d83300 Peilin Ye                        2025-03-04  3582  				pr_er=
r("bpf_jit: 1- and 2-byte RMW atomics are not supported\n");
5341c9a4d83300 Peilin Ye                        2025-03-04  3583  				retur=
n -EFAULT;
5341c9a4d83300 Peilin Ye                        2025-03-04  3584  			}
5341c9a4d83300 Peilin Ye                        2025-03-04  3585  			fallth=
rough;
91c960b0056672 Brendan Jackman                  2021-01-14  3586  		case BP=
F_STX | BPF_ATOMIC | BPF_W:
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3587) 		ca=
se BPF_STX | BPF_ATOMIC | BPF_DW: {
b29dd96b905f3d Brendan Jackman                  2021-02-16  3588  			u32 re=
al_src_reg =3D src_reg;
ced185824c89b6 Johan Almbladh                   2021-09-27  3589  			u32 re=
al_dst_reg =3D dst_reg;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3590  			bool i=
s_atomic_fetch =3D is_atomic_fetch_op(insn);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3591) 			u=
8 *old_prog;
981f94c3e92146 Brendan Jackman                  2021-01-14  3592 =20
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3593  			if (is=
_atomic_fetch) {
981f94c3e92146 Brendan Jackman                  2021-01-14  3594  				/* Wi=
ll need RAX as a CMPXCHG operand so save R0 */
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3595) 				=
old_prog =3D prog;
981f94c3e92146 Brendan Jackman                  2021-01-14  3596  				emit_=
mov_reg(&prog, true, BPF_REG_AX, BPF_REG_0);
b29dd96b905f3d Brendan Jackman                  2021-02-16  3597  				if (s=
rc_reg =3D=3D BPF_REG_0)
b29dd96b905f3d Brendan Jackman                  2021-02-16  3598  					real=
_src_reg =3D BPF_REG_AX;
ced185824c89b6 Johan Almbladh                   2021-09-27  3599  				if (d=
st_reg =3D=3D BPF_REG_0)
ced185824c89b6 Johan Almbladh                   2021-09-27  3600  					real=
_dst_reg =3D BPF_REG_AX;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3601) 				=
ip +=3D (prog - old_prog);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3602) 			}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3603) 			i=
f (!bpf_atomic_is_load_store(insn)) {
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3604) 				=
if (!accesses_stack_only) {
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3605) 				=
	err =3D emit_kasan_check(
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3606) 				=
		env, &prog, real_dst_reg,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3607) 				=
		insn->off, BPF_SIZE(insn->code),
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3608) 				=
		ip, true);
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3609) 				=
	if (err)
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3610) 				=
		return err;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3611) 				}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3612) 			}
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3613) 			i=
f (is_atomic_fetch) {
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3614  				err =
=3D emit_atomic_fetch_rmw(&prog, insn, real_dst_reg,
2539ded0907602 Alexei Starovoitov               2026-12-05  3615  							  =
  real_src_reg, AUX_REG, -1, NULL);
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3616  				if (e=
rr)
981f94c3e92146 Brendan Jackman                  2021-01-14  3617  					retu=
rn err;
981f94c3e92146 Brendan Jackman                  2021-01-14  3618  				break;
981f94c3e92146 Brendan Jackman                  2021-01-14  3619  			}
981f94c3e92146 Brendan Jackman                  2021-01-14  3620 =20
5341c9a4d83300 Peilin Ye                        2025-03-04  3621  			if (bp=
f_atomic_is_load_store(insn))
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3622) 				=
err =3D emit_atomic_ld_st(env, &prog, insn, ip,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3623) 				=
			dst_reg, src_reg,
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3624) 				=
			accesses_stack_only);
5341c9a4d83300 Peilin Ye                        2025-03-04  3625  			else
5341c9a4d83300 Peilin Ye                        2025-03-04  3626  				err =
=3D emit_atomic_rmw(&prog, insn->imm, dst_reg, src_reg,
91c960b0056672 Brendan Jackman                  2021-01-14  3627  						   =
   insn->off, BPF_SIZE(insn->code));
91c960b0056672 Brendan Jackman                  2021-01-14  3628  			if (er=
r)
91c960b0056672 Brendan Jackman                  2021-01-14  3629  				retur=
n err;
622582786c9e04 Alexei Starovoitov               2014-05-13  3630  			break;
92b73b708b1764 Alexis Lothor=C3=A9 (eBPF Foundation  2026-09-03  3631) 		}
5341c9a4d83300 Peilin Ye                        2025-03-04  3632  		case BP=
F_STX | BPF_PROBE_ATOMIC | BPF_B:
5341c9a4d83300 Peilin Ye                        2025-03-04  3633  		case BP=
F_STX | BPF_PROBE_ATOMIC | BPF_H:
5341c9a4d83300 Peilin Ye                        2025-03-04  3634  			if (!b=
pf_atomic_is_load_store(insn)) {
5341c9a4d83300 Peilin Ye                        2025-03-04  3635  				pr_er=
r("bpf_jit: 1- and 2-byte RMW atomics are not supported\n");
5341c9a4d83300 Peilin Ye                        2025-03-04  3636  				retur=
n -EFAULT;
5341c9a4d83300 Peilin Ye                        2025-03-04  3637  			}
5341c9a4d83300 Peilin Ye                        2025-03-04  3638  			fallth=
rough;
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3639  		case BP=
F_STX | BPF_PROBE_ATOMIC | BPF_W:
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3640  		case BP=
F_STX | BPF_PROBE_ATOMIC | BPF_DW:
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3641  			if (is=
_atomic_fetch_op(insn)) {
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3642  				u32 r=
eal_src_reg =3D src_reg, real_dst_reg =3D dst_reg;
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3643  				u8 *f=
ault[2];
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3644  				int j;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3645 =20
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3646  				/* Wi=
ll need RAX as a CMPXCHG operand so save R0 */
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3647  				emit_=
mov_reg(&prog, true, BPF_REG_AX, BPF_REG_0);
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3648  				if (s=
rc_reg =3D=3D BPF_REG_0)
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3649  					real=
_src_reg =3D BPF_REG_AX;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3650  				if (d=
st_reg =3D=3D BPF_REG_0)
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3651  					real=
_dst_reg =3D BPF_REG_AX;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3652 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  3653  				if (h=
as_may_goto) {
2539ded0907602 Alexei Starovoitov               2026-12-05  3654  					EMIT=
2(0x41, 0x53); /* push r11 */
2539ded0907602 Alexei Starovoitov               2026-12-05  3655  					fixu=
p_flags |=3D FIXUP_ARENA_R11_PUSHED;
2539ded0907602 Alexei Starovoitov               2026-12-05  3656  				}
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3657  				err =
=3D emit_atomic_fetch_rmw(&prog, insn, real_dst_reg,
2539ded0907602 Alexei Starovoitov               2026-12-05  3658  							  =
  real_src_reg, X86_REG_R11,
2539ded0907602 Alexei Starovoitov               2026-12-05  3659  							  =
  X86_REG_R12, fault);
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3660  				if (e=
rr)
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3661  					retu=
rn err;
2539ded0907602 Alexei Starovoitov               2026-12-05  3662  				if (h=
as_may_goto)
2539ded0907602 Alexei Starovoitov               2026-12-05  3663  					EMIT=
2(0x41, 0x5B); /* pop r11 */
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3664 =20
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3665  				/*
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3666  				 * Th=
e page may be unmapped between the load and the
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3667  				 * CM=
PXCHG, so both need an entry. Both report a write,
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3668  				 * si=
nce the BPF insn is a read-modify-write, and both
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3669  				 * sa=
y that R0 is in BPF_REG_AX.
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3670  				 */
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3671  				for (=
j =3D 0; j < 2; j++) {
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3672  					err =
=3D emit_arena_exentry(bpf_prog, image, rw_image,
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3673  								 =
&excnt,
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3674  								 =
image + proglen +
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3675  									=
 (fault[j] - temp),
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3676  								 =
prog - fault[j],
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3677  								 =
reg2pt_regs[real_src_reg],
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3678  								 =
reg2pt_regs[real_dst_reg],
2539ded0907602 Alexei Starovoitov               2026-12-05  3679  								 =
FIXUP_ARENA_WRITE | fixup_flags |
eab972d2033ee4 Kumar Kartikeya Dwivedi          2026-12-01  3680  								 =
FIXUP_ARENA_R0_IN_AX, insn->off);
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3681  					if (=
err)
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3682  						ret=
urn err;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3683  				}
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3684  				break;
d9efbaed7e6142 Puranjay Mohan                   2026-10-16  3685  			}
62a99ab25c915c Alexei Starovoitov               2026-11-25  3686  			if (!b=
pf_atomic_is_load_store(insn))
2539ded0907602 Alexei Starovoitov               2026-12-05  3687  				emit_=
arena_align_check(&prog, insn, dst_reg, tmp);
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3688  			start_=
of_ldx =3D prog;
5341c9a4d83300 Peilin Ye                        2025-03-04  3689 =20
5341c9a4d83300 Peilin Ye                        2025-03-04  3690  			if (bp=
f_atomic_is_load_store(insn))
5341c9a4d83300 Peilin Ye                        2025-03-04  3691  				err =
=3D emit_atomic_ld_st_index(&prog, insn->imm,
5341c9a4d83300 Peilin Ye                        2025-03-04  3692  							  =
    BPF_SIZE(insn->code), dst_reg,
5341c9a4d83300 Peilin Ye                        2025-03-04  3693  							  =
    src_reg, X86_REG_R12, insn->off);
5341c9a4d83300 Peilin Ye                        2025-03-04  3694  			else
5341c9a4d83300 Peilin Ye                        2025-03-04  3695  				err =
=3D emit_atomic_rmw_index(&prog, insn->imm, BPF_SIZE(insn->code),
2539ded0907602 Alexei Starovoitov               2026-12-05  3696  							  =
  tmp, src_reg, X86_REG_R12,
5341c9a4d83300 Peilin Ye                        2025-03-04  3697  							  =
  insn->off);
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3698  			if (er=
r)
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3699  				retur=
n err;
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3700  			goto p=
opulate_extable;
d503a04f8bc0c7 Alexei Starovoitov               2024-04-05  3701 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3702  			/* cal=
l */
b2e9dfe54be4d0 Thomas Gleixner                  2022-09-15  3703  		case BP=
F_JMP | BPF_CALL: {
34c3503cb29ad0 Yonghong Song                    2026-08-18  3704  			const =
struct btf_func_model *fm =3D NULL;
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3705  			bool a=
rena_sp_args =3D false, fixed;
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3706  			u64 ad=
dr;
34c3503cb29ad0 Yonghong Song                    2026-08-18  3707 =20
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3708  			/* sub=
progs have addresses in the last pass */
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3709  			err =
=3D bpf_jit_get_func_addr(bpf_prog, insn, bpf_prog->aux->func, &addr,
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3710  						   =
 &fixed);
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3711  			if (er=
r)
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3712  				retur=
n err;
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3713  			func =
=3D (u8 *)addr;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3714  			/* A m=
ispredicted unwind_exit must not find the pad of our caller */
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3715  			if (sr=
c_reg =3D=3D BPF_PSEUDO_CALL && sibling_calls &&
2168e4adbd4b44 Alexei Starovoitov               2026-12-07 @3716  			    !e=
nv->subprog_info[imm32].can_unwind && leads_to_exit(bpf_prog, i) &&
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3717  			    !c=
all_needs_may_goto_fill(bpf_prog, insn)) {
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3718  				u8 *s=
tart =3D prog;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3719 =20
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3720  				/*
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3721  				 * It=
 returns to our caller. That is BPF code, rbp is its frame
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3722  				 * at=
 the jump: an unwinder misses nothing but its name.
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3723  				 */
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3724  				if (r=
11_off && !bpf_prog->aux->may_goto_in_reg)
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3725  					emit=
_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, r11_off);
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3726  				pop_c=
allee_regs(&prog, callee_regs_used);
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3727  				EMIT1=
(0xC9);         /* leave */
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3728  				if (e=
mit_jump(&prog, func, ip + (prog - start)))
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3729  					retu=
rn -EINVAL;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3730  				after=
_call_len =3D after_call_cancel_len =3D 0;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3731  				break;
2168e4adbd4b44 Alexei Starovoitov               2026-12-07  3732  			}
a1087da9d11e5b Leon Hwang                       2024-11-07  3733  			if (sr=
c_reg =3D=3D BPF_PSEUDO_CALL && tail_call_reachable) {
c4da703867edd9 Daniel Borkmann                  2026-10-13  3734  				u8 *t=
cc_load =3D prog;
c4da703867edd9 Daniel Borkmann                  2026-10-13  3735 =20
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  3736  				LOAD_=
TAIL_CALL_CNT_PTR(stack_depth);
c4da703867edd9 Daniel Borkmann                  2026-10-13  3737  				ip +=
=3D prog - tcc_load;
6a537453000a91 Joan Bruguera Mic=C3=B3               2024-04-01  3738  			}
f7e93aa4a34fb0 Alexei Starovoitov               2026-11-16  3739  			if (fi=
xed && !imm32)
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  3740  				retur=
n -EINVAL;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3741  			if (ar=
ena_sp && call_clobbers_arena_sp(insn)) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  3742  				u8 *s=
tart =3D prog;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3743 =20
1298d494a71dbc Alexei Starovoitov               2026-11-04  3744  				emit_=
stx(&prog, BPF_DW, BPF_REG_FP, BPF_REG_ARENA_SP, arena_sp_off);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3745  				ip +=
=3D prog - start;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3746  			}
41b75522304c82 Tejun Heo                        2026-08-08  3747  			if (sr=
c_reg =3D=3D BPF_PSEUDO_KFUNC_CALL) {
34c3503cb29ad0 Yonghong Song                    2026-08-18  3748  				fm =
=3D bpf_jit_find_kfunc_model(bpf_prog, insn);
34c3503cb29ad0 Yonghong Song                    2026-08-18  3749  				if (!=
fm)
34c3503cb29ad0 Yonghong Song                    2026-08-18  3750  					retu=
rn -EINVAL;
34c3503cb29ad0 Yonghong Song                    2026-08-18  3751  				err =
=3D emit_kfunc_arena_args(bpf_prog, fm, &prog);
41b75522304c82 Tejun Heo                        2026-08-08  3752  				if (e=
rr < 0)
41b75522304c82 Tejun Heo                        2026-08-08  3753  					retu=
rn err;
41b75522304c82 Tejun Heo                        2026-08-08  3754  				ip +=
=3D err;
e0d2f33cfd08f2 Alexei Starovoitov               2026-12-01  3755  				/* Ot=
her kfuncs leave rsp alone. */
1298d494a71dbc Alexei Starovoitov               2026-11-04  3756  				arena=
_sp_args =3D arena_sp && kfunc_has_stack_args(fm);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3757  				if (a=
rena_sp_args) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  3758  					u8 *=
start =3D prog;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3759 =20
1298d494a71dbc Alexei Starovoitov               2026-11-04  3760  					/*
1298d494a71dbc Alexei Starovoitov               2026-11-04  3761  					 * A=
rgs 6+ are at [rsp]. Put arg 6 where
1298d494a71dbc Alexei Starovoitov               2026-11-04  3762  					 * e=
mit_kfunc_arg_moves() expects it.
1298d494a71dbc Alexei Starovoitov               2026-11-04  3763  					 */
1298d494a71dbc Alexei Starovoitov               2026-11-04  3764  					emit=
_ldx(&prog, BPF_DW, X86_REG_R9, BPF_REG_FP,
1298d494a71dbc Alexei Starovoitov               2026-11-04  3765  						 ou=
tgoing_arg_base - outgoing_rsp);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3766  					ip +=
=3D prog - start;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3767  				}
1298d494a71dbc Alexei Starovoitov               2026-11-04  3768  				ip +=
=3D emit_kfunc_arg_moves(fm, outgoing_arg_base - outgoing_rsp +
1298d494a71dbc Alexei Starovoitov               2026-11-04  3769  							  =
 (arena_sp ? 8 : 0), &prog);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3770  				if (a=
rena_sp_args) {
1298d494a71dbc Alexei Starovoitov               2026-11-04  3771  					u8 *=
start =3D prog;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3772 =20
1298d494a71dbc Alexei Starovoitov               2026-11-04  3773  					/* a=
rg 7 is at [rsp] */
1298d494a71dbc Alexei Starovoitov               2026-11-04  3774  					emit=
_add_rsp(&prog, 8);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3775  					ip +=
=3D prog - start;
1298d494a71dbc Alexei Starovoitov               2026-11-04  3776  				}
41b75522304c82 Tejun Heo                        2026-08-08  3777  			}
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3778  			if (pr=
iv_frame_ptr) {
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3779  				push_=
r9(&prog);
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3780  				ip +=
=3D 2;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3781  			}
6a537453000a91 Joan Bruguera Mic=C3=B3               2024-04-01  3782  			i=
p +=3D x86_call_depth_emit_accounting(&prog, func, ip);
6a537453000a91 Joan Bruguera Mic=C3=B3               2024-04-01  3783  			i=
f (emit_call(&prog, func, ip))
b2e9dfe54be4d0 Thomas Gleixner                  2022-09-15  3784  				retur=
n -EINVAL;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3785  			ret_ad=
dr =3D prog;
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3786  			if (pr=
iv_frame_ptr)
7d1cd70d4b16ff Yonghong Song                    2024-11-12  3787  				pop_r=
9(&prog);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3788  			if (ar=
ena_sp_args)
1298d494a71dbc Alexei Starovoitov               2026-11-04  3789  				emit_=
sub_rsp(&prog, 8);
1298d494a71dbc Alexei Starovoitov               2026-11-04  3790  			if (ar=
ena_sp && call_clobbers_arena_sp(insn))
1298d494a71dbc Alexei Starovoitov               2026-11-04  3791  				emit_=
ldx(&prog, BPF_DW, BPF_REG_ARENA_SP, BPF_REG_FP, arena_sp_off);
2539ded0907602 Alexei Starovoitov               2026-12-05  3792  			emit_f=
ill_after_call(&prog, bpf_prog, insn, spill_off);
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3793  			/*
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3794  			 * The=
 landing of cancel_goto ends here: after cancel_exit RDX
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3795  			 * is =
not the second half of what the kfunc returned.
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3796  			 */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3797  			after_=
call_cancel_len =3D prog - ret_addr;
34c3503cb29ad0 Yonghong Song                    2026-08-18  3798  			/*
34c3503cb29ad0 Yonghong Song                    2026-08-18  3799  			 * A k=
func returning more than 8 bytes hands the second
34c3503cb29ad0 Yonghong Song                    2026-08-18  3800  			 * hal=
f back in RDX (the native ABI's second return reg),
34c3503cb29ad0 Yonghong Song                    2026-08-18  3801  			 * but=
 BPF expects it in R0:R2. BPF R0 is RAX (no move
34c3503cb29ad0 Yonghong Song                    2026-08-18  3802  			 * nee=
ded), while BPF R2 is RSI, so copy RDX into RSI.
34c3503cb29ad0 Yonghong Song                    2026-08-18  3803  			 */
34c3503cb29ad0 Yonghong Song                    2026-08-18  3804  			if (fm=
 && fm->ret_size > 8)
34c3503cb29ad0 Yonghong Song                    2026-08-18  3805  				emit_=
mov_reg(&prog, true, BPF_REG_2, BPF_REG_3);
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3806  			after_=
call_len =3D prog - ret_addr;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3807  			if (WA=
RN_ON_ONCE(after_call_len > sizeof(after_call)))
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3808  				retur=
n -EFAULT;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3809  			memcpy=
(after_call, ret_addr, after_call_len);
622582786c9e04 Alexei Starovoitov               2014-05-13  3810  			break;
b2e9dfe54be4d0 Thomas Gleixner                  2022-09-15  3811  		}
622582786c9e04 Alexei Starovoitov               2014-05-13  3812 =20
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3813  			/* cal=
lx: call of a bpf subprog whose address is in dst_reg */
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3814  		case BP=
F_JMP | BPF_CALL | BPF_X:
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3815  			/*
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3816  			 * The=
 verifier makes sure that callees of callx are
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3817  			 * not=
 tail call reachable, hence unlike a direct call
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3818  			 * of =
a subprog there is no need to pass
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3819  			 * tai=
l_call_cnt_ptr in rax.
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3820  			 */
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3821  			if (pr=
iv_frame_ptr) {
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3822  				push_=
r9(&prog);
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3823  				ip +=
=3D 2;
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3824  			}
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3825  			if (em=
it_indirect_call(&prog, insn->dst_reg, ip,
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3826  					    =
   call_has_cancel_goto(insn, insn_cnt - i)))
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3827  				retur=
n -EINVAL;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3828  			ret_ad=
dr =3D prog;
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3829  			if (pr=
iv_frame_ptr)
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3830  				pop_r=
9(&prog);
2539ded0907602 Alexei Starovoitov               2026-12-05  3831  			emit_f=
ill_after_call(&prog, bpf_prog, insn, spill_off);
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3832  			after_=
call_len =3D after_call_cancel_len =3D prog - ret_addr;
34e6e7ef5cbc36 Kumar Kartikeya Dwivedi          2026-12-01  3833  			memcpy=
(after_call, ret_addr, after_call_len);
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3834  			break;
69a30e5fe5a8d8 Alexei Starovoitov               2026-09-24  3835 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  3836  			/* may=
_goto, unwind_goto, cancel_goto */
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3837  		case BP=
F_JMP | BPF_JCOND:
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3838  		case BP=
F_JMP32 | BPF_JCOND: {
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3839  			bool c=
ancel_goto =3D bpf_is_cancel_goto(insn);
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3840  			/* 'ca=
ll; unwind_goto; cancel_goto', and this is the second one */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3841  			bool a=
fter_unwind =3D cancel_goto && i > 1 && bpf_is_unwind_goto(insn - 1);
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3842  			int ke=
y =3D cancel_goto ? CANCEL_EXKEY : UNWIND_EXKEY;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3843  			int to=
 =3D i + bpf_jmp_offset(insn);
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3844  			int ta=
rget =3D addrs[to];
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3845  			/* how=
 many bytes of after_call[] the landing of this insn repeats */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3846  			int le=
n =3D cancel_goto ? after_call_cancel_len : after_call_len;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3847  			struct=
 jit_landing *landing;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3848 =20
2539ded0907602 Alexei Starovoitov               2026-12-05  3849  			if (in=
sn_is_jit_may_goto(insn)) {
2539ded0907602 Alexei Starovoitov               2026-12-05  3850  				if (n=
r_landings >=3D ctx->max_landings)
2539ded0907602 Alexei Starovoitov               2026-12-05  3851  					retu=
rn -EFAULT;
2539ded0907602 Alexei Starovoitov               2026-12-05  3852  				/* su=
b r11, BPF_MAY_GOTO_CNT_ONE; jl slow. No state is negative. */
2539ded0907602 Alexei Starovoitov               2026-12-05  3853  				EMIT3=
_off32(0x49, 0x81, 0xEB, BPF_MAY_GOTO_CNT_ONE);
2539ded0907602 Alexei Starovoitov               2026-12-05  3854  				targe=
t =3D addrs[insn_cnt] + tail;
2539ded0907602 Alexei Starovoitov               2026-12-05  3855  				EMIT2=
_off32(0x0F, X86_JL + 0x10, target - addrs[i]);
2539ded0907602 Alexei Starovoitov               2026-12-05  3856  				landi=
ng =3D &ctx->landings[nr_landings++];
2539ded0907602 Alexei Starovoitov               2026-12-05  3857  				/* ta=
rget is an estimate until there is an image */
2539ded0907602 Alexei Starovoitov               2026-12-05  3858  				len =
=3D emit_may_goto_slowpath(landing->code,
2539ded0907602 Alexei Starovoitov               2026-12-05  3859  							  =
   image ? image + target : NULL,
2539ded0907602 Alexei Starovoitov               2026-12-05  3860  							  =
   image + addrs[i]);
2539ded0907602 Alexei Starovoitov               2026-12-05  3861  				if (l=
en < 0)
2539ded0907602 Alexei Starovoitov               2026-12-05  3862  					retu=
rn len;
2539ded0907602 Alexei Starovoitov               2026-12-05  3863  				landi=
ng->len =3D len;
2539ded0907602 Alexei Starovoitov               2026-12-05  3864  				landi=
ng->to =3D to;
2539ded0907602 Alexei Starovoitov               2026-12-05  3865  				tail =
+=3D len + 5;
2539ded0907602 Alexei Starovoitov               2026-12-05  3866  				break;
2539ded0907602 Alexei Starovoitov               2026-12-05  3867  			}
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3868  			if (BP=
F_CLASS(insn[-1 - after_unwind].code) !=3D BPF_JMP) {
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3869  				if (c=
ancel_goto) {
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3870  					pr_e=
rr("bpf_jit: cancel_goto follows no call\n");
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3871  					retu=
rn -EFAULT;
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3872  				}
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3873  				/* af=
ter an access to arena: no call, nothing to repeat */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3874  				after=
_call_len =3D after_call_cancel_len =3D len =3D 0;
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3875  			}
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3876  			/*
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3877  			 * Nei=
ther insn emits code here, only an extable entry for the
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3878  			 * cal=
l before it, see UNWIND_EXKEY. Where code follows the
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3879  			 * nat=
ive call, like 'pop r9', the entry points to a landing,
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3880  			 * whi=
ch repeats that code and jumps to the target. The landings
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3881  			 * go =
after the last insn, so that a call that returns does not
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3882  			 * jum=
p over them:
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3883  			 *
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3884  			 *   c=
all foo
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3885  			 *   p=
op r9                 <- exit returns here, to ret_addr
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3886  			 *   .=
..
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3887  			 *   l=
eave; ret
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3888  			 *   p=
op r9; jmp pad        <- unwind_exit returns here, key ret_addr - 1
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3889  			 *   p=
op r9; jmp cancel_pad <- cancel_exit returns here, key ret_addr - 2
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3890  			 *
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3891  			 * The=
 entry is written once the image is allocated. The landings
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3892  			 * the=
n start at addrs[insn_cnt], where the pass before ended the
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3893  			 * bod=
y.
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3894  			 */
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3895  			if (le=
n) {
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3896  				if (n=
r_landings >=3D ctx->max_landings) {
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3897  					pr_e=
rr("bpf_jit: landings bug\n");
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3898  					retu=
rn -EFAULT;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3899  				}
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3900  				landi=
ng =3D &ctx->landings[nr_landings++];
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3901  				memcp=
y(landing->code, after_call, len);
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3902  				landi=
ng->len =3D len;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3903  				landi=
ng->to =3D to;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3904  				targe=
t =3D addrs[insn_cnt] + tail;
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3905  				tail =
+=3D len + 5;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3906  			}
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3907  			/*
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3908  			 * The=
 return address of the native call: the code of the call
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3909  			 * ins=
n ends where the first goto after it begins.
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3910  			 */
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3911  			err =
=3D add_unwind_exentry(bpf_prog, image, rw_image, &excnt,
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3912  						 ad=
drs[i - 1 - after_unwind] - after_call_len,
0fa6c08e7b748f Kumar Kartikeya Dwivedi          2026-12-01  3913  						 ta=
rget, key, after_unwind);
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3914  			if (er=
r)
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3915  				retur=
n err;
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3916  			break;
cb108ce146ac1d Kumar Kartikeya Dwivedi          2026-12-01  3917  		}
cff94a3d78d8cc Alexei Starovoitov               2026-10-20  3918 =20
71189fa9b092ef Alexei Starovoitov               2017-05-30  3919  		case BP=
F_JMP | BPF_TAIL_CALL:
428d5df1fa4f28 Daniel Borkmann                  2019-11-22  3920  			if (im=
m32)
f18b03fabaa9b7 Kumar Kartikeya Dwivedi          2023-09-13  3921  				emit_=
bpf_tail_call_direct(bpf_prog,
f18b03fabaa9b7 Kumar Kartikeya Dwivedi          2023-09-13  3922  							  =
&bpf_prog->aux->poke_tab[imm32 - 1],
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  3923  							  =
&prog,
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  3924  							  =
ip,
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  3925  							  =
callee_regs_used,
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  3926  							  =
stack_depth,
dceba0817ca329 Peter Zijlstra                   2021-10-26  3927  							  =
ctx);
428d5df1fa4f28 Daniel Borkmann                  2019-11-22  3928  			else
f18b03fabaa9b7 Kumar Kartikeya Dwivedi          2023-09-13  3929  				emit_=
bpf_tail_call_indirect(bpf_prog,
f18b03fabaa9b7 Kumar Kartikeya Dwivedi          2023-09-13  3930  							  =
  &prog,
ebf7d1f508a738 Maciej Fijalkowski               2020-09-16  3931  							  =
  callee_regs_used,
f4b21ed0b9d6c9 Yonghong Song                    2024-11-12  3932  							  =
  stack_depth,
9a0e89dcc9be8e Xu Kuohai                        2026-04-16  3933  							  =
  ip,
dceba0817ca329 Peter Zijlstra                   2021-10-26  3934  							  =
  ctx);
b52f00e6a71543 Alexei Starovoitov               2015-05-19  3935  			break;
b52f00e6a71543 Alexei Starovoitov               2015-05-19  3936 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3937  			/* con=
d jump */
622582786c9e04 Alexei Starovoitov               2014-05-13  3938  		case BP=
F_JMP | BPF_JEQ | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3939  		case BP=
F_JMP | BPF_JNE | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3940  		case BP=
F_JMP | BPF_JGT | BPF_X:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  3941  		case BP=
F_JMP | BPF_JLT | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3942  		case BP=
F_JMP | BPF_JGE | BPF_X:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  3943  		case BP=
F_JMP | BPF_JLE | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3944  		case BP=
F_JMP | BPF_JSGT | BPF_X:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  3945  		case BP=
F_JMP | BPF_JSLT | BPF_X:
622582786c9e04 Alexei Starovoitov               2014-05-13  3946  		case BP=
F_JMP | BPF_JSGE | BPF_X:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  3947  		case BP=
F_JMP | BPF_JSLE | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3948  		case BP=
F_JMP32 | BPF_JEQ | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3949  		case BP=
F_JMP32 | BPF_JNE | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3950  		case BP=
F_JMP32 | BPF_JGT | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3951  		case BP=
F_JMP32 | BPF_JLT | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3952  		case BP=
F_JMP32 | BPF_JGE | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3953  		case BP=
F_JMP32 | BPF_JLE | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3954  		case BP=
F_JMP32 | BPF_JSGT | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3955  		case BP=
F_JMP32 | BPF_JSLT | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3956  		case BP=
F_JMP32 | BPF_JSGE | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3957  		case BP=
F_JMP32 | BPF_JSLE | BPF_X:
e430f34ee5192c Alexei Starovoitov               2014-06-06  3958  			/* cmp=
 dst_reg, src_reg */
74007cfc1f71e4 Brendan Jackman                  2021-01-14  3959  			maybe_=
emit_mod(&prog, dst_reg, src_reg,
74007cfc1f71e4 Brendan Jackman                  2021-01-14  3960  				     =
  BPF_CLASS(insn->code) =3D=3D BPF_JMP);
3f5d6525f21990 Jiong Wang                       2019-01-26  3961  			EMIT2(=
0x39, add_2reg(0xC0, dst_reg, src_reg));
622582786c9e04 Alexei Starovoitov               2014-05-13  3962  			goto e=
mit_cond_jmp;
622582786c9e04 Alexei Starovoitov               2014-05-13  3963 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3964  		case BP=
F_JMP | BPF_JSET | BPF_X:
3f5d6525f21990 Jiong Wang                       2019-01-26  3965  		case BP=
F_JMP32 | BPF_JSET | BPF_X:
e430f34ee5192c Alexei Starovoitov               2014-06-06  3966  			/* tes=
t dst_reg, src_reg */
74007cfc1f71e4 Brendan Jackman                  2021-01-14  3967  			maybe_=
emit_mod(&prog, dst_reg, src_reg,
74007cfc1f71e4 Brendan Jackman                  2021-01-14  3968  				     =
  BPF_CLASS(insn->code) =3D=3D BPF_JMP);
3f5d6525f21990 Jiong Wang                       2019-01-26  3969  			EMIT2(=
0x85, add_2reg(0xC0, dst_reg, src_reg));
622582786c9e04 Alexei Starovoitov               2014-05-13  3970  			goto e=
mit_cond_jmp;
622582786c9e04 Alexei Starovoitov               2014-05-13  3971 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3972  		case BP=
F_JMP | BPF_JSET | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  3973  		case BP=
F_JMP32 | BPF_JSET | BPF_K:
649caad437d77e Daniel Borkmann                  2026-10-13  3974  			if ((u=
32)imm32 <=3D U8_MAX) {
649caad437d77e Daniel Borkmann                  2026-10-13  3975  				/*
649caad437d77e Daniel Borkmann                  2026-10-13  3976  				 * te=
st dst_reg8, imm8: with the upper bits of the
649caad437d77e Daniel Borkmann                  2026-10-13  3977  				 * ma=
sk clear the result only depends on the low byte.
649caad437d77e Daniel Borkmann                  2026-10-13  3978  				 */
649caad437d77e Daniel Borkmann                  2026-10-13  3979  				if (i=
s_ereg_8l(dst_reg))
649caad437d77e Daniel Borkmann                  2026-10-13  3980  					EMIT=
1(add_1mod(0x40, dst_reg));
649caad437d77e Daniel Borkmann                  2026-10-13  3981  				if (i=
s_axreg(dst_reg))
649caad437d77e Daniel Borkmann                  2026-10-13  3982  					EMIT=
2(0xA8, imm32);
649caad437d77e Daniel Borkmann                  2026-10-13  3983  				else
649caad437d77e Daniel Borkmann                  2026-10-13  3984  					EMIT=
3(0xF6, add_1reg(0xC0, dst_reg), imm32);
649caad437d77e Daniel Borkmann                  2026-10-13  3985  				goto =
emit_cond_jmp;
649caad437d77e Daniel Borkmann                  2026-10-13  3986  			}
e430f34ee5192c Alexei Starovoitov               2014-06-06  3987  			/* tes=
t dst_reg, imm32 */
6364d7d75a0e01 Jie Meng                         2021-10-06  3988  			maybe_=
emit_1mod(&prog, dst_reg,
6364d7d75a0e01 Jie Meng                         2021-10-06  3989  					BPF_=
CLASS(insn->code) =3D=3D BPF_JMP);
649caad437d77e Daniel Borkmann                  2026-10-13  3990  			if (is=
_axreg(dst_reg))
649caad437d77e Daniel Borkmann                  2026-10-13  3991  				EMIT1=
_off32(0xA9, imm32);
649caad437d77e Daniel Borkmann                  2026-10-13  3992  			else
e430f34ee5192c Alexei Starovoitov               2014-06-06  3993  				EMIT2=
_off32(0xF7, add_1reg(0xC0, dst_reg), imm32);
622582786c9e04 Alexei Starovoitov               2014-05-13  3994  			goto e=
mit_cond_jmp;
622582786c9e04 Alexei Starovoitov               2014-05-13  3995 =20
622582786c9e04 Alexei Starovoitov               2014-05-13  3996  		case BP=
F_JMP | BPF_JEQ | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3997  		case BP=
F_JMP | BPF_JNE | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  3998  		case BP=
F_JMP | BPF_JGT | BPF_K:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  3999  		case BP=
F_JMP | BPF_JLT | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  4000  		case BP=
F_JMP | BPF_JGE | BPF_K:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  4001  		case BP=
F_JMP | BPF_JLE | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  4002  		case BP=
F_JMP | BPF_JSGT | BPF_K:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  4003  		case BP=
F_JMP | BPF_JSLT | BPF_K:
622582786c9e04 Alexei Starovoitov               2014-05-13  4004  		case BP=
F_JMP | BPF_JSGE | BPF_K:
52afc51e94b1c7 Daniel Borkmann                  2017-08-10  4005  		case BP=
F_JMP | BPF_JSLE | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4006  		case BP=
F_JMP32 | BPF_JEQ | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4007  		case BP=
F_JMP32 | BPF_JNE | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4008  		case BP=
F_JMP32 | BPF_JGT | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4009  		case BP=
F_JMP32 | BPF_JLT | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4010  		case BP=
F_JMP32 | BPF_JGE | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4011  		case BP=
F_JMP32 | BPF_JLE | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4012  		case BP=
F_JMP32 | BPF_JSGT | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4013  		case BP=
F_JMP32 | BPF_JSLT | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4014  		case BP=
F_JMP32 | BPF_JSGE | BPF_K:
3f5d6525f21990 Jiong Wang                       2019-01-26  4015  		case BP=
F_JMP32 | BPF_JSLE | BPF_K:
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4016  			cmp_im=
m =3D imm32;
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4017  			adjust=
_cmp_imm(&jmp_op, &cmp_imm);
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4018 =20
38f51c07054ff4 Daniel Borkmann                  2019-10-03  4019  			/* tes=
t dst_reg, dst_reg to save one extra byte */
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4020  			if (cm=
p_imm =3D=3D 0) {
74007cfc1f71e4 Brendan Jackman                  2021-01-14  4021  				maybe=
_emit_mod(&prog, dst_reg, dst_reg,
74007cfc1f71e4 Brendan Jackman                  2021-01-14  4022  					    =
   BPF_CLASS(insn->code) =3D=3D BPF_JMP);
38f51c07054ff4 Daniel Borkmann                  2019-10-03  4023  				EMIT2=
(0x85, add_2reg(0xC0, dst_reg, dst_reg));
38f51c07054ff4 Daniel Borkmann                  2019-10-03  4024  				goto =
emit_cond_jmp;
38f51c07054ff4 Daniel Borkmann                  2019-10-03  4025  			}
38f51c07054ff4 Daniel Borkmann                  2019-10-03  4026 =20
e430f34ee5192c Alexei Starovoitov               2014-06-06  4027  			/* cmp=
 dst_reg, imm8/32 */
6364d7d75a0e01 Jie Meng                         2021-10-06  4028  			maybe_=
emit_1mod(&prog, dst_reg,
6364d7d75a0e01 Jie Meng                         2021-10-06  4029  					BPF_=
CLASS(insn->code) =3D=3D BPF_JMP);
622582786c9e04 Alexei Starovoitov               2014-05-13  4030 =20
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4031  			if (is=
_imm8(cmp_imm))
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4032  				EMIT3=
(0x83, add_1reg(0xF8, dst_reg), cmp_imm);
649caad437d77e Daniel Borkmann                  2026-10-13  4033  			else i=
f (is_axreg(dst_reg))
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4034  				EMIT1=
_off32(0x3D, cmp_imm);
0a14842f5a3c0e Eric Dumazet                     2011-04-20  4035  			else
fa6979fde9f679 Daniel Borkmann                  2026-10-13  4036  				EMIT2=
_off32(0x81, add_1reg(0xF8, dst_reg), cmp_imm);
622582786c9e04 Alexei Starovoitov               2014-05-13  4037 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
