Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935271;
	b=eF79Xfs3SSwgWdJHlNqqGvA9UaGIlJ+YCph/E7qvBQRaaRCBeMa9CPcaUdSs4zb3Mg/i
	 ypATL2bICNuXO7bm1ZM+JDcN/U//Ywt+/EgTFIAjrWiVT+cCpI3FdSrA8rdetDbxEp6Fy
	 1l+sK4u18kLtwCzmXjh8W2ADwgWfxciyjslKlC+vtuXdJ2Ox9iDIg1mj7d22rqX2dWRJ0
	 U/pL3UhPjedeYd7jqwmE05WeypIIKye/8OW1azsK8aTHLQovnUldHHd48Ui13e47shMkM
	 iQT3qumh8EL9eGrgbNkld7UEn0MDHoUG8TejolfktAiyns7BC+4U4QZ/NPA5+bXNIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935271;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SoA9RBYzpxXNigiBg5lC6cZOIJRhhGxGrqk9Wy/i0CQ=;
	b=N4SEzMN/pBvyPmDhdfjrzMQ1V96WZ7Qw54G8CoZC8safjtsHw0LDFGCe610HSBkJ9n+U
	 6/v7VZd5WIhGvr08S5xkfSpo5xnzr8mHOTH/WrUWWcGCeAvswNwc7qTzu7q/tJmFo+pDj
	 gplpa62xzA00+RwtGYwxsZ7Ao1iNe0MgEKkShXlyWaUPVrxM3dP9ez4PV5bulwAynm0I+
	 e4+o6jdTVVkQRiSoVMCh4ADkqpSqlgqXrsfr3t7w+5tZ2zZ2yHEGgynnW05CuH63M4SPI
	 xjv2UQ7ZqtbxpBdTX8rkllVjpEx2DBTBSe051CP9bCacSIU5wSLr9CFCt4patlxByKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gBl/xhUz";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6788B606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 10:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6788B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gBl/xhUz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797935272; x=1829471272;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=SoA9RBYzpxXNigiBg5lC6cZOIJRhhGxGrqk9Wy/i0CQ=;
  b=gBl/xhUz3zB1mGd+Dcmme3j5s849KY6f60nOjSqOKcO8DVgit9cLceon
   CzSueLd7KjjhFzEXZhq7aXf/nTHK5+HPYCMG3+lIVRmZ/WTxvkM6tW40J
   ZxtTw3quh6MWDhGRfe7XMecW6h2SYeOxOcTpVAbVVV8wPmgf4RznblfIT
   5srA14ZuITXRwqwADWD+RQM+/D8H5etaHuaEhApti+nP7KQmdBrKICLF+
   SRDhQRbsuU79L03XiLiR1piUjTn4vLavSNtVfWKLAM6NKz3m0n9Jvii1U
   ncLJDIfHnGl2RVUIO4Dgz38mR9MuSLAIiX4bv7VXtCmtzZ7wUU7w258Pk
   Q==;
X-CSE-ConnectionGUID: J881/ZiUTC2YnC8wwEmp1g==
X-CSE-MsgGUID: j4fKNEEUS5GsG28xjU4OVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6951565"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6951565"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:27:51 -0800
X-CSE-ConnectionGUID: DJZ41vszQzeUycHJF2HJCA==
X-CSE-MsgGUID: aY1QdKtkQmOYLIwKwatcjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19100396"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 02:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfx5v-000000000mP-2rul;
	Tue, 22 Dec 2026 10:27:47 +0000
Date: Tue, 22 Dec 2026 11:27:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: security/apparmor/apparmorfs.c:552:20-28: WARNING
 opportunity for vmemdup_user
Message-ID: <20261222112354.ZORZxCZr-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: John Johansen <john.johansen@canonical.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 1bc94d09e1a94fe3f94cce025e0799dea24f2888 apparmor: fix error handli=
ng for copy_from_user in policy_update
date:   4 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261222 (https://download.01.org/0day-ci/ar=
chive/20261222/20261222112354.ZORZxCZr-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7=
f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 1bc94d09e1a9 ("apparmor: fix error handling for copy_from_user in =
policy_update")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261222112354.ZORZxCZr-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> security/apparmor/apparmorfs.c:552:20-28: WARNING opportunity for vmemdu=
p_user

vim +552 security/apparmor/apparmorfs.c

efede141dc86279 John Johansen 2026-08-02  524 =20
c431011ab65fd4e Tetsuo Handa  2026-07-12  525 =20
efede141dc86279 John Johansen 2026-08-02  526  #ifdef CONFIG_SECURITY_APPAR=
MOR_COMPRESSED_POLICY
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  527  /**
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  528   * aa_get_data_from_com=
pressed - common routine for getting compressed policy
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  529   * from user and get bo=
th compressed and uncompressed version.
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  530   * @userbuf: user buffe=
r to copy data from  (NOT NULL)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  531   * @buffer_size: size o=
f user buffer
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  532   * @pos: position write=
 is at in the file (NOT NULL)
9e4c1ef73b4301c John Johansen 2026-07-29  533   * @compressed_data: Ptr on =
compressed data. *compressed_data is allocated there
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  534   *
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  535   * Returns: kernel buff=
er containing copy of user buffer data or an
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  536   *          ERR_PTR on =
failure.
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  537   */
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  538  static struct aa_loadda=
ta *aa_get_data_from_compressed(const char __user *userbuf,
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  539  						  size_t buffer_s=
ize,
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  540  						  loff_t *pos,
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  541  						  char **compress=
ed_data)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  542  {
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  543  	struct aa_loaddata *da=
ta;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  544  	zstd_frame_header head=
er;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  545  	int error;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  546 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  547  	if (!userbuf || !pos)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  548  		return ERR_PTR(-EINVA=
L);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  549  	if (*pos)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  550  		return ERR_PTR(-ESPIP=
E);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  551 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01 @552  	*compressed_data =3D k=
vmalloc(buffer_size, GFP_KERNEL);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  553  	if (!*compressed_data)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  554  		return ERR_PTR(-ENOME=
M);
1bc94d09e1a94fe John Johansen 2026-07-01  555  	if (copy_from_user(*compres=
sed_data, userbuf, buffer_size)) {
1bc94d09e1a94fe John Johansen 2026-07-01  556  		error =3D -EFAULT;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  557  		goto fail;
1bc94d09e1a94fe John Johansen 2026-07-01  558  	}
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  559  	error =3D zstd_get_fra=
me_header(&header, *compressed_data, buffer_size);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  560  	if (error || header.fr=
ameContentSize =3D=3D ZSTD_CONTENTSIZE_UNKNOWN ||
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  561  	    header.frameConten=
tSize =3D=3D ZSTD_CONTENTSIZE_ERROR) {
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  562  		error =3D -EINVAL;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  563  		goto fail;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  564  	}
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  565 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  566  	data =3D aa_loaddata_a=
lloc(header.frameContentSize);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  567  	if (IS_ERR(data)) {
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  568  		error =3D PTR_ERR(dat=
a);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  569  		goto fail;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  570  	}
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  571 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  572  	// We then decompress =
the data
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  573  	error =3D decompress_z=
std(*compressed_data, buffer_size, data->data,
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  574  				header.frameContent=
Size);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  575  	if (error)
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  576  		goto fail_decompress;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  577 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  578  	data->size =3D header.=
frameContentSize;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  579  	return data;
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  580 =20
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  581  fail_decompress:
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  582  	aa_put_i_loaddata(data=
);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  583  fail:
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  584  	kvfree(*compressed_dat=
a);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  585  	return ERR_PTR(error);
17b5758bf35c7a1 Maxime B=C3=A9lair 2024-02-01  586 =20

:::::: The code at line 552 was first introduced by commit
:::::: 17b5758bf35c7a113363cd7a350b7e6a251b80f4 apparmor: Initial support f=
or compressed policies

:::::: TO: Maxime B=C3=A9lair <maxime.belair@canonical.com>
:::::: CC: John Johansen <john.johansen@canonical.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
