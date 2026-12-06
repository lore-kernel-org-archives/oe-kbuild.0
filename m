Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556600;
	b=RtC92SCianS0Nin0BzmpOQXdqrfJii8S2jl4ZfZ/bbC8xC4TXkYv7rDrF3kaCWHP50sb
	 082l+41VtEEuNFefwjUTjsi20mV8+GCJLbHyyUN8MMtIODoz78c4yjHA+O7BwD8SavA07
	 sBi0TW2KGQfs+44vQClV/oQaT9CnYkjGBS22Clr32JUjluRx2GJV89AkSVwPy8xq9K/kA
	 w+3c70hIGfFD5txutfrQfXMv74hRenLhxSs6PEdc7dLkEhnQommmcStsGw8os/HfbQGRP
	 7tA/YI/cSfp2zh3TPrIX8uW8BsEguQ46V1fX9YOTJDnAKeoBG+YEnMwTB7Bt3PvAssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uUOx+UFF9Hq/YJ/b+bW+YZYv1x3Vo8iErNbYz3UV42k=;
	b=SdPPXtASwAlXqS1dr8WVsQdhejmw1kkGtfvwkHGL2PfaXMLvDH7E/HzlrV2FZi8IRF+d
	 nVBcQYYMFpKLpnWyu97+Pe2ljwSznzNhUbAVDbj9G+ynAZ199zIlfmZtxJPS2YDxABdWX
	 BDGBlh1Mzs7Vv4VS19ELpqjf/zAhNAKtznx2mtUzGGk8AkeF4YmeEho87WuGMBo80kIVL
	 gLpQbZW+NACUL3S15lchzriyadOreM461JAH9wnL7rgjxX0dO9BTCs+FDQbcGa9XIdZyk
	 NIW0bO5nPZkBsQH+kSvaXX5e/ApncW+G2UT+XxVvfTpWiCRg7c/g5aQrPY+3GyoYrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+A6+NQO;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB841606A337
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB841606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+A6+NQO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=uUOx+UFF9Hq/YJ/b+bW+YZYv1x3Vo8iErNbYz3UV42k=;
  b=U+A6+NQOV8oS8+QLjBCusrEBBaam6okoHFnD1lEDiy00OL0RLduIoY3L
   5UZdHH25pjXHpm1H+NW+aNC/b8RzyoSL12DDf5pQFNgqs1VaMC5z7TiOk
   toMNL/uroxmo1lppmQhSmNpEYhYDJczDuJfuHfQnAUcVEN9P0rXNK9nFG
   H54D/W9ar6CnFPqOIxRhjhWkEgCXRorI8aiwhDuGvKzMjqGHA1c9fbw68
   9R3Xicjj18igQAbG0/myjN2Zxl38yA8774wH3Z630005m/O+MiLL5Xjub
   m/P6xeuZTSqjAq9CiQnsZUt2Q4X2BRX5BijjVCc2wI+vosSpr1qZmk8It
   w==;
X-CSE-ConnectionGUID: nSpvpE+lTMesppt5VP04/w==
X-CSE-MsgGUID: MgqKFREgS1u6cjXl3mjpvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455591"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455591"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: uLp6DsRBTr+8UAXM4FqWOA==
X-CSE-MsgGUID: xvJDsI+VQfGcXXh15a99Iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693636"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yT-0PJi;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [char-misc:char-misc-next 18/36]
 lib/zlib_deflate/deftree.c:543:44-46: WARNING opportunity for max()
Message-ID: <20261205234814.9xiysTvN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git char-misc-next
head:   aa1f7f6a5da9729b48d6d915d6eb50399760696b
commit: 21a680177d88e92faac7b6063a0568c0cfaf4dbc [18/36] lib/zlib: update deflate to zlib 1.2.0 release
:::::: branch date: 27 hours ago
:::::: commit date: 27 hours ago
config: csky-randconfig-r2107-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205234814.9xiysTvN-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261205234814.9xiysTvN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/zlib_deflate/deftree.c:543:44-46: WARNING opportunity for max()

vim +543 lib/zlib_deflate/deftree.c

^1da177e4c3f41 Linus Torvalds     2005-04-16  475  
^1da177e4c3f41 Linus Torvalds     2005-04-16  476  /* ===========================================================================
^1da177e4c3f41 Linus Torvalds     2005-04-16  477   * Construct one Huffman tree and assigns the code bit strings and lengths.
^1da177e4c3f41 Linus Torvalds     2005-04-16  478   * Update the total bit length for the current block.
^1da177e4c3f41 Linus Torvalds     2005-04-16  479   * IN assertion: the field freq is set for all tree elements.
^1da177e4c3f41 Linus Torvalds     2005-04-16  480   * OUT assertions: the fields len and code are set to the optimal bit length
^1da177e4c3f41 Linus Torvalds     2005-04-16  481   *     and corresponding code. The length opt_len is updated; static_len is
^1da177e4c3f41 Linus Torvalds     2005-04-16  482   *     also updated if stree is not null. The field max_code is set.
^1da177e4c3f41 Linus Torvalds     2005-04-16  483   */
^1da177e4c3f41 Linus Torvalds     2005-04-16  484  static void build_tree(
^1da177e4c3f41 Linus Torvalds     2005-04-16  485  	deflate_state *s,
^1da177e4c3f41 Linus Torvalds     2005-04-16  486  	tree_desc *desc	 /* the tree descriptor */
^1da177e4c3f41 Linus Torvalds     2005-04-16  487  )
^1da177e4c3f41 Linus Torvalds     2005-04-16  488  {
^1da177e4c3f41 Linus Torvalds     2005-04-16  489      ct_data *tree         = desc->dyn_tree;
^1da177e4c3f41 Linus Torvalds     2005-04-16  490      const ct_data *stree  = desc->stat_desc->static_tree;
^1da177e4c3f41 Linus Torvalds     2005-04-16  491      int elems             = desc->stat_desc->elems;
^1da177e4c3f41 Linus Torvalds     2005-04-16  492      int n, m;          /* iterate over heap elements */
^1da177e4c3f41 Linus Torvalds     2005-04-16  493      int max_code = -1; /* largest code with non zero frequency */
^1da177e4c3f41 Linus Torvalds     2005-04-16  494      int node;          /* new node being created */
^1da177e4c3f41 Linus Torvalds     2005-04-16  495  
^1da177e4c3f41 Linus Torvalds     2005-04-16  496      /* Construct the initial heap, with least frequent element in
^1da177e4c3f41 Linus Torvalds     2005-04-16  497       * heap[SMALLEST]. The sons of heap[n] are heap[2*n] and heap[2*n+1].
^1da177e4c3f41 Linus Torvalds     2005-04-16  498       * heap[0] is not used.
^1da177e4c3f41 Linus Torvalds     2005-04-16  499       */
^1da177e4c3f41 Linus Torvalds     2005-04-16  500      s->heap_len = 0, s->heap_max = HEAP_SIZE;
^1da177e4c3f41 Linus Torvalds     2005-04-16  501  
^1da177e4c3f41 Linus Torvalds     2005-04-16  502      for (n = 0; n < elems; n++) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  503          if (tree[n].Freq != 0) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  504              s->heap[++(s->heap_len)] = max_code = n;
^1da177e4c3f41 Linus Torvalds     2005-04-16  505              s->depth[n] = 0;
^1da177e4c3f41 Linus Torvalds     2005-04-16  506          } else {
^1da177e4c3f41 Linus Torvalds     2005-04-16  507              tree[n].Len = 0;
^1da177e4c3f41 Linus Torvalds     2005-04-16  508          }
^1da177e4c3f41 Linus Torvalds     2005-04-16  509      }
^1da177e4c3f41 Linus Torvalds     2005-04-16  510  
^1da177e4c3f41 Linus Torvalds     2005-04-16  511      /* The pkzip format requires that at least one distance code exists,
^1da177e4c3f41 Linus Torvalds     2005-04-16  512       * and that at least one bit should be sent even if there is only one
^1da177e4c3f41 Linus Torvalds     2005-04-16  513       * possible code. So to avoid special checks later on we force at least
^1da177e4c3f41 Linus Torvalds     2005-04-16  514       * two codes of non zero frequency.
^1da177e4c3f41 Linus Torvalds     2005-04-16  515       */
^1da177e4c3f41 Linus Torvalds     2005-04-16  516      while (s->heap_len < 2) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  517          node = s->heap[++(s->heap_len)] = (max_code < 2 ? ++max_code : 0);
^1da177e4c3f41 Linus Torvalds     2005-04-16  518          tree[node].Freq = 1;
^1da177e4c3f41 Linus Torvalds     2005-04-16  519          s->depth[node] = 0;
^1da177e4c3f41 Linus Torvalds     2005-04-16  520          s->opt_len--; if (stree) s->static_len -= stree[node].Len;
^1da177e4c3f41 Linus Torvalds     2005-04-16  521          /* node is 0 or 1 so it does not have extra bits */
^1da177e4c3f41 Linus Torvalds     2005-04-16  522      }
^1da177e4c3f41 Linus Torvalds     2005-04-16  523      desc->max_code = max_code;
^1da177e4c3f41 Linus Torvalds     2005-04-16  524  
^1da177e4c3f41 Linus Torvalds     2005-04-16  525      /* The elements heap[heap_len/2+1 .. heap_len] are leaves of the tree,
^1da177e4c3f41 Linus Torvalds     2005-04-16  526       * establish sub-heaps of increasing lengths:
^1da177e4c3f41 Linus Torvalds     2005-04-16  527       */
^1da177e4c3f41 Linus Torvalds     2005-04-16  528      for (n = s->heap_len/2; n >= 1; n--) pqdownheap(s, tree, n);
^1da177e4c3f41 Linus Torvalds     2005-04-16  529  
^1da177e4c3f41 Linus Torvalds     2005-04-16  530      /* Construct the Huffman tree by repeatedly combining the least two
^1da177e4c3f41 Linus Torvalds     2005-04-16  531       * frequent nodes.
^1da177e4c3f41 Linus Torvalds     2005-04-16  532       */
^1da177e4c3f41 Linus Torvalds     2005-04-16  533      node = elems;              /* next internal node of the tree */
^1da177e4c3f41 Linus Torvalds     2005-04-16  534      do {
^1da177e4c3f41 Linus Torvalds     2005-04-16  535          pqremove(s, tree, n);  /* n = node of least frequency */
^1da177e4c3f41 Linus Torvalds     2005-04-16  536          m = s->heap[SMALLEST]; /* m = node of next least frequency */
^1da177e4c3f41 Linus Torvalds     2005-04-16  537  
^1da177e4c3f41 Linus Torvalds     2005-04-16  538          s->heap[--(s->heap_max)] = n; /* keep the nodes sorted by frequency */
^1da177e4c3f41 Linus Torvalds     2005-04-16  539          s->heap[--(s->heap_max)] = m;
^1da177e4c3f41 Linus Torvalds     2005-04-16  540  
^1da177e4c3f41 Linus Torvalds     2005-04-16  541          /* Create a new node father of n and m */
^1da177e4c3f41 Linus Torvalds     2005-04-16  542          tree[node].Freq = tree[n].Freq + tree[m].Freq;
21a680177d88e9 Greg Kroah-Hartman 2026-12-03 @543          s->depth[node] = (uch)((s->depth[n] >= s->depth[m] ?
21a680177d88e9 Greg Kroah-Hartman 2026-12-03  544                                  s->depth[n] : s->depth[m]) + 1);
^1da177e4c3f41 Linus Torvalds     2005-04-16  545          tree[n].Dad = tree[m].Dad = (ush)node;
^1da177e4c3f41 Linus Torvalds     2005-04-16  546  #ifdef DUMP_BL_TREE
^1da177e4c3f41 Linus Torvalds     2005-04-16  547          if (tree == s->bl_tree) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  548              fprintf(stderr,"\nnode %d(%d), sons %d(%d) %d(%d)",
^1da177e4c3f41 Linus Torvalds     2005-04-16  549                      node, tree[node].Freq, n, tree[n].Freq, m, tree[m].Freq);
^1da177e4c3f41 Linus Torvalds     2005-04-16  550          }
^1da177e4c3f41 Linus Torvalds     2005-04-16  551  #endif
^1da177e4c3f41 Linus Torvalds     2005-04-16  552          /* and insert the new node in the heap */
^1da177e4c3f41 Linus Torvalds     2005-04-16  553          s->heap[SMALLEST] = node++;
^1da177e4c3f41 Linus Torvalds     2005-04-16  554          pqdownheap(s, tree, SMALLEST);
^1da177e4c3f41 Linus Torvalds     2005-04-16  555  
^1da177e4c3f41 Linus Torvalds     2005-04-16  556      } while (s->heap_len >= 2);
^1da177e4c3f41 Linus Torvalds     2005-04-16  557  
^1da177e4c3f41 Linus Torvalds     2005-04-16  558      s->heap[--(s->heap_max)] = s->heap[SMALLEST];
^1da177e4c3f41 Linus Torvalds     2005-04-16  559  
^1da177e4c3f41 Linus Torvalds     2005-04-16  560      /* At this point, the fields freq and dad are set. We can now
^1da177e4c3f41 Linus Torvalds     2005-04-16  561       * generate the bit lengths.
^1da177e4c3f41 Linus Torvalds     2005-04-16  562       */
^1da177e4c3f41 Linus Torvalds     2005-04-16  563      gen_bitlen(s, (tree_desc *)desc);
^1da177e4c3f41 Linus Torvalds     2005-04-16  564  
^1da177e4c3f41 Linus Torvalds     2005-04-16  565      /* The field len is now set, we can generate the bit codes */
^1da177e4c3f41 Linus Torvalds     2005-04-16  566      gen_codes ((ct_data *)tree, max_code, s->bl_count);
^1da177e4c3f41 Linus Torvalds     2005-04-16  567  }
^1da177e4c3f41 Linus Torvalds     2005-04-16  568  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
