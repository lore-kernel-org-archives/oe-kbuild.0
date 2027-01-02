Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886051;
	b=aRgxNGjkAW94aU5zmMEkvxaWEDvGjkiMTdPU3lAcvmkN/XshlRkH8lVyQ70C479Ce448
	 yipK3Uke9ETLTzzyVQ5uLdp0lWXCXUKL9Q3aorbyqIOw8EYeM6vBRsVSo4ed9htwEXK0X
	 OW26o1Ebk9km+2y5U7oHDpKdJzFR+a4ZHiOCRtyIRdbfFYuPxAC73eu0tPDe3M8VSoSye
	 t8UUWiPHcsipNAQ3/+hvvH+i+miap2yRofR6g2SZUPsP8bAQE7EVfTg8+Lemkm89TeLxp
	 gAl1E8Zaaiern6ZCPeXYingthBKqiTHUPLMIOdPcAHXOXIygkWHVgIm5YRfZIvzNk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886051;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=q/vjc4xt0O3Zr8092dN7PT/u/Bs+wgg2m2kSJ2u2ab4=;
	b=biRrw8RQCVIDLGxbD12vjmtrtp+fMFKJ0mnx1KwxnexRG+z+Fcf8cNNrNYWrIWlEdqbv
	 igElKix7asXbL2KAWWIZ012Z5lbQxBlAv8nHPweRNTvFWgzxLC93oD8nGSKP8stxqy5jE
	 yx9cktitpkLYaWsES+s03+1jDRlXXqsfzRO6vbGKlCJ8erK3D2db8LAo9W4ajtEKxYzzW
	 amgsAQKl9BqUG5lUKglDgxHsplKhYmTDmbkyLUIcCeg2mZ1y6ZEdQc0lMI9SFrwjRPh+/
	 i2SKj3iEPoRUGoC5nxsGRVmnokfFP6gC2g4ECxqb4+ySZuHs8LvL4T9zS7PFguCUzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cJ79puK5;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEA0606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEA0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cJ79puK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798886052; x=1830422052;
  h=date:from:to:cc:subject:message-id;
  bh=q/vjc4xt0O3Zr8092dN7PT/u/Bs+wgg2m2kSJ2u2ab4=;
  b=cJ79puK5liJJRzqLOdOJnFRyyc290+r9nOf1yudFPv0KaUXxpipDPuJJ
   LAAiFUbXlzrZ7vdXZ//d2RS5+eqhzYiLi46nwFApjrj6P2J6+zH14NQ5u
   HaKTe8ISwJJ6QolHxL1uYl80p6zRJ98cOIvOKRkLKqrzhMw00cEdpslj7
   ZnTy4PMxrw74uHUxA7Fhq0lt7P96sjdznssI2brkejUvSnGHmI8hvCfkp
   HEuj2LTNWCG4bR6wtG/vEiaS5GAeXx0oi70GvMdHwhs/ho9/mXXyt8CKe
   GQk/7/fEdGnfum4wtcpEH+/IHUrzamAkSCMGPUjlJzQ7EZoclUy5Tk3lB
   A==;
X-CSE-ConnectionGUID: /m38QIXBReCE5AVQzHOALQ==
X-CSE-MsgGUID: AkpKlWu+ReWzVJA24t0UHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7617133"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7617133"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:34:10 -0800
X-CSE-ConnectionGUID: 1aZXVE7vTQ+MgqbKvCCRqw==
X-CSE-MsgGUID: Y0wDDODMSwmi3oQgNupQdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21250928"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 02:34:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwR4-000000001Eh-12bf;
	Sat, 02 Jan 2027 10:34:06 +0000
Date: Sat, 02 Jan 2027 11:33:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [bvanassche:thread-safety 233/612]
 drivers/clk/mmp/clk-mix.c:199:1-7: preceding lock on line 145
Message-ID: <20270102112254.gKOHF2yc-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: b2520377a83a726fb80869c5da5c6207389a6020 [233/612] clk: Guard conditional locking with local bool variables
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: loongarch-randconfig-r2102-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102112254.gKOHF2yc-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102112254.gKOHF2yc-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/clk/mmp/clk-mix.c:199:1-7: preceding lock on line 145

vim +199 drivers/clk/mmp/clk-mix.c

ee81f4ee2a3632 Chao Xie        2014-10-31  130  
ee81f4ee2a3632 Chao Xie        2014-10-31  131  static int _set_rate(struct mmp_clk_mix *mix, u32 mux_val, u32 div_val,
ee81f4ee2a3632 Chao Xie        2014-10-31  132  			unsigned int change_mux, unsigned int change_div)
ee81f4ee2a3632 Chao Xie        2014-10-31  133  {
ee81f4ee2a3632 Chao Xie        2014-10-31  134  	struct mmp_clk_mix_reg_info *ri = &mix->reg_info;
ee81f4ee2a3632 Chao Xie        2014-10-31  135  	u8 width, shift;
ee81f4ee2a3632 Chao Xie        2014-10-31  136  	u32 mux_div, fc_req;
ee81f4ee2a3632 Chao Xie        2014-10-31  137  	int ret, timeout = 50;
ee81f4ee2a3632 Chao Xie        2014-10-31  138  	unsigned long flags = 0;
b2520377a83a72 Bart Van Assche 2026-12-29  139  	bool lock = mix->lock;
ee81f4ee2a3632 Chao Xie        2014-10-31  140  
ee81f4ee2a3632 Chao Xie        2014-10-31  141  	if (!change_mux && !change_div)
ee81f4ee2a3632 Chao Xie        2014-10-31  142  		return -EINVAL;
ee81f4ee2a3632 Chao Xie        2014-10-31  143  
b2520377a83a72 Bart Van Assche 2026-12-29  144  	if (lock)
ee81f4ee2a3632 Chao Xie        2014-10-31 @145  		spin_lock_irqsave(mix->lock, flags);
ee81f4ee2a3632 Chao Xie        2014-10-31  146  
ee81f4ee2a3632 Chao Xie        2014-10-31  147  	if (mix->type == MMP_CLK_MIX_TYPE_V1
ee81f4ee2a3632 Chao Xie        2014-10-31  148  		|| mix->type == MMP_CLK_MIX_TYPE_V2)
ee81f4ee2a3632 Chao Xie        2014-10-31  149  		mux_div = readl(ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  150  	else
ee81f4ee2a3632 Chao Xie        2014-10-31  151  		mux_div = readl(ri->reg_clk_sel);
ee81f4ee2a3632 Chao Xie        2014-10-31  152  
ee81f4ee2a3632 Chao Xie        2014-10-31  153  	if (change_div) {
ee81f4ee2a3632 Chao Xie        2014-10-31  154  		width = ri->width_div;
ee81f4ee2a3632 Chao Xie        2014-10-31  155  		shift = ri->shift_div;
ee81f4ee2a3632 Chao Xie        2014-10-31  156  		mux_div &= ~MMP_CLK_BITS_MASK(width, shift);
ee81f4ee2a3632 Chao Xie        2014-10-31  157  		mux_div |= MMP_CLK_BITS_SET_VAL(div_val, width, shift);
ee81f4ee2a3632 Chao Xie        2014-10-31  158  	}
ee81f4ee2a3632 Chao Xie        2014-10-31  159  
ee81f4ee2a3632 Chao Xie        2014-10-31  160  	if (change_mux) {
ee81f4ee2a3632 Chao Xie        2014-10-31  161  		width = ri->width_mux;
ee81f4ee2a3632 Chao Xie        2014-10-31  162  		shift = ri->shift_mux;
ee81f4ee2a3632 Chao Xie        2014-10-31  163  		mux_div &= ~MMP_CLK_BITS_MASK(width, shift);
ee81f4ee2a3632 Chao Xie        2014-10-31  164  		mux_div |= MMP_CLK_BITS_SET_VAL(mux_val, width, shift);
ee81f4ee2a3632 Chao Xie        2014-10-31  165  	}
ee81f4ee2a3632 Chao Xie        2014-10-31  166  
ee81f4ee2a3632 Chao Xie        2014-10-31  167  	if (mix->type == MMP_CLK_MIX_TYPE_V1) {
ee81f4ee2a3632 Chao Xie        2014-10-31  168  		writel(mux_div, ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  169  	} else if (mix->type == MMP_CLK_MIX_TYPE_V2) {
ee81f4ee2a3632 Chao Xie        2014-10-31  170  		mux_div |= (1 << ri->bit_fc);
ee81f4ee2a3632 Chao Xie        2014-10-31  171  		writel(mux_div, ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  172  
ee81f4ee2a3632 Chao Xie        2014-10-31  173  		do {
ee81f4ee2a3632 Chao Xie        2014-10-31  174  			fc_req = readl(ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  175  			timeout--;
ee81f4ee2a3632 Chao Xie        2014-10-31  176  			if (!(fc_req & (1 << ri->bit_fc)))
ee81f4ee2a3632 Chao Xie        2014-10-31  177  				break;
ee81f4ee2a3632 Chao Xie        2014-10-31  178  		} while (timeout);
ee81f4ee2a3632 Chao Xie        2014-10-31  179  
ee81f4ee2a3632 Chao Xie        2014-10-31  180  		if (timeout == 0) {
ee81f4ee2a3632 Chao Xie        2014-10-31  181  			pr_err("%s:%s cannot do frequency change\n",
aef28cb6b3b22f Stephen Boyd    2015-07-30  182  				__func__, clk_hw_get_name(&mix->hw));
ee81f4ee2a3632 Chao Xie        2014-10-31  183  			ret = -EBUSY;
ee81f4ee2a3632 Chao Xie        2014-10-31  184  			goto error;
ee81f4ee2a3632 Chao Xie        2014-10-31  185  		}
ee81f4ee2a3632 Chao Xie        2014-10-31  186  	} else {
ee81f4ee2a3632 Chao Xie        2014-10-31  187  		fc_req = readl(ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  188  		fc_req |= 1 << ri->bit_fc;
ee81f4ee2a3632 Chao Xie        2014-10-31  189  		writel(fc_req, ri->reg_clk_ctrl);
ee81f4ee2a3632 Chao Xie        2014-10-31  190  		writel(mux_div, ri->reg_clk_sel);
ee81f4ee2a3632 Chao Xie        2014-10-31  191  		fc_req &= ~(1 << ri->bit_fc);
ee81f4ee2a3632 Chao Xie        2014-10-31  192  	}
ee81f4ee2a3632 Chao Xie        2014-10-31  193  
ee81f4ee2a3632 Chao Xie        2014-10-31  194  	ret = 0;
ee81f4ee2a3632 Chao Xie        2014-10-31  195  error:
b2520377a83a72 Bart Van Assche 2026-12-29  196  	if (lock)
ee81f4ee2a3632 Chao Xie        2014-10-31  197  		spin_unlock_irqrestore(mix->lock, flags);
ee81f4ee2a3632 Chao Xie        2014-10-31  198  
ee81f4ee2a3632 Chao Xie        2014-10-31 @199  	return ret;
ee81f4ee2a3632 Chao Xie        2014-10-31  200  }
ee81f4ee2a3632 Chao Xie        2014-10-31  201  

:::::: The code at line 199 was first introduced by commit
:::::: ee81f4ee2a3632a2d7928f680c4af8243a18762f clk: mmp: add clock type mix

:::::: TO: Chao Xie <chao.xie@marvell.com>
:::::: CC: Michael Turquette <mturquette@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
