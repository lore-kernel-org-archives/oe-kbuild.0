Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155436;
	b=i8w9FEJVAjNck5UsJnsdb+NBoBlitdHuagLILjz8n6vc8ZHt9vt9eP0E5awBLu4z6c7q
	 XJGXfU/5GC/FxTRQ9bcJRMR1NDj0KzpgaQXaUveZuZ9bU5CEQjsAxZqdAzZRDIDqrVaF2
	 dqcw9MrW61kBjG6NEgdGSdt+PxcujVolmytryJh9vxgUh3g9G+bNo/vpHTx5sKmNwQbEb
	 s/ZyPnCkl4UNp5g2d3XFcHWhv70jL5l2xs6XHFYXIpUd5RxjzO6MYdZWGztPircFvtSPn
	 UNYHpS8WpY5QzIBLmISCS2yefZp28BxktPLuzy1CR537OMi0z8dZ0kAR58bUkREqtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FtEpTRqyhlDykA/QiChfp5fx/Zg/vuSYVB7h3brBdoc=;
	b=pv1gNe/ypKfjmnxILhNWIZy8hxn/ZGC3r3N/pr47WNdxYNoqrMRb1H4cINe9il1J+DLQ
	 QuwFvMLBn+g9WixquKd5cff+N52OpFDD0YM9p3ku1qRg6QmxorJ+Q1LZoekZB9JbkCJhZ
	 nTF3KSICAU1c8DQzIAvYFO5Aob5FPYiF/4MfTU+h22AYFo45vZA58LItuM1qAbZXB7X+y
	 /dFQer73+t8W59dC/SAz7Pg+VROV0JIHUOmy9jNw+ryIsaGrsmC9IAY5tLrZ8mWwhpCmy
	 pPAU9uOzo7ZmHOk1O43NY2lMUhJXC3lepL2kp2TS93Kfl3Zm7yZaXLtV1A4KBtT30MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oKwZSWbE;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3364606A320
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 20:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3364606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oKwZSWbE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796155436; x=1827691436;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=FtEpTRqyhlDykA/QiChfp5fx/Zg/vuSYVB7h3brBdoc=;
  b=oKwZSWbEaFkiTYYOfFH5jTQPKJih084bG5ASDAjqGNJPQOVil5zVyBN3
   NBggH/o5AfgGBFJlrSfm+fALFSJ3nz/3cHaBWa53t0CnOn7HI+DXkx7i4
   puz/fvzT367JzT6YN5xwiCyFo5ZlWJ05v+/Nj1drBjyudaRuBC2aBtPrX
   lZjkdxDWDgS0hXWbhCRh7KZ2/kQzBvdtiOkuH5RKtRQGpsiPW7xez6iEs
   VUIoctCfhl89TnsII/YWJr6bGm/jm3S+OegIWtQINbel05Ang/653aWD7
   voMGRtsPHL44N+yk551RdEZeb3Ecv0Q+2PjqZc2VcGyqJOadDxwxHz/0b
   Q==;
X-CSE-ConnectionGUID: KhPfKs4ESfmnFpbyIDd1Uw==
X-CSE-MsgGUID: BH2Vv1NQQWSlPjIYQAWPmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5069760"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5069760"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:03:56 -0800
X-CSE-ConnectionGUID: UQRQXUk8TkOKKf/KYEKNNQ==
X-CSE-MsgGUID: VpURhGaxTAuer4tZmmVSrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13825168"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 12:03:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYU4u-000000002Lm-048m;
	Tue, 01 Dec 2026 20:03:52 +0000
Date: Tue, 01 Dec 2026 21:02:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/platform/x86/amd/hsmp/hsmp.c:514:24: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261201205541.h7N81IFP-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/p=
latform/x86/amd/hsmp/hsmp.c:514:24: sparse: warning: Initializer entry defi=
ned twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Muralidhara M K <muralidhara.mk@amd.com>
CC: "Ilpo J=C3=A4rvinen" <ilpo.jarvinen@linux.intel.com>
CC: Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 5273183b6362cad9584bdfb5dddb2df30e4f5477 platform/x86/amd/hsmp: Add=
 IOCTL_GET_TELEMETRY_DATA for metric table reads
date:   4 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 4 months ago
config: i386-randconfig-2300-20261201 (https://download.01.org/0day-ci/arch=
ive/20261201/20261201205541.h7N81IFP-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261201/20261201205541.h7N81IFP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 5273183b6362 ("platform/x86/amd/hsmp: Add IOCTL_GET_TELEMETRY_DATA=
 for metric table reads")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201205541.h7N81IFP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/x86/amd/hsmp/hsmp.c:514:24: sparse: warning: Initialize=
r entry defined twice
   drivers/platform/x86/amd/hsmp/hsmp.c:514:24: sparse:   also defined here

vim +514 drivers/platform/x86/amd/hsmp/hsmp.c

91f410aa679a035 drivers/platform/x86/amd_hsmp.c      Suma Hegde      2022-0=
2-22  421 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  422  static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *s=
ock, char *buf,
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  423  					   size_t size);
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  424 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  425  /*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  426   * Fetch the firmware metric (telemetry) table for the requested=
 socket and
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  427   * copy it to the userspace buffer described by the request.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  428   *
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  429   * The metric table size is variable across HSMP protocol versio=
ns and on
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  430   * Family 1Ah Model 50h-5Fh exceeds PAGE_SIZE.  The request carr=
ies the buffer
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  431   * size, which may be anything up to the size firmware reported =
for this
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  432   * socket's table.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  433   */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  434  static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned l=
ong arg)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  435  {
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  436  	void *kbuf __free(kvfree) =3D NULL;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  437  	void __user *arguser =3D (void __user *)arg;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  438  	struct hsmp_telemetry_data req;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  439  	struct hsmp_socket *sock;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  440  	void __user *user_buf;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  441  	size_t tbl_size;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  442  	unsigned int sock_ind;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  443  	int ret;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  444 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  445  	/* Telemetry data is read-only; require read access on the fd. =
*/
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  446  	if (!(fp->f_mode & FMODE_READ))
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  447  		return -EPERM;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  448 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  449  	if (copy_from_user(&req, arguser, sizeof(req)))
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  450  		return -EFAULT;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  451 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  452  	/*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  453  	 * Reserved fields must be zero so future kernels can safely
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  454  	 * repurpose them without breaking already-deployed userspace.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  455  	 */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  456  	if (req.reserved)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  457  		return -EINVAL;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  458 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  459  	user_buf =3D u64_to_user_ptr(req.buf);
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  460 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  461  	/*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  462  	 * /dev/hsmp is a singleton character device that outlives an i=
ndividual
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  463  	 * socket unbind, so an ioctl on an already-open fd can run con=
currently
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  464  	 * with socket teardown.  Hold hsmp_sock_rwsem for read across =
the socket
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  465  	 * lookup, the checks on its metric-table state and the read it=
self:
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  466  	 * probe and remove take the same lock for write, so they canno=
t free the
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  467  	 * socket array, unmap the table or destroy the per-socket mute=
x while
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  468  	 * this runs.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  469  	 *
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  470  	 * The lock is dropped before the copy_to_user() below.  Faulti=
ng in the
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  471  	 * destination can block indefinitely on a userfaultfd-backed b=
uffer,
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  472  	 * which would leave a socket unbind waiting for the write lock.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  473  	 */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  474  	scoped_guard(rwsem_read, &hsmp_sock_rwsem) {
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  475  		if (!hsmp_pdev.sock || req.sock_ind >=3D hsmp_pdev.num_sockets)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  476  			return -ENODEV;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  477 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  478  		/*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  479  		 * Sanitize the user-controlled socket index against speculati=
ve
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  480  		 * execution.  The bounds check above retires the out-of-range
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  481  		 * case with -ENODEV, but a mispredicted branch can still let =
the
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  482  		 * CPU speculatively use sock_ind as an index into
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  483  		 * hsmp_pdev.sock[] and pull arbitrary kernel memory into the
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  484  		 * cache (Spectre v1, CVE-2017-5753).  array_index_nospec() tu=
rns
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  485  		 * the bounds check into a data-flow clamp so the speculative
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  486  		 * load is in-range too.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  487  		 */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  488  		sock_ind =3D array_index_nospec(req.sock_ind, hsmp_pdev.num_so=
ckets);
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  489  		sock =3D &hsmp_pdev.sock[sock_ind];
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  490  		if (!sock->metric_tbl_addr)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  491  			return -ENODEV;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  492 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  493  		tbl_size =3D sock->metric_tbl_size;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  494  		if (!tbl_size)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  495  			return -ENODEV;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  496 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  497  		/*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  498  		 * A request shorter than the firmware table is served with the
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  499  		 * leading @size bytes of the snapshot, so userspace built
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  500  		 * against an older table layout keeps working on firmware that
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  501  		 * grew the table.  Asking for more than firmware provides is
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  502  		 * rejected rather than short-written, so a caller can never
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  503  		 * mistake a partial copy for a full one.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  504  		 */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  505  		if (!req.size || req.size > tbl_size)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  506  			return -EINVAL;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  507 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  508  		/*
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  509  		 * The bounce buffer is overwritten in full by memcpy_fromio()
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  510  		 * inside hsmp_metric_tbl_read_locked(); use kvmalloc() to avo=
id
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  511  		 * the zeroing cost of kvzalloc() on the ~13 KB allocation done
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  512  		 * on every ioctl call.
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  513  		 */
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27 @514  		kbuf =3D kvmalloc(tbl_size, GFP_KERNEL);
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  515  		if (!kbuf)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  516  			return -ENOMEM;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  517 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  518  		ret =3D hsmp_metric_tbl_read_locked(sock, kbuf, tbl_size);
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  519  	}
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  520 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  521  	if (ret < 0)
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  522  		return ret;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  523 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  524  	if (copy_to_user(user_buf, kbuf, req.size))
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  525  		return -EFAULT;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  526 =20
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  527  	return 0;
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  528  }
5273183b6362cad drivers/platform/x86/amd/hsmp/hsmp.c Muralidhara M K 2026-0=
7-27  529 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
