Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483231;
	b=Rzn4fMX4vY+2ezHUz63jDbFUWFxD4mnmup5y/92Ex6bZW+uZbOgoOxJZ/NpUwytJc7Fr
	 mMCJavS0HO+CA2YirHQk7y/Te6jdrQ8KdSpTfCounwOP7it8fwh8miwi3HY2GgZOoRgWj
	 lPSwEFbl0dynRdbHd3NR475rLHpsHCRFgJl3A0Zq0PkRodNHPabYtut4VjiSHgqqx+QqK
	 P/fxWEl3d4iBCGnzaJc37+/9LhY6JwU6rzfwAWpMb4TxpgSwX9tZDSZyKjaXqvE+H4j2A
	 SLh8ElRuIvHTus1a+NrLb9PE43rKZs/QJWe7NukpndPcVjMXmq6S+KSmlJpO9EBAGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ft+RJ+IP+fxhnt0G9hzEys2DrnyhQFvUPHK2so5Iti8=;
	b=Ua3VndigUrdNfdQ8q0fgeNp8xYXRbZS34uL1Jrl9Dk00YtxEeoWK6bYDmmmUY4OzXGzE
	 NBCXxaly2dMnvT50UkKFZfvfFIgRYesWBAU9RoOK/HtnLx68yoRy8OsZFD5fpvuPetXGA
	 Z3QGZx5Nucccn0eqLomS7ppf7JHeIl4zkURG23q7ZKejUQO1LjWesytVChsW0ApofLZ0Z
	 TBkYDTXsZUKi0ZQW/pR60PvkSaZzKlTeGzqhjC5D7H3MqHPAk5JeeI/Y4K/OqEEZpbHv4
	 /xTiYbfqslICKvGhRWUyQiaxfGyZo1ZkUub0mhvLsoLu1LA8PmzmJo2j8qtZJr7YSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RI6kCcEU;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0FE606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 18:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RI6kCcEU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798483230; x=1830019230;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ft+RJ+IP+fxhnt0G9hzEys2DrnyhQFvUPHK2so5Iti8=;
  b=RI6kCcEUklxoJwxxk0CaiiklBPS60ix9vEXjzIDCdIaxpf5+b971bP12
   slSKlf9WcViXQjQIT9KpKg5tN3D7swr5i39gLEO/77BtQye4dWHNHZat6
   85jX+d0oaNb1XO+K4OJxe4aVfXtrnmMYkRlqZzxnpSYt3Q5cgIkPPEBAd
   udRrzB3m5un7HuXoWEvTujPBHe1zTnFEKesSFXCTz1UrVjFUZX84nGznY
   ed7E0C0cdfqrSSaAsloZQc4CeaZHL3Pz9tIqZIiXRLfDqi2a18t6yzko3
   RHW9EqrStKDBLuAAUKtXfKPgWuI5pj1lEbCexeYZ7Itii+aGEJkIr7dLo
   Q==;
X-CSE-ConnectionGUID: 7vygRqkcRki3BJz1lLiytg==
X-CSE-MsgGUID: Y5j2338yTe6CawNKdgpEtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7424169"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7424169"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 10:40:30 -0800
X-CSE-ConnectionGUID: YqA8qsbRSeCSXYDTdW2L/A==
X-CSE-MsgGUID: xMRNDdmRRm67m1UPpkbobg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20174234"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 28 Dec 2026 10:40:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiFdy-000000003o7-1gAt;
	Mon, 28 Dec 2026 18:40:26 +0000
Date: Mon, 28 Dec 2026 19:39:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [thomas-weissschuh:b4/kunit-kselftests 16/21]
 lib/kunit/kunit-uapi.c:126 kunit_uapi_open_standard_streams() warn: double
 fget(): 'stdin_fd'
Message-ID: <20261228193758.RqID3F8G-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Wei=C3=9Fschuh" <thomas.weissschuh@linutronix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/kunit-kselftests
head:   ac06dcffc31e333f56dd22093872ec24cf658248
commit: c31d3c47a0c9544a788b0b33ac953d3fc5f08c66 [16/21] kunit: uapi: Forwa=
rd test executable output to KUnit log
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: um-randconfig-2200-20261228 (https://download.01.org/0day-ci/archiv=
e/20261228/20261228193758.RqID3F8G-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261228193758.RqID3F8G-lkp@intel.com/

smatch warnings:
lib/kunit/kunit-uapi.c:126 kunit_uapi_open_standard_streams() warn: double =
fget(): 'stdin_fd'

vim +/stdin_fd +126 lib/kunit/kunit-uapi.c

59eedb964e0830 Thomas Wei=C3=9Fschuh 2024-10-16  100 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  101  static int kunit_uapi=
_open_standard_streams(void)
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  102  {
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  103  	struct vfsmount *dev=
tmpfs __free(kern_unmount) =3D kunit_uapi_mount_fs("devtmpfs");
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  104  	if (IS_ERR(devtmpfs))
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  105  		return PTR_ERR(devt=
mpfs);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  106 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  107  	CLASS(get_unused_fd,=
 stdin_fd)(O_RDONLY);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  108  	if (stdin_fd < 0)
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  109  		return stdin_fd;
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  110 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  111  	CLASS(get_unused_fd,=
 stdout_fd)(O_WRONLY);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  112  	if (stdout_fd < 0)
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  113  		return stdout_fd;
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  114 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  115  	CLASS(get_unused_fd,=
 stderr_fd)(O_WRONLY);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  116  	if (stderr_fd < 0)
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  117  		return stderr_fd;
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  118 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  119  	struct file *logfile=
 __free(fput) =3D file_open_root_mnt(devtmpfs, KUNIT_LOG_DEVICE,
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  120  							       O_RDWR,=
 0);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  121  	if (IS_ERR(logfile))
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  122  		return PTR_ERR(logf=
ile);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  123 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  124  	fd_install(stdin_fd,=
 no_free_ptr(logfile));
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  125  	fd_install(stdout_fd=
, fget(stdin_fd));
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07 @126  	fd_install(stderr_fd=
, fget(stdin_fd));
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  127 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  128  	take_fd(stdin_fd);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  129  	take_fd(stdout_fd);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  130  	take_fd(stderr_fd);
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  131 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  132  	mntput(no_free_ptr(d=
evtmpfs));
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  133 =20
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  134  	return 0;
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  135  }
c31d3c47a0c954 Thomas Wei=C3=9Fschuh 2026-04-07  136 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
