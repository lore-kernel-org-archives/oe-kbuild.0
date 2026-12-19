Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691289;
	b=CVaDNbeXTk9aE5531wNQ8HWyS6UA1K+XUaTcuAcjEv8RQKj/noiyrorfv0mkgfAneRmY
	 vhu12qzAMj40Q+DUWcaXTimpEfeccE+UcpsSqPUe4Rl06+uPQtiiFejaBnKyPBAx05JN0
	 RyL3r59wNdgStrHKfEQlsTNHRtSbnTCI6WOpcSeRfdFWFv3D7pzs8ohz2YCpCSPDTdkV9
	 KJCdOSXEmG3g8Pte0m2QgjqmSo9qxVHPBVNX8X28MJRvLqTAdyLa64xQm6nLqSIhTiOYw
	 sUezUhu+eomgVEGdn+oNymgF+lMIH1TqHLnERTAh77u1bESMGGIzsveRCYGyViTYziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=L8MADPul/saKAGg3VkytsVAX/jtmNHpz6eSQWjmaCwQ=;
	b=ZAit0YWZyAv6tqwBVhFb81q+C/ANLRTMfECocFnueWzYwObcXmuT+S8g+8Ek+cuotHbo
	 apNRMY1hJfVO/lY9r1hQHInC5YdUg7pR9467nAJkKs7Je72R9me0CpHOshmon/IKg3A/D
	 4Vaboh8243nx9SAbyabguJ3MbJDxeUCfMVqZlHmwtJ8djqg4l6WHqjyZKlSl3XI1ZFi9e
	 EbM8vnQG/R1sJd5VT3W/u2vwJQzPuq5J8EhqoDCEgr2Vb4Bb+raJK1G2Sz1Gt9+NatvhH
	 rruqHP+KRZui6MEvVWKpRGY5wZV5xiG/4ZVI+4gQSXUeEUjTjg2hJQtE95CnUG5DoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gwldo5J8;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2860606A6A4
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 14:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2860606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gwldo5J8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797691288; x=1829227288;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=L8MADPul/saKAGg3VkytsVAX/jtmNHpz6eSQWjmaCwQ=;
  b=Gwldo5J8qoAMg8xMB+njILj7K/XU9NdGO9IaADYT8z7dfZ8SREnwNCwu
   81wn8tdF8JQeEMqhJtFNIDITCA0oeX1bphKN2VQbz9seAV5lB09ZDC8TX
   Dqys+I2171dUR+9BLYpmLff80UCvKfL/PBdkTZRArPFgQ9tmvF66CqiGV
   xYF6Kyz+8B3jCBwh8uiR6uG5ALNJQqw3G5bIfLeg3WR/p7G8aljvpeo2p
   fsFaS8MbUgKgvPwLetkZshPGS3x3WhMy9/vGMbgWCGwTGesF7R/pij/SN
   GLuenPSZY20LfAlWgHmZ2j6ybIMiBu1d3vpGEp+F6Nw/8/ywRCzBFdLGF
   A==;
X-CSE-ConnectionGUID: NECAmpjoQGSpDbIi07xFCw==
X-CSE-MsgGUID: hUBZ6ppIRi6rNSsJ10p3eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6725610"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6725610"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 06:41:28 -0800
X-CSE-ConnectionGUID: VA1I/MEeRR2UbtCQXOeruw==
X-CSE-MsgGUID: bSLzf5kAQxm1QvoRoCaDcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18460339"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 19 Dec 2026 06:41:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xevci-000000004yf-0iBP;
	Sat, 19 Dec 2026 14:41:24 +0000
Date: Sat, 19 Dec 2026 15:41:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH net-next v6 1/7] net/sched: act_skbedit: check the
 control action of RX queue offload
Message-ID: <20261219153840.2nELMOPN-lkp@intel.com>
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
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261217100953.1155893-2-acassen@corp.free.fr>
References: <20261217100953.1155893-2-acassen@corp.free.fr>
TO: Alexandre Cassen <acassen@corp.free.fr>
TO: Saeed Mahameed <saeedm@nvidia.com>
TO: Leon Romanovsky <leon@kernel.org>
TO: Tariq Toukan <tariqt@nvidia.com>
TO: Mark Bloch <mbloch@nvidia.com>
TO: Jamal Hadi Salim <jhs@mojatatu.com>
TO: Jiri Pirko <jiri@resnulli.us>
CC: Andrew Lunn <andrew+netdev@lunn.ch>
CC: Eric Dumazet <edumazet@kernel.org>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>
CC: Willem de Bruijn <willemb@google.com>
CC: Jianbo Liu <jianbol@nvidia.com>
CC: Donald Hunter <donald.hunter@gmail.com>
CC: Jonathan Corbet <corbet@lwn.net>
CC: Shuah Khan <skhan@linuxfoundation.org>
CC: Randy Dunlap <rdunlap@infradead.org>
CC: David Ahern <dsahern@kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>
CC: netdev@vger.kernel.org
CC: linux-rdma@vger.kernel.org
CC: linux-doc@vger.kernel.org
CC: linux-kselftest@vger.kernel.org

Hi Alexandre,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Alexandre-Cassen/net-sched-act_skbedit-check-the-control-action-of-RX-queue-offload/20261217-110945
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261217100953.1155893-2-acassen%40corp.free.fr
patch subject: [PATCH net-next v6 1/7] net/sched: act_skbedit: check the control action of RX queue offload
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: i386-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219153840.2nELMOPN-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219153840.2nELMOPN-lkp@intel.com/

smatch warnings:
net/sched/act_skbedit.c:264 tcf_skbedit_init() error: we previously assumed 'queue_mapping' could be null (see line 242)

vim +/queue_mapping +264 net/sched/act_skbedit.c

ca9b0e27e072be Alexander Duyck   2008-09-12  113  
c1b52739e45f59 Benjamin LaHaise  2013-01-14  114  static int tcf_skbedit_init(struct net *net, struct nlattr *nla,
a85a970af265f1 WANG Cong         2016-07-25  115  			    struct nlattr *est, struct tc_action **a,
abbb0d33632ce9 Vlad Buslov       2019-10-30  116  			    struct tcf_proto *tp, u32 act_flags,
789871bb2a0381 Vlad Buslov       2018-07-05  117  			    struct netlink_ext_ack *extack)
ca9b0e27e072be Alexander Duyck   2008-09-12  118  {
acd0a7ab6334f3 Zhengchao Shao    2022-09-08  119  	struct tc_action_net *tn = net_generic(net, act_skbedit_ops.net_id);
695176bfe5dec2 Cong Wang         2021-07-29  120  	bool bind = act_flags & TCA_ACT_FLAGS_BIND;
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  121  	struct tcf_skbedit_params *params_new;
ca9b0e27e072be Alexander Duyck   2008-09-12  122  	struct nlattr *tb[TCA_SKBEDIT_MAX + 1];
ec7727bb24b01e Davide Caratti    2019-03-20  123  	struct tcf_chain *goto_ch = NULL;
ca9b0e27e072be Alexander Duyck   2008-09-12  124  	struct tc_skbedit *parm;
ca9b0e27e072be Alexander Duyck   2008-09-12  125  	struct tcf_skbedit *d;
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  126  	u32 flags = 0, *priority = NULL, *mark = NULL, *mask = NULL;
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  127  	u16 *queue_mapping = NULL, *ptype = NULL;
be054cc66f739a Ruitong Liu       2026-02-14  128  	u32 mapping_mod = 1;
b2313077ed0db3 WANG Cong         2016-06-13  129  	bool exists = false;
b2313077ed0db3 WANG Cong         2016-06-13  130  	int ret = 0, err;
7be8ef2cdbfe41 Dmytro Linkin     2019-08-01  131  	u32 index;
ca9b0e27e072be Alexander Duyck   2008-09-12  132  
ca9b0e27e072be Alexander Duyck   2008-09-12  133  	if (nla == NULL)
ca9b0e27e072be Alexander Duyck   2008-09-12  134  		return -EINVAL;
ca9b0e27e072be Alexander Duyck   2008-09-12  135  
8cb081746c031f Johannes Berg     2019-04-26  136  	err = nla_parse_nested_deprecated(tb, TCA_SKBEDIT_MAX, nla,
8cb081746c031f Johannes Berg     2019-04-26  137  					  skbedit_policy, NULL);
ca9b0e27e072be Alexander Duyck   2008-09-12  138  	if (err < 0)
ca9b0e27e072be Alexander Duyck   2008-09-12  139  		return err;
ca9b0e27e072be Alexander Duyck   2008-09-12  140  
ca9b0e27e072be Alexander Duyck   2008-09-12  141  	if (tb[TCA_SKBEDIT_PARMS] == NULL)
ca9b0e27e072be Alexander Duyck   2008-09-12  142  		return -EINVAL;
ca9b0e27e072be Alexander Duyck   2008-09-12  143  
ca9b0e27e072be Alexander Duyck   2008-09-12  144  	if (tb[TCA_SKBEDIT_PRIORITY] != NULL) {
ca9b0e27e072be Alexander Duyck   2008-09-12  145  		flags |= SKBEDIT_F_PRIORITY;
ca9b0e27e072be Alexander Duyck   2008-09-12  146  		priority = nla_data(tb[TCA_SKBEDIT_PRIORITY]);
ca9b0e27e072be Alexander Duyck   2008-09-12  147  	}
ca9b0e27e072be Alexander Duyck   2008-09-12  148  
ca9b0e27e072be Alexander Duyck   2008-09-12  149  	if (tb[TCA_SKBEDIT_QUEUE_MAPPING] != NULL) {
4a6a676f8c16ec Amritha Nambiar   2022-10-21  150  		if (is_tcf_skbedit_ingress(act_flags) &&
4a6a676f8c16ec Amritha Nambiar   2022-10-21  151  		    !(act_flags & TCA_ACT_FLAGS_SKIP_SW)) {
4a6a676f8c16ec Amritha Nambiar   2022-10-21  152  			NL_SET_ERR_MSG_MOD(extack, "\"queue_mapping\" option on receive side is hardware only, use skip_sw");
4a6a676f8c16ec Amritha Nambiar   2022-10-21  153  			return -EOPNOTSUPP;
4a6a676f8c16ec Amritha Nambiar   2022-10-21  154  		}
ca9b0e27e072be Alexander Duyck   2008-09-12  155  		flags |= SKBEDIT_F_QUEUE_MAPPING;
ca9b0e27e072be Alexander Duyck   2008-09-12  156  		queue_mapping = nla_data(tb[TCA_SKBEDIT_QUEUE_MAPPING]);
ca9b0e27e072be Alexander Duyck   2008-09-12  157  	}
1c55d62e77fa16 jamal             2009-10-15  158  
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  159  	if (tb[TCA_SKBEDIT_PTYPE] != NULL) {
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  160  		ptype = nla_data(tb[TCA_SKBEDIT_PTYPE]);
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  161  		if (!skb_pkt_type_ok(*ptype))
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  162  			return -EINVAL;
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  163  		flags |= SKBEDIT_F_PTYPE;
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  164  	}
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  165  
1c55d62e77fa16 jamal             2009-10-15  166  	if (tb[TCA_SKBEDIT_MARK] != NULL) {
1c55d62e77fa16 jamal             2009-10-15  167  		flags |= SKBEDIT_F_MARK;
1c55d62e77fa16 jamal             2009-10-15  168  		mark = nla_data(tb[TCA_SKBEDIT_MARK]);
1c55d62e77fa16 jamal             2009-10-15  169  	}
1c55d62e77fa16 jamal             2009-10-15  170  
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  171  	if (tb[TCA_SKBEDIT_MASK] != NULL) {
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  172  		flags |= SKBEDIT_F_MASK;
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  173  		mask = nla_data(tb[TCA_SKBEDIT_MASK]);
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  174  	}
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  175  
e7e3728bd776d1 Qiaobin Fu        2018-07-01  176  	if (tb[TCA_SKBEDIT_FLAGS] != NULL) {
e7e3728bd776d1 Qiaobin Fu        2018-07-01  177  		u64 *pure_flags = nla_data(tb[TCA_SKBEDIT_FLAGS]);
e7e3728bd776d1 Qiaobin Fu        2018-07-01  178  
38a6f0865796e2 Tonghao Zhang     2022-04-16  179  		if (*pure_flags & SKBEDIT_F_TXQ_SKBHASH) {
38a6f0865796e2 Tonghao Zhang     2022-04-16  180  			u16 *queue_mapping_max;
38a6f0865796e2 Tonghao Zhang     2022-04-16  181  
38a6f0865796e2 Tonghao Zhang     2022-04-16  182  			if (!tb[TCA_SKBEDIT_QUEUE_MAPPING] ||
38a6f0865796e2 Tonghao Zhang     2022-04-16  183  			    !tb[TCA_SKBEDIT_QUEUE_MAPPING_MAX]) {
38a6f0865796e2 Tonghao Zhang     2022-04-16  184  				NL_SET_ERR_MSG_MOD(extack, "Missing required range of queue_mapping.");
38a6f0865796e2 Tonghao Zhang     2022-04-16  185  				return -EINVAL;
38a6f0865796e2 Tonghao Zhang     2022-04-16  186  			}
38a6f0865796e2 Tonghao Zhang     2022-04-16  187  
38a6f0865796e2 Tonghao Zhang     2022-04-16  188  			queue_mapping_max =
38a6f0865796e2 Tonghao Zhang     2022-04-16  189  				nla_data(tb[TCA_SKBEDIT_QUEUE_MAPPING_MAX]);
38a6f0865796e2 Tonghao Zhang     2022-04-16  190  			if (*queue_mapping_max < *queue_mapping) {
38a6f0865796e2 Tonghao Zhang     2022-04-16  191  				NL_SET_ERR_MSG_MOD(extack, "The range of queue_mapping is invalid, max < min.");
38a6f0865796e2 Tonghao Zhang     2022-04-16  192  				return -EINVAL;
38a6f0865796e2 Tonghao Zhang     2022-04-16  193  			}
38a6f0865796e2 Tonghao Zhang     2022-04-16  194  
38a6f0865796e2 Tonghao Zhang     2022-04-16  195  			mapping_mod = *queue_mapping_max - *queue_mapping + 1;
be054cc66f739a Ruitong Liu       2026-02-14  196  			if (mapping_mod > U16_MAX) {
be054cc66f739a Ruitong Liu       2026-02-14  197  				NL_SET_ERR_MSG_MOD(extack, "The range of queue_mapping is invalid.");
be054cc66f739a Ruitong Liu       2026-02-14  198  				return -EINVAL;
be054cc66f739a Ruitong Liu       2026-02-14  199  			}
38a6f0865796e2 Tonghao Zhang     2022-04-16  200  			flags |= SKBEDIT_F_TXQ_SKBHASH;
38a6f0865796e2 Tonghao Zhang     2022-04-16  201  		}
e7e3728bd776d1 Qiaobin Fu        2018-07-01  202  		if (*pure_flags & SKBEDIT_F_INHERITDSFIELD)
e7e3728bd776d1 Qiaobin Fu        2018-07-01  203  			flags |= SKBEDIT_F_INHERITDSFIELD;
e7e3728bd776d1 Qiaobin Fu        2018-07-01  204  	}
e7e3728bd776d1 Qiaobin Fu        2018-07-01  205  
ca9b0e27e072be Alexander Duyck   2008-09-12  206  	parm = nla_data(tb[TCA_SKBEDIT_PARMS]);
7be8ef2cdbfe41 Dmytro Linkin     2019-08-01  207  	index = parm->index;
7be8ef2cdbfe41 Dmytro Linkin     2019-08-01  208  	err = tcf_idr_check_alloc(tn, &index, a, bind);
0190c1d452a91c Vlad Buslov       2018-07-05  209  	if (err < 0)
0190c1d452a91c Vlad Buslov       2018-07-05  210  		return err;
0190c1d452a91c Vlad Buslov       2018-07-05  211  	exists = err;
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  212  	if (exists && bind)
c2a67de9bb5433 Pedro Tammela     2023-12-29  213  		return ACT_P_BOUND;
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  214  
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  215  	if (!flags) {
af5d01842fe1fb Roman Mashak      2018-05-11  216  		if (exists)
65a206c01e8e7f Chris Mi          2017-08-30  217  			tcf_idr_release(*a, bind);
0190c1d452a91c Vlad Buslov       2018-07-05  218  		else
7be8ef2cdbfe41 Dmytro Linkin     2019-08-01  219  			tcf_idr_cleanup(tn, index);
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  220  		return -EINVAL;
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  221  	}
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  222  
5e1567aeb7fe0c Jamal Hadi Salim  2016-05-10  223  	if (!exists) {
38c6ccbde38ed2 Alexandre Cassen  2026-11-15  224  		ret = tcf_idr_create(tn, index, est, a,
38c6ccbde38ed2 Alexandre Cassen  2026-11-15  225  				     &act_skbedit_ops, bind, act_flags);
0190c1d452a91c Vlad Buslov       2018-07-05  226  		if (ret) {
7be8ef2cdbfe41 Dmytro Linkin     2019-08-01  227  			tcf_idr_cleanup(tn, index);
86062033feb8a1 WANG Cong         2014-02-11  228  			return ret;
0190c1d452a91c Vlad Buslov       2018-07-05  229  		}
ca9b0e27e072be Alexander Duyck   2008-09-12  230  
a85a970af265f1 WANG Cong         2016-07-25  231  		d = to_skbedit(*a);
ca9b0e27e072be Alexander Duyck   2008-09-12  232  		ret = ACT_P_CREATED;
ca9b0e27e072be Alexander Duyck   2008-09-12  233  	} else {
a85a970af265f1 WANG Cong         2016-07-25  234  		d = to_skbedit(*a);
695176bfe5dec2 Cong Wang         2021-07-29  235  		if (!(act_flags & TCA_ACT_FLAGS_REPLACE)) {
65a206c01e8e7f Chris Mi          2017-08-30  236  			tcf_idr_release(*a, bind);
ca9b0e27e072be Alexander Duyck   2008-09-12  237  			return -EEXIST;
ca9b0e27e072be Alexander Duyck   2008-09-12  238  		}
4e8ddd7f1758ca Vlad Buslov       2018-07-05  239  	}
d618f5fce5006a Alexandre Cassen  2026-12-17  240  
d618f5fce5006a Alexandre Cassen  2026-12-17  241  	/* Drivers never see the control action */
d618f5fce5006a Alexandre Cassen  2026-12-17 @242  	if (queue_mapping && is_tcf_skbedit_ingress((*a)->tcfa_flags) &&
d618f5fce5006a Alexandre Cassen  2026-12-17  243  	    parm->action != TC_ACT_PIPE && parm->action != TC_ACT_OK) {
d618f5fce5006a Alexandre Cassen  2026-12-17  244  		NL_SET_ERR_MSG_MOD(extack,
d618f5fce5006a Alexandre Cassen  2026-12-17  245  				   "\"queue_mapping\" option on receive side only supports \"pipe\" and \"pass\" control actions");
d618f5fce5006a Alexandre Cassen  2026-12-17  246  		err = -EOPNOTSUPP;
d618f5fce5006a Alexandre Cassen  2026-12-17  247  		goto release_idr;
d618f5fce5006a Alexandre Cassen  2026-12-17  248  	}
d618f5fce5006a Alexandre Cassen  2026-12-17  249  
ec7727bb24b01e Davide Caratti    2019-03-20  250  	err = tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);
ec7727bb24b01e Davide Caratti    2019-03-20  251  	if (err < 0)
ec7727bb24b01e Davide Caratti    2019-03-20  252  		goto release_idr;
ca9b0e27e072be Alexander Duyck   2008-09-12  253  
bf4afc53b77aea Linus Torvalds    2026-02-21  254  	params_new = kzalloc_obj(*params_new);
c749cdda9089eb Davide Caratti    2018-07-11  255  	if (unlikely(!params_new)) {
ec7727bb24b01e Davide Caratti    2019-03-20  256  		err = -ENOMEM;
ec7727bb24b01e Davide Caratti    2019-03-20  257  		goto put_chain;
c749cdda9089eb Davide Caratti    2018-07-11  258  	}
ca9b0e27e072be Alexander Duyck   2008-09-12  259  
c749cdda9089eb Davide Caratti    2018-07-11  260  	params_new->flags = flags;
ca9b0e27e072be Alexander Duyck   2008-09-12  261  	if (flags & SKBEDIT_F_PRIORITY)
c749cdda9089eb Davide Caratti    2018-07-11  262  		params_new->priority = *priority;
38a6f0865796e2 Tonghao Zhang     2022-04-16  263  	if (flags & SKBEDIT_F_QUEUE_MAPPING) {
c749cdda9089eb Davide Caratti    2018-07-11 @264  		params_new->queue_mapping = *queue_mapping;
38a6f0865796e2 Tonghao Zhang     2022-04-16  265  		params_new->mapping_mod = mapping_mod;
38a6f0865796e2 Tonghao Zhang     2022-04-16  266  	}
1c55d62e77fa16 jamal             2009-10-15  267  	if (flags & SKBEDIT_F_MARK)
c749cdda9089eb Davide Caratti    2018-07-11  268  		params_new->mark = *mark;
ff202ee1ed8f03 Jamal Hadi Salim  2016-07-02  269  	if (flags & SKBEDIT_F_PTYPE)
c749cdda9089eb Davide Caratti    2018-07-11  270  		params_new->ptype = *ptype;
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  271  	/* default behaviour is to use all the bits */
c749cdda9089eb Davide Caratti    2018-07-11  272  	params_new->mask = 0xffffffff;
4fe77d82ef80c7 Antonio Quartulli 2016-10-24  273  	if (flags & SKBEDIT_F_MASK)
c749cdda9089eb Davide Caratti    2018-07-11  274  		params_new->mask = *mask;
1c55d62e77fa16 jamal             2009-10-15  275  
1f376373bd225c Eric Dumazet      2025-07-09  276  	params_new->action = parm->action;
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  277  	spin_lock_bh(&d->tcf_lock);
ec7727bb24b01e Davide Caratti    2019-03-20  278  	goto_ch = tcf_action_set_ctrlact(*a, parm->action, goto_ch);
445d3749315f34 Paul E. McKenney  2019-09-23  279  	params_new = rcu_replace_pointer(d->params, params_new,
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  280  					 lockdep_is_held(&d->tcf_lock));
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  281  	spin_unlock_bh(&d->tcf_lock);
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  282  	if (params_new)
6d7a8df6dfe4d6 Vlad Buslov       2018-09-03  283  		kfree_rcu(params_new, rcu);
ec7727bb24b01e Davide Caratti    2019-03-20  284  	if (goto_ch)
ec7727bb24b01e Davide Caratti    2019-03-20  285  		tcf_chain_put_by_act(goto_ch);
ca9b0e27e072be Alexander Duyck   2008-09-12  286  
ca9b0e27e072be Alexander Duyck   2008-09-12  287  	return ret;
ec7727bb24b01e Davide Caratti    2019-03-20  288  put_chain:
ec7727bb24b01e Davide Caratti    2019-03-20  289  	if (goto_ch)
ec7727bb24b01e Davide Caratti    2019-03-20  290  		tcf_chain_put_by_act(goto_ch);
ec7727bb24b01e Davide Caratti    2019-03-20  291  release_idr:
ec7727bb24b01e Davide Caratti    2019-03-20  292  	tcf_idr_release(*a, bind);
ec7727bb24b01e Davide Caratti    2019-03-20  293  	return err;
ca9b0e27e072be Alexander Duyck   2008-09-12  294  }
ca9b0e27e072be Alexander Duyck   2008-09-12  295  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
