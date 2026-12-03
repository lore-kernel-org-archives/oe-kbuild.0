Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304608;
	b=Vge1S6tURZqpCZA3U5YKzvPt4kFU674j6tZKY/erH9B+GP2XG+uWfvl3T/IkwFcDXjPu
	 krzFFXDOKrYJJXKxU/8eZP8nYqUNy4dtj5zG4VsCuyJ72gp9LgPLuLntENY/vzlBYvp4w
	 WjaWRR4Ab5oXBgfc3APYhFqz5R15ZbIR375TYfzyyLzQZYqq0USyvLqFnAiy+fMnVN0mF
	 RnxWBL9lVcqhOXGcosjgYlR/GZEITjAxjkKRA6jOsOTYh9wuhNA6akYxSjC6sb63Kfn+/
	 8h1fJohOsM4a1iNzTMJh7HesEaKJ29O3WE1ge3s4HD9shPqyXCRXcAaAVFzUX7pFlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DjbM1OEqx/myerkLMLIxcLRMMzJyC3AQTVoOnuE43ng=;
	b=nPCYZYpLiycAhMFXkl/cxcj8MRxJfOTNJDdHnHOpio877ljJBsmlws3NqFbxU8ivoLZN
	 lrulm+40D+2yfSTnwVGF7BVevWuDYi+5081MBEGnol/ykv0vm93THob0nrkwdtCR7Msj4
	 /JpczB7qDXpjz2XFA3JlUwx+vI5ZVQl0BvEehiyJeTAuwOw3qRtbRR19O+TkVHzv3xn0S
	 764s5Xd+6KvaMT2ZTSfTXdTZ/6Hud2NCYhSQ5S+OVlya5XgK4LSDrirJBKjM2nXeIo2/E
	 b2KzyLETNTdiBfWeVBTnotT9cOBX4fsTioc/M7oAGXwVUTq8X0WeizNQuTKxQD82eqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GeoPacQk;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43113606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43113606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GeoPacQk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796304609; x=1827840609;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=7vY9Cd9GOajKxU07Yflu38JAFse1hBLQT3+2ECvFaKk=;
  b=GeoPacQkLXxID875ZUFVEPLMAadhUPixnXrGrRTfKeX16k+2X5fakrAm
   loLzHWP68jf3HZKzcDfmhAQ70Ae18EpMkA95Qf7dG3+rNxlgRYRnziINC
   M/GQGzCm/23hS8mul9OX3H39LHEw1Fb9FrzG507fBLHiDuf5q7GrxUDj3
   E58BOJ37/qn3c3R+CKLfdce7egn3qwBRYGNZmNSkZhcTUDDQ/USatUvc9
   HIVDfz80ZZa6qPApog70NkaLDNdURb20bNOLRYC+r0+8cv1TC7gOMsa0x
   rsT5lHDza59BOKEnjFak4qXSrPwmMr3USNnBh8NrGks3O/gPlKfaLxCtS
   Q==;
X-CSE-ConnectionGUID: cJg+stD2TC6J8kffKnrSAQ==
X-CSE-MsgGUID: +AUtBC4/TDCqBceUoOXsEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="10114"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="10114"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:30:08 -0800
X-CSE-ConnectionGUID: QZIMSGxQQOyURmrj6K5seA==
X-CSE-MsgGUID: blsWhEu1Q02tv5OMXAEPDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13675038"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 05:30:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6sr-000000003lO-1ZX7;
	Thu, 03 Dec 2026 13:30:01 +0000
Date: Thu, 03 Dec 2026 14:29:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/block/drbd/drbd_nl_gen.c:659:15: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203142826.i8edSRC4-lkp@intel.com>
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

::::::=20
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Christoph B=C3=B6hmwalder" <christoph.boehmwalder@linbit.com>
CC: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 8098eeb693c4cc4e774c62fbd4875197cb5578ce drbd: replace genl_magic w=
ith explicit netlink serialization
date:   7 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 7 months ago
config: powerpc-randconfig-r2309-20261203 (https://download.01.org/0day-ci/=
archive/20261203/20261203142826.i8edSRC4-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203142826.i8edSRC4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 8098eeb693c4 ("drbd: replace genl_magic with explicit netlink seri=
alization")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203142826.i8edSRC4-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/block/drbd/drbd_nl_gen.c:659:15: sparse: sparse: Initializer ent=
ry defined twice
   drivers/block/drbd/drbd_nl_gen.c:659:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:717:15: sparse: sparse: Initializer ent=
ry defined twice
   drivers/block/drbd/drbd_nl_gen.c:717:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:874:15: sparse: sparse: Initializer ent=
ry defined twice
   drivers/block/drbd/drbd_nl_gen.c:874:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:924:15: sparse: sparse: Initializer ent=
ry defined twice
   drivers/block/drbd/drbd_nl_gen.c:924:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1090:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1090:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1136:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1136:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1198:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1198:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1248:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1248:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1294:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1294:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1340:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1340:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1386:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1386:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1444:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1444:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1490:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1490:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1540:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1540:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1602:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1602:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1648:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1648:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1746:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1746:15: sparse:   also defined here
   drivers/block/drbd/drbd_nl_gen.c:1792:15: sparse: sparse: Initializer en=
try defined twice
   drivers/block/drbd/drbd_nl_gen.c:1792:15: sparse:   also defined here

vim +659 drivers/block/drbd/drbd_nl_gen.c

8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  644 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  645  static int __dr=
bd_cfg_context_from_attrs(struct drbd_cfg_context *s,
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  646  		struct nlattr=
 ***ret_nested_attribute_table,
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  647  		struct genl_i=
nfo *info)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  648  {
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  649  	const int maxt=
ype =3D DRBD_A_DRBD_CFG_CONTEXT_CTX_PEER_ADDR;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  650  	struct nlattr =
*tla =3D info->attrs[DRBD_NLA_CFG_CONTEXT];
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  651  	struct nlattr =
**ntb;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  652  	struct nlattr =
*nla;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  653  	int err =3D 0;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  654 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  655  	if (ret_nested=
_attribute_table)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  656  		*ret_nested_a=
ttribute_table =3D NULL;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  657  	if (!tla)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  658  		return -ENOMS=
G;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06 @659  	ntb =3D kcallo=
c(DRBD_A_DRBD_CFG_CONTEXT_CTX_PEER_ADDR + 1, sizeof(*ntb), GFP_KERNEL);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  660  	if (!ntb)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  661  		return -ENOME=
M;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  662  	err =3D nla_pa=
rse_nested_deprecated(ntb, maxtype, tla, drbd_drbd_cfg_context_nl_policy, N=
ULL);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  663  	if (err)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  664  		goto out;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  665 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  666  	nla =3D ntb[DR=
BD_A_DRBD_CFG_CONTEXT_CTX_VOLUME];
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  667  	if (nla && s)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  668  		s->ctx_volume=
 =3D nla_get_u32(nla);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  669 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  670  	nla =3D ntb[DR=
BD_A_DRBD_CFG_CONTEXT_CTX_RESOURCE_NAME];
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  671  	if (nla && s)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  672  		s->ctx_resour=
ce_name_len =3D nla_strscpy(s->ctx_resource_name, nla, 128);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  673 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  674  	nla =3D ntb[DR=
BD_A_DRBD_CFG_CONTEXT_CTX_MY_ADDR];
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  675  	if (nla && s)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  676  		s->ctx_my_add=
r_len =3D nla_memcpy(s->ctx_my_addr, nla, 128);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  677 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  678  	nla =3D ntb[DR=
BD_A_DRBD_CFG_CONTEXT_CTX_PEER_ADDR];
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  679  	if (nla && s)
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  680  		s->ctx_peer_a=
ddr_len =3D nla_memcpy(s->ctx_peer_addr, nla, 128);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  681 =20
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  682  out:
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  683  	if (ret_nested=
_attribute_table && (!err || err =3D=3D -ENOMSG))
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  684  		*ret_nested_a=
ttribute_table =3D ntb;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  685  	else
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  686  		kfree(ntb);
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  687  	return err;
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  688  }
8098eeb693c4cc4e Christoph B=C3=B6hmwalder 2026-05-06  689 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
