Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575387;
	b=MLHJPX44KLZt1SPBmW631fPDpp/FOxnRWXl7quQApsRZIm/BmlORgq8xsQoL7HBxaXOp
	 RH47juUhBpLuXr5YIB7Oq+2PexgqnnqauedlMe/Jl0JLbyQ6DPqBEodheYyxZSwLvR8RO
	 L6yZcSGK7+douIgzb1GTpY1XNeRZoyrXFmslOUSs9O2Zqtt/Oe1zomNfSPG+YJEotKB6C
	 GAh2aRPYLzrfYRAOI5c7anB6ptC2fMzG3qetlwU1/XYd7YtI0ARvZ1I/DpJw4EZN6eDmj
	 kxDI85ySnkpy/sizNW9cd856PxKBUWDhgZYHadNRS6c1U3bXqo+nX3pKe87uBArKhCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575387;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2qKZ7I4Cb6FCRMFrBqeglJ0nZnwYrHlRtBISdwj0lNo=;
	b=y/rdPs25Y3VdICL7dzQ+paW/tUN8GxmZuLnZYLua0lyE/Bzbh33ahwoHyjsLFcAFGcv0
	 uXzQWSuthh7xChCTjupGKu50QvxeTTcMn2bxulf5SAGfp4MYEGO/lgGjQVV4sr2UZ3tWF
	 Zn12f8+qqQGpg8jckrrmNGDr9GdUj/3gdfPPncIDXyugrxjAKRQW3/CB5NA5DYCFc8/Ti
	 aWhMKY/6iEQTBJvVV/iSDFMZe7fQqZ35zvcshOTgRa+gM4sw2lVkWCSAdap43i1NC9ALm
	 1XRuZJVtAzajNCjWi19Wh3m9dI51TJyw0Wtc2Rl1izbascWDKCy+op5/xQGyciMY1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Mj/KHV4q";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E40606A332
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 16:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E40606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mj/KHV4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796575386; x=1828111386;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=2qKZ7I4Cb6FCRMFrBqeglJ0nZnwYrHlRtBISdwj0lNo=;
  b=Mj/KHV4qpx+6epFSnRXh3Se7CjfysSPJDZdjRPl+a8buzoHA6QsEJVuZ
   PXKJwvB4O/hTUmJ0mMKxAwN/KTws6VgMiyVvmv4zegAbzt3HlwveL92DG
   AodADCGffbHHgSvIcyYyOV6HN4MGgoBhOEj1lmXLsRz9dF4sT/8YAcvOp
   fAKPJH+3pV0AC9yG4KXM8EgatED+fQMwboIyGQHRL7dfQWZkHZwJqIoQs
   VamEXDWqhAlH2Av9njmFhG81MMJqqf94nkuy7OY/HaIf2u1+RzrFnC0oa
   56AEv/7Yd53dxmelc/HbHl+FrfjleUOLfybkUJ7vVe5EUami2fpTh6tyv
   w==;
X-CSE-ConnectionGUID: 2IEBiI4VSZeLczzDFIeKAg==
X-CSE-MsgGUID: LrHJXxdZQ2a/4a9YatFwPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5346525"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5346525"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 08:43:05 -0800
X-CSE-ConnectionGUID: RfG5qBtBTt6tRHTGOxkp4g==
X-CSE-MsgGUID: TENID/E6QWOMsu2YTDLDWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14842998"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 08:43:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaFKI-0000000054K-0KS7;
	Sun, 06 Dec 2026 16:43:02 +0000
Date: Sun, 06 Dec 2026 17:42:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/scsi/sg.c:294:1-17: ERROR: sg_fops: .read() can
 deadlock .write(); change nonseekable_open -> stream_open to fix.
Message-ID: <20261206173946.H8AEgfPN-lkp@intel.com>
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
TO: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Suren Baghdasaryan <surenb@google.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: abdd54cef5fcf6e50367224663035386d9f6bfb3 scsi: sg: convert mmap hoo=
k to mmap_prepare and rework
date:   6 weeks ago
:::::: branch date: 14 hours ago
:::::: commit date: 6 weeks ago
config: m68k-randconfig-r2103-20261206 (https://download.01.org/0day-ci/arc=
hive/20261206/20261206173946.H8AEgfPN-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: abdd54cef5fc ("scsi: sg: convert mmap hook to mmap_prepare and rew=
ork")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206173946.H8AEgfPN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/sg.c:294:1-17: ERROR: sg_fops: .read() can deadlock .write(=
); change nonseekable_open -> stream_open to fix.

vim +294 drivers/scsi/sg.c

035d12e658fba2 J=C3=B6rn Engel         2012-04-25  281 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  282  /* Returns 0 on success,=
 else a negated errno value */
^1da177e4c3f41 Linus Torvalds     2005-04-16  283  static int
^1da177e4c3f41 Linus Torvalds     2005-04-16  284  sg_open(struct inode *in=
ode, struct file *filp)
^1da177e4c3f41 Linus Torvalds     2005-04-16  285  {
^1da177e4c3f41 Linus Torvalds     2005-04-16  286  	int dev =3D iminor(inod=
e);
^1da177e4c3f41 Linus Torvalds     2005-04-16  287  	int flags =3D filp->f_f=
lags;
d6b10348f93979 Mike Christie      2005-11-08  288  	struct request_queue *q;
d4e655c49f474d Alexander Wetzel   2024-04-01  289  	struct scsi_device *dev=
ice;
^1da177e4c3f41 Linus Torvalds     2005-04-16  290  	Sg_device *sdp;
^1da177e4c3f41 Linus Torvalds     2005-04-16  291  	Sg_fd *sfp;
^1da177e4c3f41 Linus Torvalds     2005-04-16  292  	int retval;
^1da177e4c3f41 Linus Torvalds     2005-04-16  293 =20
^1da177e4c3f41 Linus Torvalds     2005-04-16 @294  	nonseekable_open(inode,=
 filp);
cc833acbee9db5 Douglas Gilbert    2014-06-25  295  	if ((flags & O_EXCL) &&=
 (O_RDONLY =3D=3D (flags & O_ACCMODE)))
cc833acbee9db5 Douglas Gilbert    2014-06-25  296  		return -EPERM; /* Can'=
t lock it with read only access */
^1da177e4c3f41 Linus Torvalds     2005-04-16  297  	sdp =3D sg_get_dev(dev);
cc833acbee9db5 Douglas Gilbert    2014-06-25  298  	if (IS_ERR(sdp))
cc833acbee9db5 Douglas Gilbert    2014-06-25  299  		return PTR_ERR(sdp);
^1da177e4c3f41 Linus Torvalds     2005-04-16  300 =20
95e159d6dd808b Hannes Reinecke    2014-06-25  301  	SCSI_LOG_TIMEOUT(3, sg_=
printk(KERN_INFO, sdp,
95e159d6dd808b Hannes Reinecke    2014-06-25  302  				      "sg_open: flag=
s=3D0x%x\n", flags));
95e159d6dd808b Hannes Reinecke    2014-06-25  303 =20
^1da177e4c3f41 Linus Torvalds     2005-04-16  304  	/* This driver's module=
 count bumped by fops_get in <linux/fs.h> */
^1da177e4c3f41 Linus Torvalds     2005-04-16  305  	/* Prevent the device d=
river from vanishing while we sleep */
d4e655c49f474d Alexander Wetzel   2024-04-01  306  	device =3D sdp->device;
d4e655c49f474d Alexander Wetzel   2024-04-01  307  	retval =3D scsi_device_=
get(device);
c6517b7942fad6 Tony Battersby     2009-01-21  308  	if (retval)
c6517b7942fad6 Tony Battersby     2009-01-21  309  		goto sg_put;
^1da177e4c3f41 Linus Torvalds     2005-04-16  310 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  311  	/* scsi_block_when_proc=
essing_errors() may block so bypass
cc833acbee9db5 Douglas Gilbert    2014-06-25  312  	 * check if O_NONBLOCK.=
 Permits SCSI commands to be issued
cc833acbee9db5 Douglas Gilbert    2014-06-25  313  	 * during error recover=
y. Tread carefully. */
^1da177e4c3f41 Linus Torvalds     2005-04-16  314  	if (!((flags & O_NONBLO=
CK) ||
d4e655c49f474d Alexander Wetzel   2024-04-01  315  	      scsi_block_when_p=
rocessing_errors(device))) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  316  		retval =3D -ENXIO;
^1da177e4c3f41 Linus Torvalds     2005-04-16  317  		/* we are in error rec=
overy for this device */
4045de893f691f Bart Van Assche    2024-10-30  318  		goto sdp_put;
^1da177e4c3f41 Linus Torvalds     2005-04-16  319  	}
^1da177e4c3f41 Linus Torvalds     2005-04-16  320 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  321  	mutex_lock(&sdp->open_r=
el_lock);
cc833acbee9db5 Douglas Gilbert    2014-06-25  322  	if (flags & O_NONBLOCK)=
 {
065b4a2f5952df James Bottomley    2013-10-25  323  		if (flags & O_EXCL) {
cc833acbee9db5 Douglas Gilbert    2014-06-25  324  			if (sdp->open_cnt > 0=
) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  325  				retval =3D -EBUSY;
cc833acbee9db5 Douglas Gilbert    2014-06-25  326  				goto error_mutex_loc=
ked;
065b4a2f5952df James Bottomley    2013-10-25  327  			}
cc833acbee9db5 Douglas Gilbert    2014-06-25  328  		} else {
cc833acbee9db5 Douglas Gilbert    2014-06-25  329  			if (sdp->exclude) {
^1da177e4c3f41 Linus Torvalds     2005-04-16  330  				retval =3D -EBUSY;
cc833acbee9db5 Douglas Gilbert    2014-06-25  331  				goto error_mutex_loc=
ked;
^1da177e4c3f41 Linus Torvalds     2005-04-16  332  			}
^1da177e4c3f41 Linus Torvalds     2005-04-16  333  		}
cc833acbee9db5 Douglas Gilbert    2014-06-25  334  	} else {
cc833acbee9db5 Douglas Gilbert    2014-06-25  335  		retval =3D open_wait(s=
dp, flags);
cc833acbee9db5 Douglas Gilbert    2014-06-25  336  		if (retval) /* -ERESTA=
RTSYS or -ENODEV */
cc833acbee9db5 Douglas Gilbert    2014-06-25  337  			goto error_mutex_lock=
ed;
bafc8ad82d482f James Bottomley    2013-10-25  338  	}
cc833acbee9db5 Douglas Gilbert    2014-06-25  339 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  340  	/* N.B. at this point w=
e are holding the open_rel_lock */
cc833acbee9db5 Douglas Gilbert    2014-06-25  341  	if (flags & O_EXCL)
cc833acbee9db5 Douglas Gilbert    2014-06-25  342  		sdp->exclude =3D true;
cc833acbee9db5 Douglas Gilbert    2014-06-25  343 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  344  	if (sdp->open_cnt < 1) =
{  /* no existing opens */
^1da177e4c3f41 Linus Torvalds     2005-04-16  345  		sdp->sgdebug =3D 0;
d4e655c49f474d Alexander Wetzel   2024-04-01  346  		q =3D device->request_=
queue;
8a78362c4eefc1 Martin K. Petersen 2010-02-26  347  		sdp->sg_tablesize =3D =
queue_max_segments(q);
^1da177e4c3f41 Linus Torvalds     2005-04-16  348  	}
95e159d6dd808b Hannes Reinecke    2014-06-25  349  	sfp =3D sg_add_sfp(sdp);
cc833acbee9db5 Douglas Gilbert    2014-06-25  350  	if (IS_ERR(sfp)) {
cc833acbee9db5 Douglas Gilbert    2014-06-25  351  		retval =3D PTR_ERR(sfp=
);
cc833acbee9db5 Douglas Gilbert    2014-06-25  352  		goto out_undo;
cc833acbee9db5 Douglas Gilbert    2014-06-25  353  	}
cc833acbee9db5 Douglas Gilbert    2014-06-25  354 =20
^1da177e4c3f41 Linus Torvalds     2005-04-16  355  	filp->private_data =3D =
sfp;
cc833acbee9db5 Douglas Gilbert    2014-06-25  356  	sdp->open_cnt++;
cc833acbee9db5 Douglas Gilbert    2014-06-25  357  	mutex_unlock(&sdp->open=
_rel_lock);
cc833acbee9db5 Douglas Gilbert    2014-06-25  358 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  359  	retval =3D 0;
cc833acbee9db5 Douglas Gilbert    2014-06-25  360  sg_put:
cc833acbee9db5 Douglas Gilbert    2014-06-25  361  	kref_put(&sdp->d_ref, s=
g_device_destroy);
cc833acbee9db5 Douglas Gilbert    2014-06-25  362  	return retval;
cc833acbee9db5 Douglas Gilbert    2014-06-25  363 =20
cc833acbee9db5 Douglas Gilbert    2014-06-25  364  out_undo:
c6517b7942fad6 Tony Battersby     2009-01-21  365  	if (flags & O_EXCL) {
cc833acbee9db5 Douglas Gilbert    2014-06-25  366  		sdp->exclude =3D false=
;   /* undo if error */
cc833acbee9db5 Douglas Gilbert    2014-06-25  367  		wake_up_interruptible(=
&sdp->open_wait);
065b4a2f5952df James Bottomley    2013-10-25  368  	}
cc833acbee9db5 Douglas Gilbert    2014-06-25  369  error_mutex_locked:
cc833acbee9db5 Douglas Gilbert    2014-06-25  370  	mutex_unlock(&sdp->open=
_rel_lock);
bc4f24014de58f Alan Stern         2010-06-17  371  sdp_put:
d4e655c49f474d Alexander Wetzel   2024-04-01  372  	kref_put(&sdp->d_ref, s=
g_device_destroy);
d4e655c49f474d Alexander Wetzel   2024-04-01  373  	scsi_device_put(device);
d4e655c49f474d Alexander Wetzel   2024-04-01  374  	return retval;
^1da177e4c3f41 Linus Torvalds     2005-04-16  375  }
^1da177e4c3f41 Linus Torvalds     2005-04-16  376 =20

:::::: The code at line 294 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
