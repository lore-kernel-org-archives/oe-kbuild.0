Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215751;
	b=l0TF3W22Gq/LSgQbjWguH/3I2W5oR0Yo5NDD96nyRHsyrzaM+VQphTwwwsBPniJ/uWRS
	 66U/bQ9ZOUPfjuBBynInauKyUp7uWcuJWQf5DtVU+fvufZgiJIt0TRYVGGdJ766hvsaek
	 qs+/nau/iv/bJVk94P3xrIMcYCa+8SwKn3CO264s6pOK5w+XcOPLQ8aYjK7dITD83J8N9
	 FCDcPnwVXvh5r/p2L3WwwWZ2o1c1MZnqP6pN185pZK5S6JgfpleJM7DDje96pz52IeF5d
	 5gj2BQBcB6U8EDK6zQi3gLT7nicxEglk3/d4R+VR2ry9Ml/xOkK6X3oZwogHMfkF4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=P23yNCuuoQ+J7FPdOBiiuAEk45d34izl1wKkjmJC8BQ=;
	b=zvZoQt0dmDTDf5b8Fa1i7ZovSnNPlwFUV9cUONhHWgjIinZ7ge3pBXhtp4ZGUIzBtnYK
	 YNggue2wOysYrRXDBeLndqxqQ2oek+pdmYypEr4KnTivRRoF1pj0hi2O7ZqOVZRz3a3w7
	 1mAKxbQuVYJCFA+2VnbrDZASfsXHYtkdxTKJFtN6Em21OZ8JSeS6mz8eaOaCqaKKqP6Uc
	 gTYeT3vehVRyGjvo2LenQYETLVaLX3G7Ch8yC7ckfjoyd7ZOJlHMe15csUpq8gI9eoSga
	 Vq+m+56upBMmaVB2sHrYUPXSKEqoueWgculXk91XTyxdrnN6Xa4mmPC3HUx9Uyw2J5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SkD6CC/G";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5368A606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 12:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5368A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SkD6CC/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796215752; x=1827751752;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=P23yNCuuoQ+J7FPdOBiiuAEk45d34izl1wKkjmJC8BQ=;
  b=SkD6CC/GZ3dMjmE0H1vKvjZKan8glOF33WuEEgq5Y4PsXQbWVPsbRxgx
   8t+AK8kYpAbGqd4dWD/nyzA/wL+ePYWtg9R1IKzVD6TZhcD4PjwH4fAyy
   m7c7qlsofWs4JmTi4tceCZDUVVbI6zaAKV5A2r3i9DXRS3dBU8PeWW1sn
   m6kwI5EaDULsEGwBda2SOc/M0/RQmr95Te7sRpHkDjxpWLRtzPAvNs8Os
   1x19O/ryyTcALP4lllq5+57ZrLTtl/wol9e10J0HZ7TBhAunTFsqTs27T
   sr/WB6JruOdeH6m6UeGpeuQt1/Oi1KwgcCdhdEWfNVGSVAwnhXxJ+kL7f
   Q==;
X-CSE-ConnectionGUID: jlTyApVdSwaIBtNDKRBBUw==
X-CSE-MsgGUID: rBLkXIOySYywTN98ohb0Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5140994"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5140994"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:49:11 -0800
X-CSE-ConnectionGUID: p2wJQSIvQkqgLohYLMqH+w==
X-CSE-MsgGUID: qQjzN9RDRsiz7F+ye2P16g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14037211"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 04:49:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYjli-000000002z0-01zF;
	Wed, 02 Dec 2026 12:49:06 +0000
Date: Wed, 2 Dec 2026 13:48:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
Message-ID: <20261202134013.4kZYMPi8-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "low confidence static check warning: drivers/char/hw_random/cs75xx-trng.c:172:9: sparse: warning: Initializer entry defined twice"
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261124-b4-cs7542-trng-v2-2-0192937b44be@gmail.com>
References: <20261124-b4-cs7542-trng-v2-2-0192937b44be@gmail.com>
TO: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
TO: Olivia Mackall <olivia@selenic.com>
TO: Herbert Xu <herbert@gondor.apana.org.au>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: "Uwe Kleine-König" <u.kleine-koenig@baylibre.com>
CC: linux-crypto@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org

Hi Fil,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Fil-Dunsky-via-B4-Relay/dt-bindings-rng-Add-Cortina-Systems-CS7542-TRNG/20261124-112019
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261124-b4-cs7542-trng-v2-2-0192937b44be%40gmail.com
patch subject: [PATCH v2 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202134013.4kZYMPi8-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202134013.4kZYMPi8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202134013.4kZYMPi8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/char/hw_random/cs75xx-trng.c:172:9: sparse: warning: Initializer entry defined twice
   drivers/char/hw_random/cs75xx-trng.c:173:9: sparse:   also defined here

vim +172 drivers/char/hw_random/cs75xx-trng.c

afad09adc9498c Fil Dunsky 2026-11-24  170  
afad09adc9498c Fil Dunsky 2026-11-24  171  static const struct of_device_id cs75xx_trng_of_match[] = {
afad09adc9498c Fil Dunsky 2026-11-24 @172  	{ .compatible = "cortina,cs7542-trng" },
afad09adc9498c Fil Dunsky 2026-11-24  173  	{ }
afad09adc9498c Fil Dunsky 2026-11-24  174  };
afad09adc9498c Fil Dunsky 2026-11-24  175  MODULE_DEVICE_TABLE(of, cs75xx_trng_of_match);
afad09adc9498c Fil Dunsky 2026-11-24  176  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
