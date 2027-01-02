Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884131;
	b=eeAuohZyO2H1SxuchnBxF7qaOas97TgMvyMiiEhID7hid/trXdU1/yzDnmY0sK/tz9CU
	 d5I5uQpLBDkiLjYSNDrZXpPZ98u6UMtd00EkrM86fLMAjtWqY7Mw7Rn9brVqxtUtUdErN
	 r7IbnjpvDcLe+yWXgI5v/oKEaxP/FQvJFVZCyrwVI0v8AG+ho3r9GN8Xf5799tXVihpz+
	 3OQEERJzaBeTScESJ9621uxum/rcsLAalgtSk5qNOPoU57TX8sHizh/L6weaK81FT6og7
	 Wx6vE1tSsjSlvCysbwF5U6In4Uad1TOM6mXOv0Kcq9c3BfOT3+ulitD/XmHEJjOyQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MPl0QtWe5ZODln6Sf/VOIo82YJ+2+GfjgGEyr1Or6Hg=;
	b=b8nIxzKohHkjFvME87rnFpmF20wwb+YS5TihZ9NIz7NeBfKFJPWoYZSSbcYegMlpWT4Q
	 FMhstPNn//DTSfSue8CHcv5ladJDtctd5gMwVP/+SQLIrWUx3H7Y3aTAjkI92VOJjamBo
	 InEQdjTu9cboCL5zcCbXTOdwpPTeSHJxf0NHC9QhYj1PtE1ke7B+Y6CyY4N7ibhYa5EAk
	 fHdtKLicsO+ydQU1DGZMz8psC2fffxeuFF8I4mMuCCEul68xdZWpudrKn4lANCmVn0Vsr
	 G8B9+K+wNyRAOu7uwt0YXEMkVx8IKgVsIDsBSevL4YE+oTDnHNtUVuTwpVObLjHC+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrzOnTaL;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F46606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F46606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrzOnTaL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798884131; x=1830420131;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=1HqakDK5svvFgBJOLI9rEyXLMS+J/uCCcO9IJ5AioFs=;
  b=VrzOnTaLxffJhV09DZVc55WPdcY3G4cbrJjs9wfQsSXGhU0SpuP9+nNj
   ap+30sr+1lVsgWhW7JnmSe40kuNhT7SJJ6abD7ncDfVYiU7bVvhbASuet
   aDsvldHzIXHBqhjBENX9DMANUM8I7f7qvPZvEZUAKF7L5gmUmEFwYTzqy
   6H37H4UzHo8fUW95+alElmCakMenmtcYjtXOj2nDpEK83GaDpgpbervA3
   RMJgKQAFxy6ycKiV3QC6hSOMea1yjqJ2IT0EyRBNWMyrkSO0IQ4Xm/cj1
   ds4x5fSL/eEBXUHssBEL2BcvFp0dvO/zR33xXWycA/HU8+rdB4fclgSmF
   w==;
X-CSE-ConnectionGUID: mbvQPLHCSa6dK/XOiyUaDw==
X-CSE-MsgGUID: 7Ng/t3myR2SDWqOQ+KQoTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1356928"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="1356928"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:02:09 -0800
X-CSE-ConnectionGUID: kKu9FFB5RkWsh/wvKWuWOQ==
X-CSE-MsgGUID: 71aN5BQQTiuotdOSs5oDVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22841348"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 02 Jan 2027 02:02:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjvw5-000000001ED-3vLJ;
	Sat, 02 Jan 2027 10:02:05 +0000
Date: Sat, 02 Jan 2027 11:01:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [stefandoesinger-zx297520:dlink 40/154]
 drivers/dma/zx_dma.c:480:22-23: WARNING opportunity for min()
Message-ID: <20270102105514.jehX6mZV-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Stefan D=C3=B6singer" <stefandoesinger@gmail.com>

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   e670c28bf33fb8a93621dd2537cffbcac687087d
commit: e6daba888c9fd6daa01d1fc3315d227b030cda56 [40/154] ARM: zte: Reintro=
duce zx29 DMA support.
:::::: branch date: 13 hours ago
:::::: commit date: 15 hours ago
config: csky-randconfig-r2107-20270102 (https://download.01.org/0day-ci/arc=
hive/20270102/20270102105514.jehX6mZV-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102105514.jehX6mZV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/dma/zx_dma.c:480:22-23: WARNING opportunity for min()
>> drivers/dma/zx_dma.c:491:22-23: WARNING opportunity for min()

vim +480 drivers/dma/zx_dma.c

e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  456 =20
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  457  static int zx_pre_conf=
ig(struct zx_dma_chan *c, enum dma_transfer_direction dir)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  458  {
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  459  	struct dma_slave_conf=
ig *cfg =3D &c->slave_cfg;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  460  	enum zx_dma_burst_wid=
th src_width;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  461  	enum zx_dma_burst_wid=
th dst_width;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  462  	u32 maxburst =3D 0;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  463 =20
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  464  	switch (dir) {
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  465  	case DMA_MEM_TO_MEM:
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  466  		c->ccfg =3D ZX_CH_EN=
ABLE | ZX_SOFT_REQ
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  467  			| ZX_SRC_BURST_LEN(=
ZX_MAX_BURST_LEN - 1)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  468  			| ZX_SRC_BURST_WIDT=
H(ZX_DMA_WIDTH_32BIT)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  469  			| ZX_DST_BURST_WIDT=
H(ZX_DMA_WIDTH_32BIT);
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  470  		break;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  471  	case DMA_MEM_TO_DEV:
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  472  		c->dev_addr =3D cfg-=
>dst_addr;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  473  		/* dst len is calcul=
ated from src width, len and dst width.
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  474  		 * We need make sure=
 dst len not exceed MAX LEN.
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  475  		 * Trailing single t=
ransaction that does not fill a full
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  476  		 * burst also requir=
e identical src/dst data width.
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  477  		 */
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  478  		dst_width =3D zx_dma=
_burst_width(cfg->dst_addr_width);
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  479  		maxburst =3D cfg->ds=
t_maxburst;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10 @480  		maxburst =3D maxburs=
t < ZX_MAX_BURST_LEN ?
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  481  				maxburst : ZX_MAX_=
BURST_LEN;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  482  		c->ccfg =3D ZX_DST_F=
IFO_MODE | ZX_CH_ENABLE
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  483  			| ZX_SRC_BURST_LEN(=
maxburst - 1)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  484  			| ZX_SRC_BURST_WIDT=
H(dst_width)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  485  			| ZX_DST_BURST_WIDT=
H(dst_width);
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  486  		break;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  487  	case DMA_DEV_TO_MEM:
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  488  		c->dev_addr =3D cfg-=
>src_addr;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  489  		src_width =3D zx_dma=
_burst_width(cfg->src_addr_width);
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  490  		maxburst =3D cfg->sr=
c_maxburst;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  491  		maxburst =3D maxburs=
t < ZX_MAX_BURST_LEN ?
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  492  				maxburst : ZX_MAX_=
BURST_LEN;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  493  		c->ccfg =3D ZX_SRC_F=
IFO_MODE | ZX_CH_ENABLE
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  494  			| ZX_SRC_BURST_LEN(=
maxburst - 1)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  495  			| ZX_SRC_BURST_WIDT=
H(src_width)
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  496  			| ZX_DST_BURST_WIDT=
H(src_width);
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  497  		break;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  498  	default:
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  499  		return -EINVAL;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  500  	}
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  501  	return 0;
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  502  }
e6daba888c9fd6 Stefan D=C3=B6singer 2026-01-10  503 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
