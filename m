Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556536;
	b=IbagiAACLHjJzj0CGHkcgLRfZ5zbJMgEpKgTY+jPHDW714kDLP/sp8fPvyxzkYqc1NtH
	 Qy97pmeYJguPbeWGBHDNU7JLeJ3SMs5ovB/ipJoCXUdybXHeL6OxXC2CxOE2+b6Oq9eTa
	 B463gjqsSLJmiPESKJqTP5BM4yzv+Ebb3ve2goN6kjQRcYJLVHP96/oIx99q+nZM/o7dt
	 fABgR9khFQCxEJzYcHvFpucyd28b0QdnjacH46edV6nVN49XyNgNJeOxcTxAjFbx7EKzA
	 /Eo6nkd3qS/Yli8P06/9DcugcRnMRQaqUDhPdOH3t+hrU8DnHUTnzk6puKdOfOsMN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qUoqbQ34qGjluh5syg6RcBMM8Z3imdwaeU3J6MBzxkM=;
	b=EFj9qFKL7WbyL+fE/oDEcdPPb5fVxU0/0hfmwcS9Fw4fdxpluHgRwnS0slgk6tthv5hi
	 RgrAohPBM5PwYUqUEOKWzlJuNZuAQwGJQ+BUbYo/HK2/WBk+VS/jPpuv1mZmhi3TAjRqc
	 ZJjrDj8IgHPdhQBIJgx4BqEZ1f8DXMFt9+lp+FOdBpDezbVAvA3VoemfDnmdylqDdwxnN
	 cnQKNZqRfXHsEgNTH+oK/gG1dXpKmkKi2qw5nIsv6ZMQGreRzxcqbc/fBPfsXZ4QzTctK
	 bMmqunJNUvZN3HilVJiK5DfPBWESNhgngmsexv+XsuMQ8sRC21/JqqZnQea/rNbNf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmi214hN;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A7C606A330
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A7C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmi214hN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556536; x=1828092536;
  h=date:from:to:cc:subject:message-id;
  bh=qUoqbQ34qGjluh5syg6RcBMM8Z3imdwaeU3J6MBzxkM=;
  b=hmi214hNN6GAjB9fea9tFSgTxfanqW5qTyQZlm6DCwRw+8Se+p6XWM6M
   Mj3PIbZRyU8tlwTXAmUcJlx/MpMlpiM9LbET7LQYuXEbFs6w6Az2skeNn
   0qyRDwFJpG9/VcwQUx3Z7g1lkJKjKZ0kFR+AvoQkGzZ9IcJ7TKBUgsbTR
   WkvU9PJ0xH0J/X0iTkTtLlPCsaVSWGhHIrecu+u9Jc87R9fJdNlMzOLZx
   6LLEkFFtJc7G3arI/ZgrlynFoH2rR7Tk6+PhL8On+O1dhfTiM5kGxFk17
   dPNJrLB48mLLusqDdDQ8kx0PA1dff5w0UxXdLdCjMaqzCnMHsL4gYAHWF
   A==;
X-CSE-ConnectionGUID: dHX+pMFXTv2UbhlIWIOztQ==
X-CSE-MsgGUID: TsPsKmSdS/qX1FOxN2/bQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393273"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393273"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: 5TDvPkUbSeGey7yI2ypVKg==
X-CSE-MsgGUID: /AH7r3jUQDexJWc8OuaiQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930763"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vV-0X3N;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:27:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:apple-soc/dt-7.5 14/29]
 arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi):
 compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261204181023.05CXqtKt-lkp@intel.com>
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
TO: Janne Grunau <j@jannau.net>
CC: Sven Peter <sven@kernel.org>
CC: Michael Reeves <michael.reeves077@gmail.com>

tree:   https://github.com/AsahiLinux/linux apple-soc/dt-7.5
head:   d86d0dd52a9daadc2d393667b3c482c464dcaee3
commit: ab8224429ddd008acbc953cf3be69261d9f9821c [14/29] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
:::::: branch date: 20 hours ago
:::::: commit date: 20 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204181023.05CXqtKt-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204181023.05CXqtKt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204181023.05CXqtKt-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
