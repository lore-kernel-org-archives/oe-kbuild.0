Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532756;
	b=u/rNRw3oYvDvSC8hnet7d1Yw/rdXN1gd0AYLhUFPQojwWIto1P0xe8UjXeVSZQZQcdxL
	 YU748Bveii8wUjFTOsnlbOleNVP0a1oIA3tPalchLjOFB5SzP2QmDAQGKSIhMStzmQFjk
	 C61XhcJveJLlIInt3Fp7PqfLJTaCCHDo9dat3VySW6rYIuyGIkKJq+Ncw6Vy0zGzdFt2r
	 +5XYZFmXKEJsFxFBJWUiPlE3DOq7SXCNn/4qMD7BV/e9+Uc7OQuPV7NmcO31Q/9DJ0ZVq
	 KBk0Qsmn+5p08zTRzM6rg8zaNiGnTpn3WpxDnX4d3SkGNTtk/SJF9twarZ28Up3PX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=2AVU69OYU3utpON/PUpAT7t32iJcHpHMy9dw9kq3N+o=;
	b=Wp4XtcXaLzGomc5SQhpC49qyJI0xmmzkxVmLwIzFBTNbs9QnCFcU9jVayLZBEUst+oc1
	 HvK+hBlwght3CIa2v2SuOBGf54k1HPdhKg1yu7OvvA15d++g2t8VBYfuElLA22CFPohKn
	 jsbVgFFc3ToXJLpw3WTn/3s5hhWh6yzV4mlnF3UJbL2oehlJt/JwE2Ka2TTiWll7u/9Y8
	 faLFxHvAfeO4zUPXPLlk84SeXIyyYS9aNXe6T8WOMAKMcyXjCV3G/Srl4JOgTh+CYt9gO
	 3HECh0JBQcd/nIFmNDdBDvI+fvUiSVS61vwkKzlpmqt9c+yJJMYBJ/SHpEl8w2yIT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a76pdKlE;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16815606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 08:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16815606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a76pdKlE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798532756; x=1830068756;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2AVU69OYU3utpON/PUpAT7t32iJcHpHMy9dw9kq3N+o=;
  b=a76pdKlE8baZlzfmy1y/aTMbInp5gJBaVLvx6Q8GSduiG53NVRAjUifr
   6Ak64p3xn3Md5wU9pv6lu8Msyk48dcya60dzHfqTbErAYF3rWD6WddYst
   +oO0T7596emEsN+MjjqEHo/437LQRIpiVPl901sGMJqT3VeFuoVl458vn
   Z9ZNlnuvjrgPWCoTArR1qUPd89YYk+0KDv76rR1nXJetwYslJodGL3Jp+
   JqhRIhzqw6yTJLVAeApFc6x6PWHDgXOv/8C+FAicMJ70/99WhL9J3S1Vf
   0KzXZJNzAt9NEyiAtwD9qUxCf8lANEsvkVO3G7AF7OQLwjfb0jzKjBfCU
   A==;
X-CSE-ConnectionGUID: Cc0QbQSJT820jbOd/tHlmQ==
X-CSE-MsgGUID: YGHVO7A9QSG/1YVfnyOeDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7461831"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7461831"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:25:55 -0800
X-CSE-ConnectionGUID: MED3aETnQCGVcpqGNUoxdA==
X-CSE-MsgGUID: P2ezWU6wQr2G5K4aWZ8X3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20096016"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 00:25:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiSWk-00000000495-27lq;
	Tue, 29 Dec 2026 08:25:50 +0000
Date: Tue, 29 Dec 2026 09:24:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <20261229091615.GmOxWl6c-lkp@intel.com>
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
[also build test WARNING on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Butsuk-Danila/container_of-expand-ptr-once-and-preserve-const-in-container_of_const/20261229-072023
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261229002024.733512-2-danilabutsuk%40yandex.ru
patch subject: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: sparc-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229091615.GmOxWl6c-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229091615.GmOxWl6c-lkp@intel.com/

New smatch warnings:
net/ipv4/icmp.c:533 icmp_route_lookup() warn: variable dereferenced before IS_ERR check 'dst' (see line 532)
net/ipv4/icmp.c:611 icmp_route_lookup() warn: variable dereferenced before IS_ERR check 'dst2' (see line 610)

Old smatch warnings:
net/ipv4/icmp.c:627 icmp_route_lookup() warn: passing zero to 'ERR_PTR'

vim +/dst +533 net/ipv4/icmp.c

e1e84eb58eb494b Mathieu Desnoyers   2020-10-12  496  
913c83a610bb7dd Guillaume Nault     2024-10-01  497  static struct rtable *icmp_route_lookup(struct net *net, struct flowi4 *fl4,
77968b78242ee25 David S. Miller     2011-05-08  498  					struct sk_buff *skb_in,
913c83a610bb7dd Guillaume Nault     2024-10-01  499  					const struct iphdr *iph, __be32 saddr,
913c83a610bb7dd Guillaume Nault     2024-10-01  500  					dscp_t dscp, u32 mark, int type,
913c83a610bb7dd Guillaume Nault     2024-10-01  501  					int code, struct icmp_bxm *param)
f6d460cf0ed16d3 David S. Miller     2011-03-01  502  {
e1e84eb58eb494b Mathieu Desnoyers   2020-10-12  503  	struct net_device *route_lookup_dev;
05d6d492097c55f Eric Dumazet        2024-04-29  504  	struct dst_entry *dst, *dst2;
f6d460cf0ed16d3 David S. Miller     2011-03-01  505  	struct rtable *rt, *rt2;
415b3334a21aa67 David S. Miller     2011-07-22  506  	struct flowi4 fl4_dec;
f6d460cf0ed16d3 David S. Miller     2011-03-01  507  	int err;
f6d460cf0ed16d3 David S. Miller     2011-03-01  508  
77968b78242ee25 David S. Miller     2011-05-08  509  	memset(fl4, 0, sizeof(*fl4));
c86af46b9c7af20 Gustavo A. R. Silva 2026-01-05  510  	fl4->daddr = (param->replyopts.opt.srr ?
c86af46b9c7af20 Gustavo A. R. Silva 2026-01-05  511  		      param->replyopts.opt.faddr : iph->saddr);
77968b78242ee25 David S. Miller     2011-05-08  512  	fl4->saddr = saddr;
e110861f86094cd Lorenzo Colitti     2014-05-13  513  	fl4->flowi4_mark = mark;
e2d118a1cb5e60d Lorenzo Colitti     2016-11-04  514  	fl4->flowi4_uid = sock_net_uid(net, NULL);
1bec9d0c0046fe4 Guillaume Nault     2025-08-25  515  	fl4->flowi4_dscp = dscp;
77968b78242ee25 David S. Miller     2011-05-08  516  	fl4->flowi4_proto = IPPROTO_ICMP;
77968b78242ee25 David S. Miller     2011-05-08  517  	fl4->fl4_icmp_type = type;
77968b78242ee25 David S. Miller     2011-05-08  518  	fl4->fl4_icmp_code = code;
e1e84eb58eb494b Mathieu Desnoyers   2020-10-12  519  	route_lookup_dev = icmp_get_route_lookup_dev(skb_in);
e1e84eb58eb494b Mathieu Desnoyers   2020-10-12  520  	fl4->flowi4_oif = l3mdev_master_ifindex(route_lookup_dev);
613d09b30f8b589 David Ahern         2015-08-13  521  
3df98d79215ace1 Paul Moore          2020-09-27  522  	security_skb_classify_flow(skb_in, flowi4_to_flowi_common(fl4));
3abd1ade6765e8e David Ahern         2017-05-25  523  	rt = ip_route_output_key_hash(net, fl4, skb_in);
b23dd4fe42b455a David S. Miller     2011-03-02  524  	if (IS_ERR(rt))
b23dd4fe42b455a David S. Miller     2011-03-02  525  		return rt;
f6d460cf0ed16d3 David S. Miller     2011-03-01  526  
f6d460cf0ed16d3 David S. Miller     2011-03-01  527  	/* No need to clone since we're just using its address. */
f6d460cf0ed16d3 David S. Miller     2011-03-01  528  	rt2 = rt;
f6d460cf0ed16d3 David S. Miller     2011-03-01  529  
05d6d492097c55f Eric Dumazet        2024-04-29  530  	dst = xfrm_lookup(net, &rt->dst,
77968b78242ee25 David S. Miller     2011-05-08  531  			  flowi4_to_flowi(fl4), NULL, 0);
05d6d492097c55f Eric Dumazet        2024-04-29 @532  	rt = dst_rtable(dst);
05d6d492097c55f Eric Dumazet        2024-04-29 @533  	if (!IS_ERR(dst)) {
f6d460cf0ed16d3 David S. Miller     2011-03-01  534  		if (rt != rt2)
f6d460cf0ed16d3 David S. Miller     2011-03-01  535  			return rt;
c44daa7e3c73229 Dong Chenchen       2024-11-27  536  		if (inet_addr_type_dev_table(net, route_lookup_dev,
c44daa7e3c73229 Dong Chenchen       2024-11-27  537  					     fl4->daddr) == RTN_LOCAL)
c44daa7e3c73229 Dong Chenchen       2024-11-27  538  			return rt;
05d6d492097c55f Eric Dumazet        2024-04-29  539  	} else if (PTR_ERR(dst) == -EPERM) {
f6d460cf0ed16d3 David S. Miller     2011-03-01  540  		rt = NULL;
05d6d492097c55f Eric Dumazet        2024-04-29  541  	} else {
452edd598f60522 David S. Miller     2011-03-02  542  		return rt;
05d6d492097c55f Eric Dumazet        2024-04-29  543  	}
2b1dc6285c3f6e6 Florian Westphal    2023-10-04  544  	err = xfrm_decode_session_reverse(net, skb_in, flowi4_to_flowi(&fl4_dec), AF_INET);
f6d460cf0ed16d3 David S. Miller     2011-03-01  545  	if (err)
f6d460cf0ed16d3 David S. Miller     2011-03-01  546  		goto relookup_failed;
f6d460cf0ed16d3 David S. Miller     2011-03-01  547  
e1e84eb58eb494b Mathieu Desnoyers   2020-10-12  548  	if (inet_addr_type_dev_table(net, route_lookup_dev,
30bbaa19500559d David Ahern         2015-08-13  549  				     fl4_dec.saddr) == RTN_LOCAL) {
415b3334a21aa67 David S. Miller     2011-07-22  550  		rt2 = __ip_route_output_key(net, &fl4_dec);
b23dd4fe42b455a David S. Miller     2011-03-02  551  		if (IS_ERR(rt2))
b23dd4fe42b455a David S. Miller     2011-03-02  552  			err = PTR_ERR(rt2);
f6d460cf0ed16d3 David S. Miller     2011-03-01  553  	} else {
853e164c2b321f0 Eric Dumazet        2026-07-22  554  		struct flowi4 fl4_2 = fl4_dec;
f6d460cf0ed16d3 David S. Miller     2011-03-01  555  		unsigned long orefdst;
f6d460cf0ed16d3 David S. Miller     2011-03-01  556  
853e164c2b321f0 Eric Dumazet        2026-07-22  557  		swap(fl4_2.daddr, fl4_2.saddr);
853e164c2b321f0 Eric Dumazet        2026-07-22  558  		switch (fl4_2.flowi4_proto) {
853e164c2b321f0 Eric Dumazet        2026-07-22  559  		case IPPROTO_TCP:
853e164c2b321f0 Eric Dumazet        2026-07-22  560  		case IPPROTO_UDP:
853e164c2b321f0 Eric Dumazet        2026-07-22  561  		case IPPROTO_SCTP:
853e164c2b321f0 Eric Dumazet        2026-07-22  562  		case IPPROTO_DCCP:
853e164c2b321f0 Eric Dumazet        2026-07-22  563  			swap(fl4_2.fl4_sport, fl4_2.fl4_dport);
853e164c2b321f0 Eric Dumazet        2026-07-22  564  			break;
853e164c2b321f0 Eric Dumazet        2026-07-22  565  		}
853e164c2b321f0 Eric Dumazet        2026-07-22  566  
853e164c2b321f0 Eric Dumazet        2026-07-22  567  		fl4_2.flowi4_oif = l3mdev_master_ifindex(route_lookup_dev);
853e164c2b321f0 Eric Dumazet        2026-07-22  568  		fl4_2.flowi4_flags |= FLOWI_FLAG_ANYSRC;
853e164c2b321f0 Eric Dumazet        2026-07-22  569  
853e164c2b321f0 Eric Dumazet        2026-07-22  570  		rt2 = __ip_route_output_key(net, &fl4_2);
b23dd4fe42b455a David S. Miller     2011-03-02  571  		if (IS_ERR(rt2)) {
b23dd4fe42b455a David S. Miller     2011-03-02  572  			err = PTR_ERR(rt2);
f6d460cf0ed16d3 David S. Miller     2011-03-01  573  			goto relookup_failed;
b23dd4fe42b455a David S. Miller     2011-03-02  574  		}
f6d460cf0ed16d3 David S. Miller     2011-03-01  575  		/* Ugh! */
e97e6a1830ddb58 Stanislav Fomichev  2025-08-18  576  		orefdst = skb_dstref_steal(skb_in);
415b3334a21aa67 David S. Miller     2011-07-22  577  		err = ip_route_input(skb_in, fl4_dec.daddr, fl4_dec.saddr,
50038bf38e6577a Menglong Dong       2024-11-07  578  				     dscp, rt2->dst.dev) ? -EINVAL : 0;
f6d460cf0ed16d3 David S. Miller     2011-03-01  579  
f6d460cf0ed16d3 David S. Miller     2011-03-01  580  		dst_release(&rt2->dst);
f6d460cf0ed16d3 David S. Miller     2011-03-01  581  		rt2 = skb_rtable(skb_in);
e97e6a1830ddb58 Stanislav Fomichev  2025-08-18  582  		/* steal dst entry from skb_in, don't drop refcnt */
e97e6a1830ddb58 Stanislav Fomichev  2025-08-18  583  		skb_dstref_steal(skb_in);
e97e6a1830ddb58 Stanislav Fomichev  2025-08-18  584  		skb_dstref_restore(skb_in, orefdst);
81b84de32bb27ae Jiayuan Chen        2026-02-06  585  
81b84de32bb27ae Jiayuan Chen        2026-02-06  586  		/*
2998147b59c9df0 Dong Chenchen       2026-09-10  587  		 * fl4_dec.daddr is not expected to be local here, but it can be
2998147b59c9df0 Dong Chenchen       2026-09-10  588  		 * added to an interface concurrently, in which case
2998147b59c9df0 Dong Chenchen       2026-09-10  589  		 * ip_route_input() returns a LOCAL route. It can also fail to
2998147b59c9df0 Dong Chenchen       2026-09-10  590  		 * build a forwarding route towards fl4_dec.daddr, for example,
2998147b59c9df0 Dong Chenchen       2026-09-10  591  		 * when forwarding is disabled, and return an UNREACHABLE route.
2998147b59c9df0 Dong Chenchen       2026-09-10  592  		 * Both cases will result in a route with dst.output=ip_rt_bug,
2998147b59c9df0 Dong Chenchen       2026-09-10  593  		 * which must not be used for output.
81b84de32bb27ae Jiayuan Chen        2026-02-06  594  		 */
2998147b59c9df0 Dong Chenchen       2026-09-10  595  		if (!err && rt2 && rt2->rt_type == RTN_LOCAL)
81b84de32bb27ae Jiayuan Chen        2026-02-06  596  			net_warn_ratelimited("detected local route for %pI4 during ICMP sending, src %pI4\n",
81b84de32bb27ae Jiayuan Chen        2026-02-06  597  					     &fl4_dec.daddr, &fl4_dec.saddr);
2998147b59c9df0 Dong Chenchen       2026-09-10  598  		if (!err && rt2 &&
2998147b59c9df0 Dong Chenchen       2026-09-10  599  		    (rt2->rt_type == RTN_LOCAL || rt2->rt_type == RTN_UNREACHABLE)) {
81b84de32bb27ae Jiayuan Chen        2026-02-06  600  			dst_release(&rt2->dst);
81b84de32bb27ae Jiayuan Chen        2026-02-06  601  			err = -EINVAL;
81b84de32bb27ae Jiayuan Chen        2026-02-06  602  		}
f6d460cf0ed16d3 David S. Miller     2011-03-01  603  	}
f6d460cf0ed16d3 David S. Miller     2011-03-01  604  
f6d460cf0ed16d3 David S. Miller     2011-03-01  605  	if (err)
f6d460cf0ed16d3 David S. Miller     2011-03-01  606  		goto relookup_failed;
f6d460cf0ed16d3 David S. Miller     2011-03-01  607  
05d6d492097c55f Eric Dumazet        2024-04-29  608  	dst2 = xfrm_lookup(net, &rt2->dst, flowi4_to_flowi(&fl4_dec), NULL,
9d6ec938019c6b1 David S. Miller     2011-03-12  609  			   XFRM_LOOKUP_ICMP);
05d6d492097c55f Eric Dumazet        2024-04-29 @610  	rt2 = dst_rtable(dst2);
05d6d492097c55f Eric Dumazet        2024-04-29 @611  	if (!IS_ERR(dst2)) {
f6d460cf0ed16d3 David S. Miller     2011-03-01  612  		dst_release(&rt->dst);
f6d460cf0ed16d3 David S. Miller     2011-03-01  613  		rt = rt2;
05d6d492097c55f Eric Dumazet        2024-04-29  614  	} else if (PTR_ERR(dst2) == -EPERM) {
452edd598f60522 David S. Miller     2011-03-02  615  		if (rt)
452edd598f60522 David S. Miller     2011-03-02  616  			dst_release(&rt->dst);
452edd598f60522 David S. Miller     2011-03-02  617  		return rt2;
452edd598f60522 David S. Miller     2011-03-02  618  	} else {
05d6d492097c55f Eric Dumazet        2024-04-29  619  		err = PTR_ERR(dst2);
452edd598f60522 David S. Miller     2011-03-02  620  		goto relookup_failed;
f6d460cf0ed16d3 David S. Miller     2011-03-01  621  	}
f6d460cf0ed16d3 David S. Miller     2011-03-01  622  	return rt;
f6d460cf0ed16d3 David S. Miller     2011-03-01  623  
f6d460cf0ed16d3 David S. Miller     2011-03-01  624  relookup_failed:
f6d460cf0ed16d3 David S. Miller     2011-03-01  625  	if (rt)
f6d460cf0ed16d3 David S. Miller     2011-03-01  626  		return rt;
f6d460cf0ed16d3 David S. Miller     2011-03-01  627  	return ERR_PTR(err);
f6d460cf0ed16d3 David S. Miller     2011-03-01  628  }
^1da177e4c3f415 Linus Torvalds      2005-04-16  629  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
