Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865829;
	b=KKOpZ+8yB2imq6fDvlF3DHqXnUKZBTch7KUrvPvWS9OwesxEi8aEP8JpJcC2ow4F63Hr
	 g1/ATud7DDDOrtQXgaJyc621S5GBj3pvV445yAKPSAoz1viB8Dy7InspjeUWpajs0vXx5
	 HOaMAG/GAs5k6NwmglO29Uu2eYjMjWnOY/aFGbZbieF2hBeciy2EM2W26FVfi9Pz0M0IQ
	 25tzNvKx0cncSorNuNzipJUSNTxGurvEoF6AqJeqTNv+lEYgBPFx5RjCAOPh04VUmT1hA
	 N0ys6MTJJ6qWr18KS260MXckmitY9djBXFTjmxVHTDmJovHIet+lnnCDR8P+rnMcViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865829;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OEwePFIqO/xnQLH7EYZtgbRph0frXL0Ud8prylGrDLc=;
	b=0o2XPxzJS5S0erssQDPJkDR0CiG5DNwcv/62GqqH2ARAMG4kjoE2ifMBOiZk3vFQ7t6V
	 ij/ibCFPgDtI/Op/Ln93P1U025mNAnhumBJWEbQfHFmPb+RgAjIolX5xs0YsFyzD3fq5c
	 E9jFiRnzYILnM0U6grq4r6V5L+/+52daiRp8EPHzQ+ei5WKg6wkxrfqJHGA6kV8BbXYkj
	 3o3YkZDTak13QmvqYCWJaUoeBVg5w41F71HwqpqqxdSmYt+H+Fll9Gza69zdJ6T3Ow8zA
	 sdL6hqKEm/biIe204HFkh9f/pBzwa2LEDWPKYZre3K5UeZP5BeVxIhEuRLgpSidhvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dAtmtWjl;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E18606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 04:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E18606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dAtmtWjl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798865828; x=1830401828;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=OEwePFIqO/xnQLH7EYZtgbRph0frXL0Ud8prylGrDLc=;
  b=dAtmtWjl7ZcbvEB50LqJ8+xJEtv8ybnqW375q8+DhWyBwQ0QRr96MZ+Z
   i56Yk1bqT6KYf1w1IPvAUSijdM9v3UrrHNjIOvIAxd8CzY9q0r2FbZpYc
   sTxuzWQ4gKwkyhEVc9MAW79QfTNmknj8n/fkTkYM5j4iZV7KEmsbPIrt2
   7kIyOofCvb4cOUfSuFcgRcIwGbK2I08YGr2Y0cgwJ+ecV8K+LdvkTfRbk
   mNM2vVEmcfIYnEPQ0X0c/Nxptg+xBxA8EhNkx/GR8YjmWbgr3EMoTajxN
   o3wj7RxJSGiUSm+DQ3Cd7DZD78l5pjlgcQMLHRe/JZ7EhitTn7oGyHD8S
   A==;
X-CSE-ConnectionGUID: 6HUXZXjRSPGD7O334/VBMQ==
X-CSE-MsgGUID: X6xacRkRRrKT2UrvUOM+TA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7699445"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7699445"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 20:57:05 -0800
X-CSE-ConnectionGUID: yWycYhulR9ityzuuufi/jQ==
X-CSE-MsgGUID: avxrKHYFQ3W6sx/j/Ryfzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21019746"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 20:57:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjrAq-00000000191-1Xkp;
	Sat, 02 Jan 2027 04:57:00 +0000
Date: Sat, 2 Jan 2027 05:56:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH] netfilter: nfnetlink_queue: fix ct->ext race between GSO
 segments
Message-ID: <20270102055120.6Zv5XaSr-lkp@intel.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231122607.5128-1-contact@marulee.dev>
References: <20261231122607.5128-1-contact@marulee.dev>
TO: Yongjin Lee <contact@marulee.dev>
TO: pablo@netfilter.org
TO: fw@strlen.de
CC: netfilter-devel@vger.kernel.org
CC: coreteam@netfilter.org

Hi Yongjin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on nf-next/main]
[also build test WARNING on netfilter-nf/main linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yongjin-Lee/netfilter-nfnetlink_queue-fix-ct-ext-race-between-GSO-segments/20261231-212607
base:   https://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git main
patch link:    https://lore.kernel.org/r/20261231122607.5128-1-contact%40marulee.dev
patch subject: [PATCH] netfilter: nfnetlink_queue: fix ct->ext race between GSO segments
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102055120.6Zv5XaSr-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102055120.6Zv5XaSr-lkp@intel.com/

smatch warnings:
net/netfilter/nfnetlink_queue.c:1061 nfqnl_build_packet_message() error: we previously assumed 'nfnl_ct' could be null (see line 868)

vim +/nfnl_ct +1061 net/netfilter/nfnetlink_queue.c

b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   784  
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   785  static struct sk_buff *
7433268783eda2 net/netfilter/nfnetlink_queue_core.c Gao feng              2013-09-23   786  nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   787  			   struct nf_queue_entry *entry,
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   788  			   __be32 **packet_id_ptr,
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   789  			   struct nfqnl_ct_snapshot *snapshot)
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   790  {
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   791  	size_t size;
c5b0db3263b925 net/netfilter/nfnetlink_queue.c      Florian Westphal      2016-02-18   792  	size_t data_len = 0, cap_len = 0;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   793  	unsigned int ct_start;
af2806f8f90a15 net/netfilter/nfnetlink_queue_core.c Thomas Graf           2013-12-13   794  	unsigned int hlen = 0;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   795  	struct sk_buff *skb;
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   796  	struct nlattr *nla;
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   797  	struct nfqnl_msg_packet_hdr *pmsg;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   798  	struct nlmsghdr *nlh;
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   799  	struct sk_buff *entskb = entry->skb;
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   800  	struct net_device *indev;
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   801  	struct net_device *outdev;
9cb0176654a7dc net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2012-06-07   802  	struct nf_conn *ct = NULL;
b43c2793f5e991 net/netfilter/nfnetlink_queue.c      Florian Westphal      2021-11-26   803  	enum ip_conntrack_info ctinfo = 0;
285c8a7a58158c net/netfilter/nfnetlink_queue.c      Florian Westphal      2022-01-07   804  	const struct nfnl_ct_hook *nfnl_ct;
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29   805  	bool csum_verify;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   806  	bool ct_export = false;
778b09d91baafb net/netfilter/nfnetlink_queue.c      Chenyuan Yang         2025-03-13   807  	struct lsm_context ctx = { NULL, 0, 0 };
3b44cd0998678b net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-12-20   808  	int seclen = 0;
80fcec675112bd net/netfilter/nfnetlink_queue.c      Martin KaFai Lau      2022-03-02   809  	ktime_t tstamp;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   810  
573ce260b385a4 net/netfilter/nfnetlink_queue_core.c Hong zhi guo          2013-03-27   811  	size = nlmsg_total_size(sizeof(struct nfgenmsg))
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   812  		+ nla_total_size(sizeof(struct nfqnl_msg_packet_hdr))
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   813  		+ nla_total_size(sizeof(u_int32_t))	/* ifindex */
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   814  		+ nla_total_size(sizeof(u_int32_t))	/* ifindex */
1109a90c01177e net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2014-10-01   815  #if IS_ENABLED(CONFIG_BRIDGE_NETFILTER)
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   816  		+ nla_total_size(sizeof(u_int32_t))	/* ifindex */
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   817  		+ nla_total_size(sizeof(u_int32_t))	/* ifindex */
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   818  #endif
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   819  		+ nla_total_size(sizeof(u_int32_t))	/* mark */
8b5413647262dd net/netfilter/nfnetlink_queue.c      Nicolas Dichtel       2022-01-17   820  		+ nla_total_size(sizeof(u_int32_t))	/* priority */
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28   821  		+ nla_total_size(sizeof(struct nfqnl_msg_packet_hw))
7237190df8c412 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-04-19   822  		+ nla_total_size(sizeof(u_int32_t))	/* skbinfo */
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27   823  #if IS_ENABLED(CONFIG_CGROUP_NET_CLASSID)
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27   824  		+ nla_total_size(sizeof(u_int32_t))	/* classid */
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27   825  #endif
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17   826  		+ nla_total_size(sizeof(u_int32_t));	/* cap_len */
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17   827  
80fcec675112bd net/netfilter/nfnetlink_queue.c      Martin KaFai Lau      2022-03-02   828  	tstamp = skb_tstamp_cond(entskb, false);
80fcec675112bd net/netfilter/nfnetlink_queue.c      Martin KaFai Lau      2022-03-02   829  	if (tstamp)
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17   830  		size += nla_total_size(sizeof(struct nfqnl_msg_packet_timestamp));
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   831  
15824ab29f364a net/netfilter/nfnetlink_queue.c      Stephane Bryant       2016-03-26   832  	size += nfqnl_get_bridge_size(entry);
15824ab29f364a net/netfilter/nfnetlink_queue.c      Stephane Bryant       2016-03-26   833  
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   834  	if (entry->state.hook <= NF_INET_FORWARD ||
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   835  	   (entry->state.hook == NF_INET_POST_ROUTING && entskb->sk == NULL))
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29   836  		csum_verify = !skb_csum_unnecessary(entskb);
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29   837  	else
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29   838  		csum_verify = false;
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29   839  
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   840  	outdev = entry->state.out;
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   841  
14cd5d4a0125f6 net/netfilter/nfnetlink_queue.c      Mark Rutland          2017-10-23   842  	switch ((enum nfqnl_config_mode)READ_ONCE(queue->copy_mode)) {
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   843  	case NFQNL_COPY_META:
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   844  	case NFQNL_COPY_NONE:
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   845  		break;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   846  
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   847  	case NFQNL_COPY_PACKET:
00bd1cc24a7dd2 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-04-19   848  		if (!(queue->flags & NFQA_CFG_F_GSO) &&
00bd1cc24a7dd2 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-04-19   849  		    entskb->ip_summed == CHECKSUM_PARTIAL &&
26a77d02891ab6 net/netfilter/nfnetlink_queue.c      Antonio Ojea          2024-06-27   850  		    nf_queue_checksum_help(entskb))
e7dfb09a3624a3 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2005-09-06   851  			return NULL;
c463ac972315a0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2010-06-09   852  
da5b58478a9c1b net/netfilter/nfnetlink_queue.c      Florian Westphal      2026-07-05   853  		data_len = nfqnl_get_data_len(entskb, READ_ONCE(queue->copy_range));
af2806f8f90a15 net/netfilter/nfnetlink_queue_core.c Thomas Graf           2013-12-13   854  		hlen = skb_zerocopy_headlen(entskb);
af2806f8f90a15 net/netfilter/nfnetlink_queue_core.c Thomas Graf           2013-12-13   855  		hlen = min_t(unsigned int, hlen, data_len);
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17   856  		size += sizeof(struct nlattr) + hlen;
6ee584be3ee30f net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2012-09-24   857  		cap_len = entskb->len;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   858  		break;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   859  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   860  
a4b4766c3cebb4 net/netfilter/nfnetlink_queue.c      Ken-ichirou MATSUZAWA 2015-10-05   861  	nfnl_ct = rcu_dereference(nfnl_ct_hook);
8e662164abb4a8 net/netfilter/nfnetlink_queue.c      Arnd Bergmann         2015-11-19   862  
83ace77f511750 net/netfilter/nfnetlink_queue.c      Florian Westphal      2021-01-20   863  #if IS_ENABLED(CONFIG_NF_CONNTRACK)
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   864  	if (READ_ONCE(queue->flags) & NFQA_CFG_F_CONNTRACK) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   865  		ct_export = true;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   866  		if (snapshot && snapshot->ready) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   867  			size += snapshot->len;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31  @868  		} else if (nfnl_ct) {
83ace77f511750 net/netfilter/nfnetlink_queue.c      Florian Westphal      2021-01-20   869  			ct = nf_ct_get(entskb, &ctinfo);
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   870  			if (ct) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   871  				/* Order the first GSO snapshot's extension reads
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   872  				 * after the pre-segmentation ownership check.
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   873  				 */
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   874  				if (snapshot)
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   875  					smp_acquire__after_ctrl_dep();
a4b4766c3cebb4 net/netfilter/nfnetlink_queue.c      Ken-ichirou MATSUZAWA 2015-10-05   876  				size += nfnl_ct->build_size(ct);
b7bd1809e07844 net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2015-09-30   877  			}
b7bd1809e07844 net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2015-09-30   878  		}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   879  	}
83ace77f511750 net/netfilter/nfnetlink_queue.c      Florian Westphal      2021-01-20   880  #endif
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   881  
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20   882  	if (queue->flags & NFQA_CFG_F_UID_GID) {
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20   883  		size += (nla_total_size(sizeof(u_int32_t))	/* uid */
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20   884  			+ nla_total_size(sizeof(u_int32_t)));	/* gid */
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20   885  	}
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20   886  
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12   887  	if ((queue->flags & NFQA_CFG_F_SECCTX) && entskb->sk) {
2d470c778120d3 net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-10-23   888  		seclen = nfqnl_get_sk_secctx(entskb, &ctx);
3b44cd0998678b net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-12-20   889  		if (seclen < 0)
3b44cd0998678b net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-12-20   890  			return NULL;
3b44cd0998678b net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-12-20   891  		if (seclen)
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12   892  			size += nla_total_size(seclen);
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12   893  	}
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12   894  
c5b0db3263b925 net/netfilter/nfnetlink_queue.c      Florian Westphal      2016-02-18   895  	skb = alloc_skb(size, GFP_ATOMIC);
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26   896  	if (!skb) {
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26   897  		skb_tx_error(entskb);
77c1c03c5b8ef2 net/netfilter/nfnetlink_queue.c      Liping Zhang          2017-03-28   898  		goto nlmsg_failure;
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26   899  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   900  
19c28b1374fb10 net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2021-03-30   901  	nlh = nfnl_msg_put(skb, 0, 0,
dedb67c4b4e5fa net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2017-03-28   902  			   nfnl_msg_type(NFNL_SUBSYS_QUEUE, NFQNL_MSG_PACKET),
19c28b1374fb10 net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2021-03-30   903  			   0, entry->state.pf, NFNETLINK_V0,
19c28b1374fb10 net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2021-03-30   904  			   htons(queue->queue_num));
3da07c0c2b5a13 net/netfilter/nfnetlink_queue_core.c David S. Miller       2012-06-26   905  	if (!nlh) {
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26   906  		skb_tx_error(entskb);
3da07c0c2b5a13 net/netfilter/nfnetlink_queue_core.c David S. Miller       2012-06-26   907  		kfree_skb(skb);
77c1c03c5b8ef2 net/netfilter/nfnetlink_queue.c      Liping Zhang          2017-03-28   908  		goto nlmsg_failure;
3da07c0c2b5a13 net/netfilter/nfnetlink_queue_core.c David S. Miller       2012-06-26   909  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   910  
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   911  	nla = __nla_reserve(skb, NFQA_PACKET_HDR, sizeof(*pmsg));
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   912  	pmsg = nla_data(nla);
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   913  	pmsg->hw_protocol	= entskb->protocol;
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   914  	pmsg->hook		= entry->state.hook;
5863702a3421b0 net/netfilter/nfnetlink_queue.c      Eric Dumazet          2011-07-19   915  	*packet_id_ptr		= &pmsg->packet_id;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   916  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   917  	if (snapshot) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   918  		/* CT must start at the same offset in every GSO segment. */
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   919  		ct_start = skb->len;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   920  		if (snapshot->ready) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   921  			if (ct_export && snapshot->len) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   922  				if (skb_tailroom(skb) < snapshot->len)
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   923  					goto nla_put_failure;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   924  				skb_put_data(skb, snapshot->data, snapshot->len);
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   925  			}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   926  		} else {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   927  			unsigned int ct_len;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   928  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   929  			if (ct) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   930  				int ret;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   931  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   932  				ret = nfnl_ct->build(skb, ct, ctinfo, NFQA_CT, NFQA_CT_INFO);
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   933  				if (ret < 0)
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   934  					goto nla_put_failure;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   935  			}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   936  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   937  			ct_len = skb->len - ct_start;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   938  			if (ct_len) {
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   939  				const u8 *ct_data = skb->data + ct_start;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   940  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   941  				snapshot->data = kmemdup(ct_data, ct_len, GFP_ATOMIC);
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   942  				if (!snapshot->data)
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   943  					goto nla_put_failure;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   944  			}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   945  			snapshot->len = ct_len;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   946  			snapshot->ready = true;
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   947  		}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   948  	}
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31   949  
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   950  	indev = entry->state.in;
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   951  	if (indev) {
1109a90c01177e net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2014-10-01   952  #if !IS_ENABLED(CONFIG_BRIDGE_NETFILTER)
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   953  		if (nla_put_be32(skb, NFQA_IFINDEX_INDEV, htonl(indev->ifindex)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   954  			goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   955  #else
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   956  		if (entry->state.pf == PF_BRIDGE) {
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   957  			/* Case 1: indev is physical input device, we need to
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   958  			 * look for bridge group (when called from
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   959  			 * netfilter_bridge) */
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   960  			if (nla_put_be32(skb, NFQA_IFINDEX_PHYSINDEV,
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   961  					 htonl(indev->ifindex)) ||
ccb9fd4b87538c net/netfilter/nfnetlink_queue.c      Florian Westphal      2026-06-02   962  			    nfqnl_put_master_ifindex(skb, NFQA_IFINDEX_INDEV, indev))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   963  				goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   964  		} else {
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   965  			int physinif;
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   966  
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   967  			/* Case 2: indev is bridge group, we need to look for
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   968  			 * physical device (when called from ipv4) */
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   969  			if (nla_put_be32(skb, NFQA_IFINDEX_INDEV,
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   970  					 htonl(indev->ifindex)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   971  				goto nla_put_failure;
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   972  
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   973  			physinif = nf_bridge_get_physinif(entskb);
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   974  			if (physinif &&
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   975  			    nla_put_be32(skb, NFQA_IFINDEX_PHYSINDEV,
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   976  					 htonl(physinif)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   977  				goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   978  		}
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   979  #endif
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   980  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   981  
3e4ead4fe5d0d9 net/netfilter/nfnetlink_queue.c      Jesper Juhl           2006-01-05   982  	if (outdev) {
1109a90c01177e net/netfilter/nfnetlink_queue_core.c Pablo Neira Ayuso     2014-10-01   983  #if !IS_ENABLED(CONFIG_BRIDGE_NETFILTER)
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   984  		if (nla_put_be32(skb, NFQA_IFINDEX_OUTDEV, htonl(outdev->ifindex)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   985  			goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   986  #else
1d1de89b9a4746 net/netfilter/nfnetlink_queue_core.c David S. Miller       2015-04-03   987  		if (entry->state.pf == PF_BRIDGE) {
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   988  			/* Case 1: outdev is physical output device, we need to
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   989  			 * look for bridge group (when called from
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   990  			 * netfilter_bridge) */
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   991  			if (nla_put_be32(skb, NFQA_IFINDEX_PHYSOUTDEV,
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   992  					 htonl(outdev->ifindex)) ||
ccb9fd4b87538c net/netfilter/nfnetlink_queue.c      Florian Westphal      2026-06-02   993  			    nfqnl_put_master_ifindex(skb, NFQA_IFINDEX_OUTDEV, outdev))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29   994  				goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   995  		} else {
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   996  			int physoutif;
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02   997  
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   998  			/* Case 2: outdev is bridge group, we need to look for
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09   999  			 * physical output device (when called from ipv4) */
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1000  			if (nla_put_be32(skb, NFQA_IFINDEX_OUTDEV,
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1001  					 htonl(outdev->ifindex)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1002  				goto nla_put_failure;
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02  1003  
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02  1004  			physoutif = nf_bridge_get_physoutif(entskb);
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02  1005  			if (physoutif &&
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1006  			    nla_put_be32(skb, NFQA_IFINDEX_PHYSOUTDEV,
c737b7c4510026 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2015-04-02  1007  					 htonl(physoutif)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1008  				goto nla_put_failure;
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1009  		}
fbcd923c3e0c8e net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1010  #endif
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1011  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1012  
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1013  	if (entskb->mark &&
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1014  	    nla_put_be32(skb, NFQA_MARK, htonl(entskb->mark)))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1015  		goto nla_put_failure;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1016  
8b5413647262dd net/netfilter/nfnetlink_queue.c      Nicolas Dichtel       2022-01-17  1017  	if (entskb->priority &&
8b5413647262dd net/netfilter/nfnetlink_queue.c      Nicolas Dichtel       2022-01-17  1018  	    nla_put_be32(skb, NFQA_PRIORITY, htonl(entskb->priority)))
8b5413647262dd net/netfilter/nfnetlink_queue.c      Nicolas Dichtel       2022-01-17  1019  		goto nla_put_failure;
8b5413647262dd net/netfilter/nfnetlink_queue.c      Nicolas Dichtel       2022-01-17  1020  
2c38de4c1f8da7 net/netfilter/nfnetlink_queue.c      Nicolas Cavallari     2011-06-16  1021  	if (indev && entskb->dev &&
ebb966d3bdfed5 net/netfilter/nfnetlink_queue.c      Ignacy Gawędzki       2021-12-10  1022  	    skb_mac_header_was_set(entskb) &&
ebb966d3bdfed5 net/netfilter/nfnetlink_queue.c      Ignacy Gawędzki       2021-12-10  1023  	    skb_mac_header_len(entskb) != 0) {
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1024  		struct nfqnl_msg_packet_hw phw;
e4d091d7bf787c net/netfilter/nfnetlink_queue_core.c Dan Carpenter         2013-08-01  1025  		int len;
e4d091d7bf787c net/netfilter/nfnetlink_queue_core.c Dan Carpenter         2013-08-01  1026  
e4d091d7bf787c net/netfilter/nfnetlink_queue_core.c Dan Carpenter         2013-08-01  1027  		memset(&phw, 0, sizeof(phw));
e4d091d7bf787c net/netfilter/nfnetlink_queue_core.c Dan Carpenter         2013-08-01  1028  		len = dev_parse_header(entskb, phw.hw_addr);
b95cce3576813a net/netfilter/nfnetlink_queue.c      Stephen Hemminger     2007-09-26  1029  		if (len) {
98a4a86128d717 net/netfilter/nfnetlink_queue.c      Al Viro               2006-11-08  1030  			phw.hw_addrlen = htons(len);
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1031  			if (nla_put(skb, NFQA_HWADDR, sizeof(phw), &phw))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1032  				goto nla_put_failure;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1033  		}
b95cce3576813a net/netfilter/nfnetlink_queue.c      Stephen Hemminger     2007-09-26  1034  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1035  
15824ab29f364a net/netfilter/nfnetlink_queue.c      Stephane Bryant       2016-03-26  1036  	if (nfqnl_put_bridge(entry, skb) < 0)
15824ab29f364a net/netfilter/nfnetlink_queue.c      Stephane Bryant       2016-03-26  1037  		goto nla_put_failure;
15824ab29f364a net/netfilter/nfnetlink_queue.c      Stephane Bryant       2016-03-26  1038  
80fcec675112bd net/netfilter/nfnetlink_queue.c      Martin KaFai Lau      2022-03-02  1039  	if (entry->state.hook <= NF_INET_FORWARD && tstamp) {
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1040  		struct nfqnl_msg_packet_timestamp ts;
80fcec675112bd net/netfilter/nfnetlink_queue.c      Martin KaFai Lau      2022-03-02  1041  		struct timespec64 kts = ktime_to_timespec64(tstamp);
b28b1e826f818c net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2015-10-04  1042  
b28b1e826f818c net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2015-10-04  1043  		ts.sec = cpu_to_be64(kts.tv_sec);
b28b1e826f818c net/netfilter/nfnetlink_queue.c      Pablo Neira Ayuso     2015-10-04  1044  		ts.usec = cpu_to_be64(kts.tv_nsec / NSEC_PER_USEC);
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1045  
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1046  		if (nla_put(skb, NFQA_TIMESTAMP, sizeof(ts), &ts))
a447189e073bf6 net/netfilter/nfnetlink_queue.c      David S. Miller       2012-03-29  1047  			goto nla_put_failure;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1048  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1049  
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20  1050  	if ((queue->flags & NFQA_CFG_F_UID_GID) && entskb->sk &&
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20  1051  	    nfqnl_put_sk_uidgid(skb, entskb->sk) < 0)
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20  1052  		goto nla_put_failure;
08c0cad69f32ad net/netfilter/nfnetlink_queue_core.c Valentina Giusti      2013-12-20  1053  
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27  1054  	if (nfqnl_put_sk_classid(skb, entskb->sk) < 0)
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27  1055  		goto nla_put_failure;
28c1b6df436819 net/netfilter/nfnetlink_queue.c      Eric Sage             2023-03-27  1056  
3b44cd0998678b net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-12-20  1057  	if (seclen > 0 && nla_put(skb, NFQA_SECCTX, ctx.len, ctx.context))
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12  1058  		goto nla_put_failure;
ef493bd930ae48 net/netfilter/nfnetlink_queue_core.c Roman Kubiak          2015-06-12  1059  
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31  1060  	if (!snapshot && ct &&
b6e562c9d1e949 net/netfilter/nfnetlink_queue.c      Yongjin Lee           2026-12-31 @1061  	    nfnl_ct->build(skb, ct, ctinfo, NFQA_CT, NFQA_CT_INFO) < 0)
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1062  		goto nla_put_failure;
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1063  
7f87712c015251 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-04  1064  	if (cap_len > data_len &&
7f87712c015251 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-04  1065  	    nla_put_be32(skb, NFQA_CAP_LEN, htonl(cap_len)))
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1066  		goto nla_put_failure;
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1067  
496e4ae7dc944f net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-06-29  1068  	if (nfqnl_put_packet_info(skb, entskb, csum_verify))
7237190df8c412 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-04-19  1069  		goto nla_put_failure;
7237190df8c412 net/netfilter/nfnetlink_queue_core.c Florian Westphal      2013-04-19  1070  
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1071  	if (data_len) {
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28  1072  		struct nlattr *nla;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1073  
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1074  		if (skb_tailroom(skb) < sizeof(*nla) + hlen)
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1075  			goto nla_put_failure;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1076  
4df864c1d9afb4 net/netfilter/nfnetlink_queue.c      Johannes Berg         2017-06-16  1077  		nla = skb_put(skb, sizeof(*nla));
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28  1078  		nla->nla_type = NFQA_PAYLOAD;
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1079  		nla->nla_len = nla_attr_size(data_len);
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1080  
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26  1081  		if (skb_zerocopy(skb, entskb, data_len, hlen))
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26  1082  			goto nla_put_failure;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1083  	}
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1084  
ae08ce0021087a net/netfilter/nfnetlink_queue_core.c Eric Dumazet          2013-03-17  1085  	nlh->nlmsg_len = skb->len;
2d470c778120d3 net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-10-23  1086  	if (seclen >= 0)
2d470c778120d3 net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-10-23  1087  		security_release_secctx(&ctx);
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1088  	return skb;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1089  
df6fb868d61186 net/netfilter/nfnetlink_queue.c      Patrick McHardy       2007-09-28  1090  nla_put_failure:
36d5fe6a000790 net/netfilter/nfnetlink_queue_core.c Zoltan Kiss           2014-03-26  1091  	skb_tx_error(entskb);
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1092  	kfree_skb(skb);
e87cc4728f0e2f net/netfilter/nfnetlink_queue.c      Joe Perches           2012-05-13  1093  	net_err_ratelimited("nf_queue: error creating packet message\n");
77c1c03c5b8ef2 net/netfilter/nfnetlink_queue.c      Liping Zhang          2017-03-28  1094  nlmsg_failure:
2d470c778120d3 net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-10-23  1095  	if (seclen >= 0)
2d470c778120d3 net/netfilter/nfnetlink_queue.c      Casey Schaufler       2024-10-23  1096  		security_release_secctx(&ctx);
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1097  	return NULL;
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1098  }
7af4cc3fa158ff net/netfilter/nfnetlink_queue.c      Harald Welte          2005-08-09  1099  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
