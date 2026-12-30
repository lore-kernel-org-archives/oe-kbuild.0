Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621133;
	b=eX8WRakVUEvhENwpAI7hXo4ZARI0pR2su+QcKxqsQgKRPSkMC8wd5y+adY29DxtN1a2C
	 mRaFtciU99+S4R1QGPzdS7GMk7cfEu2MiKULs2kqWjKw7otGOJHOYKAZwOEULCWtWbatC
	 9Sv++gGoDDufn970uyVr/ZQ3zxneR53H8kXj8+7nc+nlHKNLVsJ2g7AXLoXR08Lm4/8ap
	 1/BOsahFAgJxnITicBGTrqrU4AdP0MlELZASmIW0mBWJ66JKosnH0IytfRD2uBc6wMEp7
	 E+AMkz9A/UV9yJh7Dw0nnqYR0eYH2h3hQ+01n4n/mSLTD8KJrde9yhhbQ+fbV0NTFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621133;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=CCe9lWS5WYQVrPYRAZxSo7fNAfuS+LfhSAaPmAwNfEg=;
	b=qWC99oo7SikSLq55v1/xFcQNrJznFTcdYw7kW6irW3GCOl5AU7+7cM0f+FO0g8YfOvHx
	 Lpj0Pi0ho6ZYYMaoQoPrdhuZGevOYDNEH/nK6hGzX3Svkek4xgNkuHz6JQdWR1gThyvTO
	 opvKOH2Hqap7cHO0tD87FlmORDFk4PkkN3Fv463MnG5qLltQBygBd4Thn2S8zSe63mzRH
	 sLO3BiwAY1/9vVT0rQi2Psu8Eght+JcIrcMlXULK6I+6D9Wh75I0cP6H12gh4m4zsPXRX
	 d6/agsKtpstVlekxwtIxBhFZl87rB2Us8hC91BZEvND6T2IHjpd58vIXj0M3YU9M6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZT1/xGiM";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DA7606A683
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 08:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DA7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZT1/xGiM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798621133; x=1830157133;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=CCe9lWS5WYQVrPYRAZxSo7fNAfuS+LfhSAaPmAwNfEg=;
  b=ZT1/xGiMt/XN64vM+ZS9oSobu69zYiqw5OqU9ffODeHIg9uO85kreERT
   T0+0hhDSq+0eFpP+klG528y6t0U3MyOrix8IZX4ONT+VdZzNWQFSsti4q
   fgLM1JeHWgst5LRX14ivibrDv2S9G7SsuQRQUwRXSKJ9xqyN2vl0p1GmQ
   kj/LfXPx5DBiqjUGTLOdi0cJ7h2YGg3qBbGPGzjcYQKppsU9GKVvgoLq1
   Ej5sDBmD93Zq5mJ/0CaJdJJGc+GfY/JyVil+TLC6RXbtyJ08R2SG/wEi0
   qvQtih4C9jHaLQhb58yCfAq3XCmryb4L3ai/1nEMvK783L2w/2fZ+9yxm
   g==;
X-CSE-ConnectionGUID: LCChONpySOi9j3qX029SrQ==
X-CSE-MsgGUID: QyCevp8vTJ6pmmoh6VAn0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7481081"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7481081"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 00:58:51 -0800
X-CSE-ConnectionGUID: 0ixPM8ZkQGWPChchDB9rgQ==
X-CSE-MsgGUID: zfIuszNoQDqW5/LT1Hm8WA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20507750"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 00:58:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xipWC-000000004Yr-1VYB;
	Wed, 30 Dec 2026 08:58:48 +0000
Date: Wed, 30 Dec 2026 09:58:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <20261230095001.WPp07hcz-lkp@intel.com>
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
In-Reply-To: <20261229002024.733512-2-danilabutsuk@yandex.ru>
References: <20261229002024.733512-2-danilabutsuk@yandex.ru>
TO: Butsuk Danila <danilabutsuk@yandex.ru>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Rasmus Villemoes <linux@rasmusvillemoes.dk>
CC: linux-kernel@vger.kernel.org
CC: Butsuk Danila <vacuum.infinitum@gmail.com>

Hi Butsuk,

kernel test robot noticed the following build warnings:

[auto build test WARNING on akpm-mm/mm-everything]
[also build test WARNING on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Butsuk-Danila/container_of-expand-ptr-once-and-preserve-const-in-container_of_const/20261229-072023
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261229002024.733512-2-danilabutsuk%40yandex.ru
patch subject: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
:::::: branch date: 32 hours ago
:::::: commit date: 32 hours ago
config: i386-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230095001.WPp07hcz-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261230095001.WPp07hcz-lkp@intel.com/

New smatch warnings:
net/ipv6/route.c:5926 rt6_fill_node() warn: variable dereferenced before check 'dst' (see line 5837)
net/ipv4/icmp.c:610 icmp_route_lookup() error: we previously assumed 'rt2' could be null (see line 598)

Old smatch warnings:
net/ipv6/route.c:3515 ip6_route_check_nh() error: we previously assumed '_dev' could be null (see line 3476)
net/ipv4/icmp.c:533 icmp_route_lookup() warn: variable dereferenced before IS_ERR check 'dst' (see line 532)
net/ipv4/icmp.c:627 icmp_route_lookup() warn: passing zero to 'ERR_PTR'

vim +/dst +5926 net/ipv6/route.c

f88d8ea67fbdba David Ahern           2019-06-03  5830  
d4ead6b34b67fd David Ahern           2018-04-17  5831  static int rt6_fill_node(struct net *net, struct sk_buff *skb,
8d1c802b2815ed David Ahern           2018-04-17  5832  			 struct fib6_info *rt, struct dst_entry *dst,
d4ead6b34b67fd David Ahern           2018-04-17  5833  			 struct in6_addr *dest, struct in6_addr *src,
15e473046cb6e5 Eric W. Biederman     2012-09-07  5834  			 int iif, int type, u32 portid, u32 seq,
b0215102356bef Yuyang Huang          2026-08-08  5835  			 unsigned int flags, enum rt_del_reason del_reason)
^1da177e4c3f41 Linus Torvalds        2005-04-16  5836  {
e8dfd42c17faf1 Eric Dumazet          2024-04-26 @5837  	struct rt6_info *rt6 = dst_rt6_info(dst);
22d0bd82cc7cec Xin Long              2018-09-11  5838  	struct rt6key *rt6_dst, *rt6_src;
22d0bd82cc7cec Xin Long              2018-09-11  5839  	u32 *pmetrics, table, rt6_flags;
f88d8ea67fbdba David Ahern           2019-06-03  5840  	unsigned char nh_flags = 0;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5841  	struct nlmsghdr *nlh;
22d0bd82cc7cec Xin Long              2018-09-11  5842  	struct rtmsg *rtm;
d4ead6b34b67fd David Ahern           2018-04-17  5843  	long expires = 0;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5844  
15e473046cb6e5 Eric W. Biederman     2012-09-07  5845  	nlh = nlmsg_put(skb, portid, seq, type, sizeof(*rtm), flags);
3830847396fa6d David S. Miller       2011-12-03  5846  	if (!nlh)
26932566a42d46 Patrick McHardy       2007-01-31  5847  		return -EMSGSIZE;
2d7202bfdd2868 Thomas Graf           2006-08-22  5848  
22d0bd82cc7cec Xin Long              2018-09-11  5849  	if (rt6) {
22d0bd82cc7cec Xin Long              2018-09-11  5850  		rt6_dst = &rt6->rt6i_dst;
22d0bd82cc7cec Xin Long              2018-09-11  5851  		rt6_src = &rt6->rt6i_src;
22d0bd82cc7cec Xin Long              2018-09-11  5852  		rt6_flags = rt6->rt6i_flags;
22d0bd82cc7cec Xin Long              2018-09-11  5853  	} else {
22d0bd82cc7cec Xin Long              2018-09-11  5854  		rt6_dst = &rt->fib6_dst;
22d0bd82cc7cec Xin Long              2018-09-11  5855  		rt6_src = &rt->fib6_src;
22d0bd82cc7cec Xin Long              2018-09-11  5856  		rt6_flags = rt->fib6_flags;
22d0bd82cc7cec Xin Long              2018-09-11  5857  	}
22d0bd82cc7cec Xin Long              2018-09-11  5858  
2d7202bfdd2868 Thomas Graf           2006-08-22  5859  	rtm = nlmsg_data(nlh);
^1da177e4c3f41 Linus Torvalds        2005-04-16  5860  	rtm->rtm_family = AF_INET6;
22d0bd82cc7cec Xin Long              2018-09-11  5861  	rtm->rtm_dst_len = rt6_dst->plen;
22d0bd82cc7cec Xin Long              2018-09-11  5862  	rtm->rtm_src_len = rt6_src->plen;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5863  	rtm->rtm_tos = 0;
93c2fb253d177a David Ahern           2018-04-18  5864  	if (rt->fib6_table)
93c2fb253d177a David Ahern           2018-04-18  5865  		table = rt->fib6_table->tb6_id;
c71099acce9334 Thomas Graf           2006-08-04  5866  	else
9e762a4a89b302 Patrick McHardy       2006-08-10  5867  		table = RT6_TABLE_UNSPEC;
97f0082a059221 Kalash Nainwal        2019-02-20  5868  	rtm->rtm_table = table < 256 ? table : RT_TABLE_COMPAT;
c78679e8f31b86 David S. Miller       2012-04-01  5869  	if (nla_put_u32(skb, RTA_TABLE, table))
c78679e8f31b86 David S. Miller       2012-04-01  5870  		goto nla_put_failure;
e8478e80e5a74f David Ahern           2018-04-17  5871  
e8478e80e5a74f David Ahern           2018-04-17  5872  	rtm->rtm_type = rt->fib6_type;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5873  	rtm->rtm_flags = 0;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5874  	rtm->rtm_scope = RT_SCOPE_UNIVERSE;
93c2fb253d177a David Ahern           2018-04-18  5875  	rtm->rtm_protocol = rt->fib6_protocol;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5876  
22d0bd82cc7cec Xin Long              2018-09-11  5877  	if (rt6_flags & RTF_CACHE)
^1da177e4c3f41 Linus Torvalds        2005-04-16  5878  		rtm->rtm_flags |= RTM_F_CLONED;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5879  
d4ead6b34b67fd David Ahern           2018-04-17  5880  	if (dest) {
d4ead6b34b67fd David Ahern           2018-04-17  5881  		if (nla_put_in6_addr(skb, RTA_DST, dest))
c78679e8f31b86 David S. Miller       2012-04-01  5882  			goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5883  		rtm->rtm_dst_len = 128;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5884  	} else if (rtm->rtm_dst_len)
22d0bd82cc7cec Xin Long              2018-09-11  5885  		if (nla_put_in6_addr(skb, RTA_DST, &rt6_dst->addr))
c78679e8f31b86 David S. Miller       2012-04-01  5886  			goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5887  #ifdef CONFIG_IPV6_SUBTREES
^1da177e4c3f41 Linus Torvalds        2005-04-16  5888  	if (src) {
930345ea630405 Jiri Benc             2015-03-29  5889  		if (nla_put_in6_addr(skb, RTA_SRC, src))
c78679e8f31b86 David S. Miller       2012-04-01  5890  			goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5891  		rtm->rtm_src_len = 128;
c78679e8f31b86 David S. Miller       2012-04-01  5892  	} else if (rtm->rtm_src_len &&
22d0bd82cc7cec Xin Long              2018-09-11  5893  		   nla_put_in6_addr(skb, RTA_SRC, &rt6_src->addr))
c78679e8f31b86 David S. Miller       2012-04-01  5894  		goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5895  #endif
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5896  	if (iif) {
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5897  #ifdef CONFIG_IPV6_MROUTE
dddb95f652f31e Wenbo Sun             2026-11-20  5898  		if (dest && ipv6_addr_is_multicast(&rt6_dst->addr) &&
dddb95f652f31e Wenbo Sun             2026-11-20  5899  		    !(ipv6_addr_type(dest) &
dddb95f652f31e Wenbo Sun             2026-11-20  5900  		      (IPV6_ADDR_LOOPBACK | IPV6_ADDR_LINKLOCAL)) &&
dddb95f652f31e Wenbo Sun             2026-11-20  5901  		    atomic_read(&net->ipv6.devconf_all->mc_forwarding)) {
fd61c6ba313de6 David Ahern           2017-01-17  5902  			int err = ip6mr_get_route(net, skb, rtm, portid);
2cf750704bb6d7 Nikolay Aleksandrov   2016-09-25  5903  
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5904  			if (err == 0)
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5905  				return 0;
fd61c6ba313de6 David Ahern           2017-01-17  5906  			if (err < 0)
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5907  				goto nla_put_failure;
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5908  		} else
7bc570c8b4f75d YOSHIFUJI Hideaki     2008-04-03  5909  #endif
c78679e8f31b86 David S. Miller       2012-04-01  5910  			if (nla_put_u32(skb, RTA_IIF, iif))
c78679e8f31b86 David S. Miller       2012-04-01  5911  				goto nla_put_failure;
d4ead6b34b67fd David Ahern           2018-04-17  5912  	} else if (dest) {
^1da177e4c3f41 Linus Torvalds        2005-04-16  5913  		struct in6_addr saddr_buf;
252442f2ae317d Nicolas Dichtel       2024-07-10  5914  		if (ip6_route_get_saddr(net, rt, dest, 0, 0, &saddr_buf) == 0 &&
930345ea630405 Jiri Benc             2015-03-29  5915  		    nla_put_in6_addr(skb, RTA_PREFSRC, &saddr_buf))
c78679e8f31b86 David S. Miller       2012-04-01  5916  			goto nla_put_failure;
c3968a857a6b6c Daniel Walter         2011-04-13  5917  	}
c3968a857a6b6c Daniel Walter         2011-04-13  5918  
93c2fb253d177a David Ahern           2018-04-18  5919  	if (rt->fib6_prefsrc.plen) {
c3968a857a6b6c Daniel Walter         2011-04-13  5920  		struct in6_addr saddr_buf;
93c2fb253d177a David Ahern           2018-04-18  5921  		saddr_buf = rt->fib6_prefsrc.addr;
930345ea630405 Jiri Benc             2015-03-29  5922  		if (nla_put_in6_addr(skb, RTA_PREFSRC, &saddr_buf))
c78679e8f31b86 David S. Miller       2012-04-01  5923  			goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  5924  	}
2d7202bfdd2868 Thomas Graf           2006-08-22  5925  
d4ead6b34b67fd David Ahern           2018-04-17 @5926  	pmetrics = dst ? dst_metrics_ptr(dst) : rt->fib6_metrics->metrics;
d4ead6b34b67fd David Ahern           2018-04-17  5927  	if (rtnetlink_put_metrics(skb, pmetrics) < 0)
2d7202bfdd2868 Thomas Graf           2006-08-22  5928  		goto nla_put_failure;
2d7202bfdd2868 Thomas Graf           2006-08-22  5929  
93c2fb253d177a David Ahern           2018-04-18  5930  	if (nla_put_u32(skb, RTA_PRIORITY, rt->fib6_metric))
94f826b8076e2c Eric Dumazet          2012-03-27  5931  		goto nla_put_failure;
2d7202bfdd2868 Thomas Graf           2006-08-22  5932  
beb1afac518dec David Ahern           2017-02-02  5933  	/* For multipath routes, walk the siblings list and add
beb1afac518dec David Ahern           2017-02-02  5934  	 * each as a nexthop within RTA_MULTIPATH.
beb1afac518dec David Ahern           2017-02-02  5935  	 */
22d0bd82cc7cec Xin Long              2018-09-11  5936  	if (rt6) {
1caf27297215a5 Eric Dumazet          2025-06-30  5937  		struct net_device *dev;
1caf27297215a5 Eric Dumazet          2025-06-30  5938  
22d0bd82cc7cec Xin Long              2018-09-11  5939  		if (rt6_flags & RTF_GATEWAY &&
22d0bd82cc7cec Xin Long              2018-09-11  5940  		    nla_put_in6_addr(skb, RTA_GATEWAY, &rt6->rt6i_gateway))
22d0bd82cc7cec Xin Long              2018-09-11  5941  			goto nla_put_failure;
22d0bd82cc7cec Xin Long              2018-09-11  5942  
1caf27297215a5 Eric Dumazet          2025-06-30  5943  		dev = dst_dev(dst);
1caf27297215a5 Eric Dumazet          2025-06-30  5944  		if (dev && nla_put_u32(skb, RTA_OIF, dev->ifindex))
22d0bd82cc7cec Xin Long              2018-09-11  5945  			goto nla_put_failure;
6b13d8f71fb37c Oliver Herms          2020-11-19  5946  
3b3ccf9ed05e06 Yue Haibing           2025-06-24  5947  		if (lwtunnel_fill_encap(skb, dst->lwtstate, RTA_ENCAP, RTA_ENCAP_TYPE) < 0)
6b13d8f71fb37c Oliver Herms          2020-11-19  5948  			goto nla_put_failure;
31d7d67ba1274f Eric Dumazet          2025-07-25  5949  	} else if (READ_ONCE(rt->fib6_nsiblings)) {
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5950  		struct fib6_info *sibling;
beb1afac518dec David Ahern           2017-02-02  5951  		struct nlattr *mp;
beb1afac518dec David Ahern           2017-02-02  5952  
ae0be8de9a53cd Michal Kubecek        2019-04-26  5953  		mp = nla_nest_start_noflag(skb, RTA_MULTIPATH);
beb1afac518dec David Ahern           2017-02-02  5954  		if (!mp)
c78679e8f31b86 David S. Miller       2012-04-01  5955  			goto nla_put_failure;
beb1afac518dec David Ahern           2017-02-02  5956  
1cf844c747d542 David Ahern           2019-05-22  5957  		if (fib_add_nexthop(skb, &rt->fib6_nh->nh_common,
597aa16c782496 Xiao Liang            2021-09-23  5958  				    rt->fib6_nh->fib_nh_weight, AF_INET6,
597aa16c782496 Xiao Liang            2021-09-23  5959  				    0) < 0)
c78679e8f31b86 David S. Miller       2012-04-01  5960  			goto nla_put_failure;
8253947e2cdfb1 Li Wei                2012-07-29  5961  
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5962  		rcu_read_lock();
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5963  
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5964  		list_for_each_entry_rcu(sibling, &rt->fib6_siblings,
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5965  					fib6_siblings) {
1cf844c747d542 David Ahern           2019-05-22  5966  			if (fib_add_nexthop(skb, &sibling->fib6_nh->nh_common,
7bdf4de1267780 Donald Sharp          2019-09-04  5967  					    sibling->fib6_nh->fib_nh_weight,
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5968  					    AF_INET6, 0) < 0) {
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5969  				rcu_read_unlock();
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5970  
beb1afac518dec David Ahern           2017-02-02  5971  				goto nla_put_failure;
beb1afac518dec David Ahern           2017-02-02  5972  			}
9f72412bcf6014 Jiayuan Chen          2026-05-27  5973  			if (!READ_ONCE(rt->fib6_nsiblings))
9f72412bcf6014 Jiayuan Chen          2026-05-27  5974  				break;
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5975  		}
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5976  
d9ccb18f83ea2b Omid Ehtemam-Haghighi 2024-11-05  5977  		rcu_read_unlock();
beb1afac518dec David Ahern           2017-02-02  5978  
beb1afac518dec David Ahern           2017-02-02  5979  		nla_nest_end(skb, mp);
f88d8ea67fbdba David Ahern           2019-06-03  5980  	} else if (rt->nh) {
f88d8ea67fbdba David Ahern           2019-06-03  5981  		if (nla_put_u32(skb, RTA_NH_ID, rt->nh->id))
f88d8ea67fbdba David Ahern           2019-06-03  5982  			goto nla_put_failure;
ecc5663cce8c7d David Ahern           2019-04-23  5983  
f88d8ea67fbdba David Ahern           2019-06-03  5984  		if (nexthop_is_blackhole(rt->nh))
f88d8ea67fbdba David Ahern           2019-06-03  5985  			rtm->rtm_type = RTN_BLACKHOLE;
f88d8ea67fbdba David Ahern           2019-06-03  5986  
bdf00bf24bef9b Kuniyuki Iwashima     2022-07-11  5987  		if (READ_ONCE(net->ipv4.sysctl_nexthop_compat_mode) &&
4f80116d3df3b2 Roopa Prabhu          2020-04-27  5988  		    rt6_fill_node_nexthop(skb, rt->nh, &nh_flags) < 0)
f88d8ea67fbdba David Ahern           2019-06-03  5989  			goto nla_put_failure;
f88d8ea67fbdba David Ahern           2019-06-03  5990  
f88d8ea67fbdba David Ahern           2019-06-03  5991  		rtm->rtm_flags |= nh_flags;
f88d8ea67fbdba David Ahern           2019-06-03  5992  	} else {
7bdf4de1267780 Donald Sharp          2019-09-04  5993  		if (fib_nexthop_info(skb, &rt->fib6_nh->nh_common, AF_INET6,
ecc5663cce8c7d David Ahern           2019-04-23  5994  				     &nh_flags, false) < 0)
beb1afac518dec David Ahern           2017-02-02  5995  			goto nla_put_failure;
ecc5663cce8c7d David Ahern           2019-04-23  5996  
ecc5663cce8c7d David Ahern           2019-04-23  5997  		rtm->rtm_flags |= nh_flags;
beb1afac518dec David Ahern           2017-02-02  5998  	}
beb1afac518dec David Ahern           2017-02-02  5999  
22d0bd82cc7cec Xin Long              2018-09-11  6000  	if (rt6_flags & RTF_EXPIRES) {
36229b2caca222 Eric Dumazet          2025-06-30  6001  		expires = dst ? READ_ONCE(dst->expires) : rt->expires;
14895687d36805 David Ahern           2018-04-17  6002  		expires -= jiffies;
14895687d36805 David Ahern           2018-04-17  6003  	}
69cdf8f92a8dd1 YOSHIFUJI Hideaki     2008-05-19  6004  
bb3c4ab93e4478 Ido Schimmel          2020-01-14  6005  	if (!dst) {
d95d6320ba7a51 Eric Dumazet          2022-02-16  6006  		if (READ_ONCE(rt->offload))
bb3c4ab93e4478 Ido Schimmel          2020-01-14  6007  			rtm->rtm_flags |= RTM_F_OFFLOAD;
d95d6320ba7a51 Eric Dumazet          2022-02-16  6008  		if (READ_ONCE(rt->trap))
bb3c4ab93e4478 Ido Schimmel          2020-01-14  6009  			rtm->rtm_flags |= RTM_F_TRAP;
d95d6320ba7a51 Eric Dumazet          2022-02-16  6010  		if (READ_ONCE(rt->offload_failed))
0c5fcf9e249ee1 Amit Cohen            2021-02-07  6011  			rtm->rtm_flags |= RTM_F_OFFLOAD_FAILED;
bb3c4ab93e4478 Ido Schimmel          2020-01-14  6012  	}
bb3c4ab93e4478 Ido Schimmel          2020-01-14  6013  
d4ead6b34b67fd David Ahern           2018-04-17  6014  	if (rtnl_put_cacheinfo(skb, dst, 0, expires, dst ? dst->error : 0) < 0)
e3703b3de1f049 Thomas Graf           2006-11-27  6015  		goto nla_put_failure;
^1da177e4c3f41 Linus Torvalds        2005-04-16  6016  
1e6a83af59141b Yuyang Huang          2026-08-08  6017  	if (del_reason != RT_DEL_REASON_UNSPEC &&
1e6a83af59141b Yuyang Huang          2026-08-08  6018  	    nla_put_u32(skb, RTA_DEL_REASON, del_reason))
1e6a83af59141b Yuyang Huang          2026-08-08  6019  		goto nla_put_failure;
1e6a83af59141b Yuyang Huang          2026-08-08  6020  
22d0bd82cc7cec Xin Long              2018-09-11  6021  	if (nla_put_u8(skb, RTA_PREF, IPV6_EXTRACT_PREF(rt6_flags)))
c78ba6d64c7863 Lubomir Rintel        2015-03-11  6022  		goto nla_put_failure;
c78ba6d64c7863 Lubomir Rintel        2015-03-11  6023  
19e42e45150672 Roopa Prabhu          2015-07-21  6024  
053c095a82cf77 Johannes Berg         2015-01-16  6025  	nlmsg_end(skb, nlh);
053c095a82cf77 Johannes Berg         2015-01-16  6026  	return 0;
2d7202bfdd2868 Thomas Graf           2006-08-22  6027  
2d7202bfdd2868 Thomas Graf           2006-08-22  6028  nla_put_failure:
26932566a42d46 Patrick McHardy       2007-01-31  6029  	nlmsg_cancel(skb, nlh);
26932566a42d46 Patrick McHardy       2007-01-31  6030  	return -EMSGSIZE;
^1da177e4c3f41 Linus Torvalds        2005-04-16  6031  }
^1da177e4c3f41 Linus Torvalds        2005-04-16  6032  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
