Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337313;
	b=tCJ/onMSjsefOuvUfgzUpM+Zolv6PtudTN/tIyZ5w+OmHigIkSnZciMN0i4NS6qLvOjg
	 31mAJJn9Ue5WRH18ZMXLtCcwRji5KfYZcGyt2ZPRQoscuFssiA/q8wjEvyWWLWd/+T8YD
	 3QXiSEUP3YwF/TeDPsg79tBNquh6wGHlnS81OygKYEahfYDr+cdLX0f5Mb6sgAqkUwfbi
	 sI9rw8/n/d2t+6N3QsVcM8OE81JivLJT/VkLIIJwjYsK3354HDSTp//SfTNqHwXIHDCh5
	 /39pD+WkqWsjBnCdI9hlE3iK1jU5sa+3StD6j8jtcr/jgyQb/ksEq3reuZEgD+RtrPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Fszfj6e3RuCBWL70rYqpMN55vrsYCJzNkkf4GbsntTw=;
	b=mddvTTw975K7FsK0QrrBe2N5Fs9AOjZ4xYbLAG8gr5fRm8v1Yb/2n5bSn8nOMzAexJ9N
	 apgxGF/bTyVFgt7IZ0gW0JkH2zZYM8aMAo+T0grnfaGqYaOK/mpi6AGOnjr7OcJ+j8dH4
	 eyy1N8fsk4ZchjJkaeI+FrpDHujm5VXEnnneTwSzk8s92pjcH189K2G+JY5RZ871pNQYM
	 UQcUsdOXATgEgx4hg0Cyy2tdD+Rba+fLzQ31tbsrJi/n62jczaGIcpAK4nHrv4aaQDFfm
	 DuNAnYAgLdeZqd5ZFZkp2+4J9Ak0S7Sop1ylirgJSQeV2sahFgdWTt6XqwfuXo8DltQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQGNvTj8;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F1C606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 12:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQGNvTj8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797337312; x=1828873312;
  h=date:from:to:cc:subject:message-id;
  bh=Fszfj6e3RuCBWL70rYqpMN55vrsYCJzNkkf4GbsntTw=;
  b=iQGNvTj8VLlNnRiq6smxXbN5NrjoZK6CJ8l3DhD/52vyF3mmPGR9s5Ki
   FlBXNtstS8fP18jO9XH1rl04yiY/u6xbAQ6XqrhxfTUkBvuzLHM341OP1
   FlNVZgBZGPV+Z9MsQFPcPlccVnIUkz2bv5hml6la7ZdMe6KN8dQyGLRBr
   fgWZNsI/aQhrPPxRalEw6F0+RM2YnufeOB7x4e2oNXSgZaioCu1Rw57cu
   1ozoJ6zJ/arrIhbF/BZwjqDnDQ6nBmOEuzK53YcphFUmFOnJ9RranrNid
   wwuy8v651GL9zJWPpHlNp3US+cuLZ9MAo3X2FqAg5peVmtSiXOnPQFBQ5
   A==;
X-CSE-ConnectionGUID: JBIunlOES2uXbErjNRoKFg==
X-CSE-MsgGUID: UsyQwI6LRX6gAhg0Zttmqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6304583"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6304583"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:21:52 -0800
X-CSE-ConnectionGUID: 9woPZpdEQX+w/u58K52dXQ==
X-CSE-MsgGUID: XOS1URb/RASGNqhcVd1sBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8536601"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 15 Dec 2026 04:21:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdRXR-000000003JB-1nhV;
	Tue, 15 Dec 2026 12:21:49 +0000
Date: Tue, 15 Dec 2026 13:21:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [at91:microchip-dt64 1/1]
 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dtb:
 /axi/fan-controller@e2010348: failed to match any schema with compatible:
 ['microchip,lan9691-fan']
Message-ID: <20261215132058.Z6Y4VCUa-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Robert Marko <robert.marko@sartura.hr>
CC: Claudiu Beznea <claudiu.beznea@tuxon.dev>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/at91/linux.git microchip-dt64
head:   f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f
commit: f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f [1/1] arm64: dts: microchip: lan969x: add fan controller
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215132058.Z6Y4VCUa-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215132058.Z6Y4VCUa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215132058.Z6Y4VCUa-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/microchip/lan9691.dtsi:372.29-375.5: Warning (unique_unit_address_if_enabled): /axi/syscon@e00c0000: duplicate unit-address (also used in node /axi/switch@e00c0000)
>> arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dtb: /axi/fan-controller@e2010348: failed to match any schema with compatible: ['microchip,lan9691-fan']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
