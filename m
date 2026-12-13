Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158959;
	b=tVCHIOrat37Co7Txmgekdl/pLI8GtJsOozSa4+Bz8j3CMtuzxnORdHICx3NxkqldHq72
	 Mpm2nTOBTAtY5N/S4lzhGc9C+yg4pOCEieY6gdwd0kN7CGx17kA4+3pJXaB7LYRdktiT/
	 cnrA/BUFnahrhECm4VINhl/NhvNNxfvIFV2YC8YkB6/34EZfVkIN5xjwabA8OxSugkdN4
	 rNkI+4OUAAR0vYxmXNYQEiMjJ9ngUkpziV90x9FW6EUCGjo0cw/cPyjsH3h0IW6uoy4o7
	 PVZ77cSYMCLp/foPzajdkn9SbotxBtvYenI8COj8pksbQbAQ9iB8H4UKJ35oy59NsQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hM55Yertf+Gks9sXSUlfU1Rc82xRdav6DqmzGA+uHr8=;
	b=JsOXuJ6x2SDdyqSnDE1WUoOzg2n91zwti8xezSgkw4CpzgbxVaEcih4rZ42soMfNpFal
	 ZYNzwvD0TDbVnaxPgr3i38HtNdxMg+H7HWPjCXMa1udmutcah6deYtgpplw4QfBXxZL3V
	 T20garxvFPu2dauByeC6RtgR+MvaNvSTOmOS4Q76fgmNeJzCAkZh+iZQs8nKLLQ4vynu2
	 UGbxct4EPz1O53esXVq0CwdNHCzY+67VL+lmYVu6T98V1rxtlvNF2ic6y08xFAwdgc90b
	 CB8QoV7cQ8Y7aHd7SE/BG5guYvbZDSiz3xnpkARU8cUAKoFxCCjB9ZBYJE5VOjM2CMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UIgDfhAt;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1658D606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 10:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1658D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UIgDfhAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797158958; x=1828694958;
  h=date:from:to:cc:subject:message-id;
  bh=hM55Yertf+Gks9sXSUlfU1Rc82xRdav6DqmzGA+uHr8=;
  b=UIgDfhAtXcfMEfIs/MG45YJLAuzkMztXsv3yjPW3gQEW+vLTPD8Qwp1b
   KVKTcgkXl25rEoen+mqBTxisIWE5+5ZlPaWUG6jutuxx+s3CE995pusCn
   7gGxVrODlNRMlEJZU6ad1BSRvuk6ZUCe45Cgt9PzgzzamQr5uFclQqsA8
   cAoN65LbSCVXxKszFClVAm8PIn6v/rL0eVxaTVx0PPu4bX1nfgK2cssOp
   6I9yHbelTVPuT8jcWjMGmjKiEQ3c8pnw6qdFHeSLp1t6U2Kzd5awoS+Jh
   jU9hW6n3ANX7wGio/5MXmmoFMIJ/1p3jztU4bWOH7Jhy6Kh6o4gZ8RZbH
   g==;
X-CSE-ConnectionGUID: T+K6oqOITXSfDdxVkDbm+Q==
X-CSE-MsgGUID: uQaHwOBNQjaNH5QMO0ha0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6098681"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6098681"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 02:49:17 -0800
X-CSE-ConnectionGUID: 5Asl4uk0RZeC1ozMRJiexQ==
X-CSE-MsgGUID: IknQfQj7RTOy+OyTzPz1rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16161459"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 13 Dec 2026 02:49:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xch8k-000000002V1-0mp9;
	Sun, 13 Dec 2026 10:49:14 +0000
Date: Sun, 13 Dec 2026 11:48:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [net-next:main 32/60] net/x25/x25_out.c:82 x25_output()
 warn: variable dereferenced before check 'x25->neighbour' (see line 54)
Message-ID: <20261213114134.rvyfZnyN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: netdev@vger.kernel.org
TO: Martin Schiller <ms@dev.tdt.de>
CC: Willem de Bruijn <willemb@google.com>
CC: Shuai Liu <847807867@qq.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/davem/net-next.git main
head:   5d3c93171e62a9892679b0c19d591533521a24bc
commit: 0d1ae3bc28811b42e696fc169a3eb1520766eb82 [32/60] net/x25: re-check x25->neighbour after re-acquiring the socket lock
:::::: branch date: 6 hours ago
:::::: commit date: 9 hours ago
config: parisc-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213114134.rvyfZnyN-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261213114134.rvyfZnyN-lkp@intel.com/

smatch warnings:
net/x25/x25_out.c:82 x25_output() warn: variable dereferenced before check 'x25->neighbour' (see line 54)

vim +82 net/x25/x25_out.c

^1da177e4c3f415 Linus Torvalds           2005-04-16   40  
^1da177e4c3f415 Linus Torvalds           2005-04-16   41  /*
^1da177e4c3f415 Linus Torvalds           2005-04-16   42   *	This is where all X.25 information frames pass.
^1da177e4c3f415 Linus Torvalds           2005-04-16   43   *
^1da177e4c3f415 Linus Torvalds           2005-04-16   44   *      Returns the amount of user data bytes sent on success
^1da177e4c3f415 Linus Torvalds           2005-04-16   45   *      or a negative error code on failure.
^1da177e4c3f415 Linus Torvalds           2005-04-16   46   */
^1da177e4c3f415 Linus Torvalds           2005-04-16   47  int x25_output(struct sock *sk, struct sk_buff *skb)
^1da177e4c3f415 Linus Torvalds           2005-04-16   48  {
^1da177e4c3f415 Linus Torvalds           2005-04-16   49  	struct sk_buff *skbn;
^1da177e4c3f415 Linus Torvalds           2005-04-16   50  	unsigned char header[X25_EXT_MIN_LEN];
^1da177e4c3f415 Linus Torvalds           2005-04-16   51  	int err, frontlen, len;
^1da177e4c3f415 Linus Torvalds           2005-04-16   52  	int sent=0, noblock = X25_SKB_CB(skb)->flags & MSG_DONTWAIT;
^1da177e4c3f415 Linus Torvalds           2005-04-16   53  	struct x25_sock *x25 = x25_sk(sk);
^1da177e4c3f415 Linus Torvalds           2005-04-16  @54  	int header_len = x25->neighbour->extended ? X25_EXT_MIN_LEN :
^1da177e4c3f415 Linus Torvalds           2005-04-16   55  						    X25_STD_MIN_LEN;
^1da177e4c3f415 Linus Torvalds           2005-04-16   56  	int max_len = x25_pacsize_to_bytes(x25->facilities.pacsize_out);
^1da177e4c3f415 Linus Torvalds           2005-04-16   57  
^1da177e4c3f415 Linus Torvalds           2005-04-16   58  	if (skb->len - header_len > max_len) {
^1da177e4c3f415 Linus Torvalds           2005-04-16   59  		/* Save a copy of the Header */
d626f62b11e00c1 Arnaldo Carvalho de Melo 2007-03-27   60  		skb_copy_from_linear_data(skb, header, header_len);
^1da177e4c3f415 Linus Torvalds           2005-04-16   61  		skb_pull(skb, header_len);
^1da177e4c3f415 Linus Torvalds           2005-04-16   62  
^1da177e4c3f415 Linus Torvalds           2005-04-16   63  		frontlen = skb_headroom(skb);
^1da177e4c3f415 Linus Torvalds           2005-04-16   64  
^1da177e4c3f415 Linus Torvalds           2005-04-16   65  		while (skb->len > 0) {
77b2283604bdd70 Arnd Bergmann            2011-01-22   66  			release_sock(sk);
77b2283604bdd70 Arnd Bergmann            2011-01-22   67  			skbn = sock_alloc_send_skb(sk, frontlen + max_len,
77b2283604bdd70 Arnd Bergmann            2011-01-22   68  						   noblock, &err);
77b2283604bdd70 Arnd Bergmann            2011-01-22   69  			lock_sock(sk);
77b2283604bdd70 Arnd Bergmann            2011-01-22   70  			if (!skbn) {
^1da177e4c3f415 Linus Torvalds           2005-04-16   71  				if (err == -EWOULDBLOCK && noblock){
^1da177e4c3f415 Linus Torvalds           2005-04-16   72  					kfree_skb(skb);
^1da177e4c3f415 Linus Torvalds           2005-04-16   73  					return sent;
^1da177e4c3f415 Linus Torvalds           2005-04-16   74  				}
8e5443d2b8664b6 Denis Kirjanov           2023-12-19   75  				net_dbg_ratelimited("x25_output: fragment alloc"
^1da177e4c3f415 Linus Torvalds           2005-04-16   76  					       " failed, err=%d, %d bytes "
^1da177e4c3f415 Linus Torvalds           2005-04-16   77  					       "sent\n", err, sent);
^1da177e4c3f415 Linus Torvalds           2005-04-16   78  				return err;
^1da177e4c3f415 Linus Torvalds           2005-04-16   79  			}
^1da177e4c3f415 Linus Torvalds           2005-04-16   80  
0d1ae3bc28811b4 Martin Schiller          2026-12-07   81  			/* The call may have been cleared while unlocked */
0d1ae3bc28811b4 Martin Schiller          2026-12-07  @82  			if (!x25->neighbour) {
0d1ae3bc28811b4 Martin Schiller          2026-12-07   83  				kfree_skb(skbn);
0d1ae3bc28811b4 Martin Schiller          2026-12-07   84  				return -ENOTCONN;
0d1ae3bc28811b4 Martin Schiller          2026-12-07   85  			}
0d1ae3bc28811b4 Martin Schiller          2026-12-07   86  
^1da177e4c3f415 Linus Torvalds           2005-04-16   87  			skb_reserve(skbn, frontlen);
^1da177e4c3f415 Linus Torvalds           2005-04-16   88  
^1da177e4c3f415 Linus Torvalds           2005-04-16   89  			len = max_len > skb->len ? skb->len : max_len;
^1da177e4c3f415 Linus Torvalds           2005-04-16   90  
^1da177e4c3f415 Linus Torvalds           2005-04-16   91  			/* Copy the user data */
d626f62b11e00c1 Arnaldo Carvalho de Melo 2007-03-27   92  			skb_copy_from_linear_data(skb, skb_put(skbn, len), len);
^1da177e4c3f415 Linus Torvalds           2005-04-16   93  			skb_pull(skb, len);
^1da177e4c3f415 Linus Torvalds           2005-04-16   94  
^1da177e4c3f415 Linus Torvalds           2005-04-16   95  			/* Duplicate the Header */
^1da177e4c3f415 Linus Torvalds           2005-04-16   96  			skb_push(skbn, header_len);
27d7ff46a3498d3 Arnaldo Carvalho de Melo 2007-03-31   97  			skb_copy_to_linear_data(skbn, header, header_len);
^1da177e4c3f415 Linus Torvalds           2005-04-16   98  
^1da177e4c3f415 Linus Torvalds           2005-04-16   99  			if (skb->len > 0) {
^1da177e4c3f415 Linus Torvalds           2005-04-16  100  				if (x25->neighbour->extended)
^1da177e4c3f415 Linus Torvalds           2005-04-16  101  					skbn->data[3] |= X25_EXT_M_BIT;
^1da177e4c3f415 Linus Torvalds           2005-04-16  102  				else
^1da177e4c3f415 Linus Torvalds           2005-04-16  103  					skbn->data[2] |= X25_STD_M_BIT;
^1da177e4c3f415 Linus Torvalds           2005-04-16  104  			}
^1da177e4c3f415 Linus Torvalds           2005-04-16  105  
^1da177e4c3f415 Linus Torvalds           2005-04-16  106  			skb_queue_tail(&sk->sk_write_queue, skbn);
^1da177e4c3f415 Linus Torvalds           2005-04-16  107  			sent += len;
^1da177e4c3f415 Linus Torvalds           2005-04-16  108  		}
^1da177e4c3f415 Linus Torvalds           2005-04-16  109  
^1da177e4c3f415 Linus Torvalds           2005-04-16  110  		kfree_skb(skb);
^1da177e4c3f415 Linus Torvalds           2005-04-16  111  	} else {
^1da177e4c3f415 Linus Torvalds           2005-04-16  112  		skb_queue_tail(&sk->sk_write_queue, skb);
^1da177e4c3f415 Linus Torvalds           2005-04-16  113  		sent = skb->len - header_len;
^1da177e4c3f415 Linus Torvalds           2005-04-16  114  	}
^1da177e4c3f415 Linus Torvalds           2005-04-16  115  	return sent;
^1da177e4c3f415 Linus Torvalds           2005-04-16  116  }
^1da177e4c3f415 Linus Torvalds           2005-04-16  117  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
