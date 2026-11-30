Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058139;
	b=Qlnnsrq7Rrt7iVrympGdKluDxdkIZ8KcDSrQdUqb5CMAtdS+RSHQIGJ8AhjP6GWu51yB
	 YXKFWo2rNx0AyBLvZe/++TGvSgOBh44+43VGlSPA5zjYff+BariD+XYhziOS5q+E7zG4/
	 Yh/iykU4T2tZe8I8LO4Gy5XoeU6T6d+6QUNe47MUMas0Tj6hb2IArviJmz1wMro1j63eO
	 KOCFy4M7uiYE67WOGJr3Jg/g54mw/sThfVihEWfaOm4PYkmfrYbI5pBsVb9wwGE+4wg7v
	 aTBiTDYshkkaxKPWVCL7jg/jwvshW095NtuXTHHy2Z47Gm+7Fx0UKx8jBvgY611OGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=d7VQFQUhByTq6hAgpHHun/pK/0tAbyueA1NBK5gDn3E=;
	b=DAX4v+HmMoQaYYQ3+lLh4KvPnHIrRtxF+0tJyzASv23YFBb67m6/8Aw3omgTP1DcrvLp
	 Xl4IcS65qZ1NaAQjrDxtiK0Px6qF4YaF8EMaLZrMezcLL9uTkkH6Dlrv+kXXUet+5+ssN
	 3fgjcr7ErRFnK6UYviwvixysiFU3Lmm2+cs0GhC7na83ddT61DxXanyc1EWQs81+5h/F3
	 8fwjCIrBFD+zLvKGt81u5alAJSLGytQE+54hK837/xsqt8Zb8UrF/ek/U/Vl8qZFfxU7s
	 yCrbaOWBmaRE+I9/GV2CcBT36IZHVZrJgzf8a9Cpg7LNIawuoJ3wZ5STigs+csZ0j4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W+wYRVji;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50664606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 17:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50664606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W+wYRVji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058138; x=1827594138;
  h=date:from:to:cc:subject:message-id;
  bh=d7VQFQUhByTq6hAgpHHun/pK/0tAbyueA1NBK5gDn3E=;
  b=W+wYRVji1hB/Gbp2ILMF5vbfmPaQk9zjgRBFAkoCZyWWWuaKTxvPYxee
   16eMxYGMc7cSaSd8jGHcxGtGVLHhTqYNwdTRvjUs+s2qMeGI4uIrj5prn
   k5jBotLgX1F6QSnRV3KMyLISC8i2wdrShDBiBHki/SGKdAYKc3BBX3XDZ
   FrNMmC2+MEq5c6makQ9rh0ZqROgazonP+MBvVP2eFO3e3vxcrg3lqfNwH
   dqXgQK8aGX6w6XVBKK5r2YnmB+SOz3dV8dokPvBm0GjnYpuZCevlB0JCp
   O8UYx6wyAMprCzxoDuQYpsB3oy3gaLz88Etv80WL6sRAoTAd0oSaFIKp8
   w==;
X-CSE-ConnectionGUID: EFOrYd8HTaWqlAhaLAl3nA==
X-CSE-MsgGUID: KAsoi0oJQo6xh3145Q0Rzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4900201"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4900201"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:02:18 -0800
X-CSE-ConnectionGUID: Od7F0v7lSTanPQwwtxpZQQ==
X-CSE-MsgGUID: rC0g2FjVRGmDSjzRLd9Dmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12825492"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 09:02:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY4la-000000001Pi-1zgf;
	Mon, 30 Nov 2026 17:02:14 +0000
Date: Mon, 30 Nov 2026 18:01:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: net/xfrm/xfrm_user.c:3328:10: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261130175104.hKUkO3kG-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: net/xfrm/xfrm_user.c:3328:10: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sabrina Dubroca <sd@queasysnail.net>
CC: Steffen Klassert <steffen.klassert@secunet.com>
CC: Simon Horman <horms@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: d87f8bc47fbf012a7f115e311d0603d97e47c34c xfrm: avoid RCU warnings around the per-netns netlink socket
date:   9 months ago
:::::: branch date: 19 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130175104.hKUkO3kG-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130175104.hKUkO3kG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d87f8bc47fbf ("xfrm: avoid RCU warnings around the per-netns netlink socket")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130175104.hKUkO3kG-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/xfrm/xfrm_user.c:3328:10: sparse: warning: Initializer entry defined twice
   net/xfrm/xfrm_user.c:3334:10: sparse:   also defined here

vim +3328 net/xfrm/xfrm_user.c

492b558b319131 Thomas Graf      2005-05-03  3326  
5106f4a8acff48 Dmitry Safonov   2020-09-21  3327  const struct nla_policy xfrma_policy[XFRMA_MAX+1] = {
a4a87fa4e96c77 Antony Antony    2024-04-30 @3328  	[XFRMA_UNSPEC]		= { .strict_start_type = XFRMA_SA_DIR },
c28e93040b497e jamal            2010-02-09  3329  	[XFRMA_SA]		= { .len = sizeof(struct xfrm_usersa_info)},
c28e93040b497e jamal            2010-02-09  3330  	[XFRMA_POLICY]		= { .len = sizeof(struct xfrm_userpolicy_info)},
c28e93040b497e jamal            2010-02-09  3331  	[XFRMA_LASTUSED]	= { .type = NLA_U64},
c28e93040b497e jamal            2010-02-09  3332  	[XFRMA_ALG_AUTH_TRUNC]	= { .len = sizeof(struct xfrm_algo_auth)},
1a6509d991225a Herbert Xu       2008-01-28  3333  	[XFRMA_ALG_AEAD]	= { .len = sizeof(struct xfrm_algo_aead) },
cf5cb79f694606 Thomas Graf      2007-08-22  3334  	[XFRMA_ALG_AUTH]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3335  	[XFRMA_ALG_CRYPT]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3336  	[XFRMA_ALG_COMP]	= { .len = sizeof(struct xfrm_algo) },
cf5cb79f694606 Thomas Graf      2007-08-22  3337  	[XFRMA_ENCAP]		= { .len = sizeof(struct xfrm_encap_tmpl) },
cf5cb79f694606 Thomas Graf      2007-08-22  3338  	[XFRMA_TMPL]		= { .len = sizeof(struct xfrm_user_tmpl) },
d1e0e61d617ba1 Lin Ma           2023-06-30  3339  	[XFRMA_SEC_CTX]		= { .len = sizeof(struct xfrm_user_sec_ctx) },
cf5cb79f694606 Thomas Graf      2007-08-22  3340  	[XFRMA_LTIME_VAL]	= { .len = sizeof(struct xfrm_lifetime_cur) },
cf5cb79f694606 Thomas Graf      2007-08-22  3341  	[XFRMA_REPLAY_VAL]	= { .len = sizeof(struct xfrm_replay_state) },
cf5cb79f694606 Thomas Graf      2007-08-22  3342  	[XFRMA_REPLAY_THRESH]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3343  	[XFRMA_ETIMER_THRESH]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3344  	[XFRMA_SRCADDR]		= { .len = sizeof(xfrm_address_t) },
cf5cb79f694606 Thomas Graf      2007-08-22  3345  	[XFRMA_COADDR]		= { .len = sizeof(xfrm_address_t) },
cf5cb79f694606 Thomas Graf      2007-08-22  3346  	[XFRMA_POLICY_TYPE]	= { .len = sizeof(struct xfrm_userpolicy_type)},
cf5cb79f694606 Thomas Graf      2007-08-22  3347  	[XFRMA_MIGRATE]		= { .len = sizeof(struct xfrm_user_migrate) },
13c1d18931ebb5 Arnaud Ebalard   2008-10-05  3348  	[XFRMA_KMADDRESS]	= { .len = sizeof(struct xfrm_user_kmaddress) },
6f26b61e177e57 Jamal Hadi Salim 2010-02-22  3349  	[XFRMA_MARK]		= { .len = sizeof(struct xfrm_mark) },
35d2856b4693e8 Martin Willi     2010-12-08  3350  	[XFRMA_TFCPAD]		= { .type = NLA_U32 },
d8647b79c3b7e2 Steffen Klassert 2011-03-08  3351  	[XFRMA_REPLAY_ESN_VAL]	= { .len = sizeof(struct xfrm_replay_state_esn) },
a947b0a93efa9a Nicolas Dichtel  2013-02-22  3352  	[XFRMA_SA_EXTRA_FLAGS]	= { .type = NLA_U32 },
d3623099d3509f Nicolas Dichtel  2014-02-14  3353  	[XFRMA_PROTO]		= { .type = NLA_U8 },
870a2df4ca0268 Nicolas Dichtel  2014-03-06  3354  	[XFRMA_ADDRESS_FILTER]	= { .len = sizeof(struct xfrm_address_filter) },
d77e38e612a017 Steffen Klassert 2017-04-14  3355  	[XFRMA_OFFLOAD_DEV]	= { .len = sizeof(struct xfrm_user_offload) },
9b42c1f179a614 Steffen Klassert 2018-06-12  3356  	[XFRMA_SET_MARK]	= { .type = NLA_U32 },
9b42c1f179a614 Steffen Klassert 2018-06-12  3357  	[XFRMA_SET_MARK_MASK]	= { .type = NLA_U32 },
7e6526404adedf Steffen Klassert 2018-06-12  3358  	[XFRMA_IF_ID]		= { .type = NLA_U32 },
5e2424708da720 Lin Ma           2023-07-23  3359  	[XFRMA_MTIMER_THRESH]   = { .type = NLA_U32 },
a4a87fa4e96c77 Antony Antony    2024-04-30  3360  	[XFRMA_SA_DIR]          = NLA_POLICY_RANGE(NLA_U8, XFRM_SA_DIR_IN, XFRM_SA_DIR_OUT),
f531d13bdfe3f4 Eyal Birger      2024-05-27  3361  	[XFRMA_NAT_KEEPALIVE_INTERVAL] = { .type = NLA_U32 },
1ddf9916ac0931 Steffen Klassert 2024-10-23  3362  	[XFRMA_SA_PCPU]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3363  	[XFRMA_IPTFS_DROP_TIME]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3364  	[XFRMA_IPTFS_REORDER_WINDOW]	= { .type = NLA_U16 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3365  	[XFRMA_IPTFS_DONT_FRAG]		= { .type = NLA_FLAG },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3366  	[XFRMA_IPTFS_INIT_DELAY]	= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3367  	[XFRMA_IPTFS_MAX_QSIZE]		= { .type = NLA_U32 },
f69eb4f65c58f5 Christian Hopps  2024-11-14  3368  	[XFRMA_IPTFS_PKT_SIZE]	= { .type = NLA_U32 },
cf5cb79f694606 Thomas Graf      2007-08-22  3369  };
5106f4a8acff48 Dmitry Safonov   2020-09-21  3370  EXPORT_SYMBOL_GPL(xfrma_policy);
cf5cb79f694606 Thomas Graf      2007-08-22  3371  

:::::: The code at line 3328 was first introduced by commit
:::::: a4a87fa4e96c7746e009de06a567688fd9af6013 xfrm: Add Direction to the SA in or out

:::::: TO: Antony Antony <antony.antony@secunet.com>
:::::: CC: Steffen Klassert <steffen.klassert@secunet.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
