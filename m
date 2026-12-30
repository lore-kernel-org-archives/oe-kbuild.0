Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626175;
	b=AA+bQGnd8yLbu4vkq1uuuIMUqfdiWsTWw5TFDgP4+hHcDRLXIyVJij1dx550vfY+jsVE
	 MLks3sCIbrgFa6MDMM6O6GWEMKKz+LuAWcZ6mP/2GbVE/V7mdZkYtdC6zARR+3AEHeOz1
	 /FOIU2ME9SzvM+egxVKQwLcPulMNanOm3zI4fVajWGLapIXapAgtY6plkkcswheLMU4tO
	 aYB7tAlDgkigG1oDAS0rZdlUgTYhM0jiWb9xhCNCVyjiD6hu2TVfPLhxOlPzyfkQ7KqTI
	 v/nPRaj4amfSGNh5TgNxQgkBKmy3blyFzF+eqGY9LfengKNGxtPDYMUz0S7lYH7QDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626175;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QShy58lyoo6fpsEzwLTeY2UWAedDynnE1KoFOJvoCL8=;
	b=LduXDF/9Wtsha3fkgkfsmmVjp2Ho81XdgHVsHKGfByW7lLJYvhKac2QCQWMltPoEuAsV
	 +ZjGFZb41n0Jig5CubzRTXGmwW2MNBYG0AIByT+SPv3oJfRViIDn9qW2I6AlaFmIusx/E
	 0ETdF/MWwWwbs8z3ypy/99Is68YSApeJEcnX+drw/cZUAxHQrc3zvJXfRCop/ub88NKWj
	 3iZysr6w8TJzSbiq0tlLN1DRyNeBTOlrPZi5+u2h5JWkaD1h32bx3vJBAJQz1OWFpuHLL
	 zk4cYVBdxooI/FHvFOzby2UfV0HQ9qR1/z8yJjucZATHJ3LhhyqtQcwBkshDFLa9O8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuVd9dKj;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A007606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 10:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuVd9dKj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798626175; x=1830162175;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=QShy58lyoo6fpsEzwLTeY2UWAedDynnE1KoFOJvoCL8=;
  b=RuVd9dKj45bCK4zt9fzHT7EuQrbsdCytk+0bPLIMIxEBHBzTr93SnuMG
   91AZ+3b8La4PpafaMLAXFFDNfIst31kAtoncwPyJ4PH6F8OAmBRMqbTJ6
   Ftg0u5avQN2NnukznbHQ/0wTMYvS8e4I+n7pgIbikC3sAKJikWiwj627K
   7qj2cxZLU1HzZNTGmsWcoiBv4Q7KJiaGKRgY/EKD3anpbOHLAOOflDcLO
   LLMvnlIXWPhU5uns/YhhEJA2IIE+SyanOQ3a44wc/rWBKbw4Q/pe1gYW9
   J5DEzy8Y7+CaiIFluWI7GQbu75wyaPTTVyhweGg/oBjVR1Rur1u2h92Or
   w==;
X-CSE-ConnectionGUID: X5YPhe8FR7yX0Agt/BDkpw==
X-CSE-MsgGUID: dmI6qGWaTpmiwqPZhBWB5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7448402"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7448402"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 02:22:55 -0800
X-CSE-ConnectionGUID: LGfZlRt4QKigjc8g3idSYQ==
X-CSE-MsgGUID: sbV5ovBzT/+FxsHsOFmQ8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21364454"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 30 Dec 2026 02:22:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiqpX-000000004aX-1znq;
	Wed, 30 Dec 2026 10:22:51 +0000
Date: Wed, 30 Dec 2026 11:22:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [stefandoesinger-zx297520:dlink 113/150]
 drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops: .read()
 and .write() have stream semantic; safe to change nonseekable_open ->
 stream_open.
Message-ID: <20261230111850.h2NiYQZw-lkp@intel.com>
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
head:   425b4e73e8e091251c49e475d54264206744e624
commit: f88db17ce93d59c3ab61440192fc27a9657f5edf [113/150] start usim driver
:::::: branch date: 2 hours ago
:::::: commit date: 17 hours ago
config: csky-randconfig-r2104-20261230 (https://download.01.org/0day-ci/arc=
hive/20261230/20261230111850.h2NiYQZw-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230111850.h2NiYQZw-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/misc/cardreader/infineon_usim.c:394:8-24: WARNING: usim_fops: .r=
ead() and .write() have stream semantic; safe to change nonseekable_open ->=
 stream_open.

vim +394 drivers/misc/cardreader/infineon_usim.c

f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  384 =20
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  385  static int usim_open(=
struct inode *inode, struct file *file)
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  386  {
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  387  	struct miscdevice *m=
iscdev =3D file->private_data;
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  388  	struct usim_drv *usi=
m;
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  389 =20
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  390  	usim =3D container_o=
f(miscdev, struct usim_drv, miscdev);
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  391  	file->private_data =
=3D usim;
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  392  	dev_dbg(usim->dev, "=
Hello usim open\n");
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  393 =20
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30 @394  	return nonseekable_o=
pen(inode, file);
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  395  }
f88db17ce93d59c Stefan D=C3=B6singer 2026-08-30  396 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
