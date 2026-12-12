Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039816;
	b=r30adbmvmUFmcN57P0EPgEQqO/GKgD+0Hf9BSBQbEp2eaOvausE80ZqfhX6wnWqOHOoF
	 ogGxMouV3PfrA5cpA8+c8qIA5fuRzHNHfsOSOHN1YElvnScGQlS3vAO3CeO7RxyLgoi6s
	 K6pmIx/ImEM4Jl3nRmm8UeBiTVJq384MEUYqIL3L8gi+ife2C/jwktvgAcMlT7tWia7Ih
	 GMHk7dV3frqKxXGldwvTULlLgIO+8LznXUqe/lsdO6n4a/nrAH8j8Z/rDWCzO7hMYlfAS
	 Ms/QMt0ZOi37oLK90wUdbFjnfINTAkDq4HBRL3LBAp900HBakbfOiby4SnTYil0ow0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9MyqWy1rZrXdMdKps325tWnaEPKfjxK09UQYKkqedG8=;
	b=YXiJyzyM2JIGcJ9PjgXTqB8qKTCbbpnJaOWxU0v2oNJVq6jKNq2afqSayNYeY0uB4kv2
	 ZyIfGDfgBP86TzX1TV1JGWoI8hQEDdLhd7q22M+FqCAneKQQZM8rG0ziFkHtPovAvaWBl
	 99tzk4bezBusgzfMClWKs+96np3wRXbeCcuQSfvTpNs0t5zDz6c1bGFycG3jHxigwcPIk
	 ASaRExjnMFXfJHFDwh2T4GvaIS5NEapUnQRMsRYblUsssx8eVJdQg7RxXWWhoT/f6AUBN
	 m28rp5cmU/3cYKBsIRc18f4ubEPp5w4CR09vvoLLIE8XDIm8SlmG+Ny2eS9J4EKd3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bgx0F/RL";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1963606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 01:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1963606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bgx0F/RL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797039815; x=1828575815;
  h=date:from:to:cc:subject:message-id;
  bh=9MyqWy1rZrXdMdKps325tWnaEPKfjxK09UQYKkqedG8=;
  b=bgx0F/RLnbD3PrcWQYVvkc/VgvZ1k5GGJgGgsNh3bzi6zZj9SmTrV1+F
   eRCNyqt760Jb0Cta/tif5zSjILppOzJK+uZC/WeF5HOvK0TrGWCpKnzLq
   JDR3G2cUlc98Tsu/xLaiaLJYTzoYqQW7Td6LljYJZ9AkaOhPJ8y2o4VsJ
   7ht/KQ8uGq8SjNe2a+meeQewKWw4XbLajsioam2lZrH5Z2ZlPYhI8Cblz
   L1OrYmUSRB/hwOsOH2WQ6KxoC/iIM45J6Ka3qI/g2aIZmaiFOlnHWEFx5
   4ytJrVunmb18dt8K74E4U5v75HewVmbGrdiE7Rm1avUmEEas1Lmio6HjG
   g==;
X-CSE-ConnectionGUID: wwmgwRDnRBSLs7eNBYB1fg==
X-CSE-MsgGUID: nT971I3oS6u14+7YjmNweQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5986386"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5986386"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:43:31 -0800
X-CSE-ConnectionGUID: 9sMY6zLESmCRyht/GoU7Ew==
X-CSE-MsgGUID: q0WaO0kFTWicEbVcOELI8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="17728637"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 17:43:30 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcC91-0000000024t-2usf;
	Sat, 12 Dec 2026 01:43:27 +0000
Date: Sat, 12 Dec 2026 02:43:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-pinctrl:for-next 9/9]
 Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml:
 ignoring, error parsing file
Message-ID: <20261212023425.pMF71JRA-lkp@intel.com>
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
CC: linux-gpio@vger.kernel.org
TO: Linus Walleij <linusw@kernel.org>
CC: linux-doc@vger.kernel.org

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git for-next
head:   88af039582e5ac3100a9735a2e90270ffd20da98
commit: 88af039582e5ac3100a9735a2e90270ffd20da98 [9/9] Merge branch 'devel' into for-next
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: arc-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212023425.pMF71JRA-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212023425.pMF71JRA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212023425.pMF71JRA-lkp@intel.com/

All errors (new ones prefixed by >>):

>> make[3]: *** [Documentation/devicetree/bindings/Makefile:26: Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.example.dts] Error 1
   make[3]: *** Deleting file 'Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.example.dts'
   make[3]: Target 'dt_binding_check' not remade because of errors.

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml: ignoring, error parsing file
--
>> Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml:68:13: could not find expected ':'
--
>> Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml:68:13: [error] syntax error: could not find expected ':' (syntax)
--
>> Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml: error loading YAML: while scanning a simple key
     in "Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml", line 67, column 1
   could not find expected ':'
     in "Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml", line 68, column 13

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
