Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304068;
	b=q7tuJp0JZVP0aGYvrgCxzsO/v83r9wne5dK7Tjl+Too72mzRQgIXGus5zZHSuMiPT1x4
	 GC4Uxd71djVHHgVlpGOQYX4VLdsO9Mqgep7B0fKRr03fSV1SgmN8wYMlfPthVZvARREQ/
	 V8HGFL7g1jeRODkJnN/sO06SspCuAiqNWCcnDOEg6Ih0xrx4kDnDxU5UTRCQ4yEoPnuwN
	 zHSIP+uO5y5n1guUFt3sJLuXB9oIrdzj7GKTDHj1nh6wkC/4EO7G9DLtLBrdKNJjUXNPS
	 8oioUfvlF0S2lrrrBXJEUiCP1hGWCFxrl+hI6fSCdXPeq9uXK6Mm9EqflWFzA3BluMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304068;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=kP+l8auZl9sjUSh4nFi/LlGTwE7GYeAAg+LezGsHHcM=;
	b=28a5169USJ9VLjZ7qG8EHkcnQculEuRWjmOq4NyR61oVGegXdM2pUUb/GhIoBqvKhmiT
	 vnSNUfzjm0VtNUdcP4rfsUWZA+kYKwDbB9V3WBc4OF5MnN+7i5MQmvrI+3pw8QWz4usl0
	 U6k1/Av6QbRUhoNp9Y+/iGmadaybLyFiDrWwhIPDN9szq013Kf+84qd/3sFHp9zWQbMqj
	 f3qyin7vz/WAvu7qzf7ihaFHI3qApQ80dZ82YXUzf+HrmVAFJwN0yjSRfjNM8OIUvR8g7
	 CeEfrssSvHSgOMfs5/kr+kG5u3vRlYZmIg9u6AroVvIXKW0Of0yneMoaQDADRWdEx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bIByQK4T;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEE7606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 16:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bIByQK4T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798304068; x=1829840068;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=x5/00mwj1p2w3nIPMIAetKuNPovVyKIAe1LhMR4vKF8=;
  b=bIByQK4Ts1CMVSwSJsL58bviiawwk0tg4VeG2pN8lkrxfN96+4wPvQ5l
   iK8vrewMH+yzFqP8f+zg1B1hmjvAYXUfu2P3JrJCSYGUMh5VzUVFAIr0J
   CmrADynHVZjOeNl9FPyLCRiTbN9gK3k82H7nlgAF9cHEtK7VbAPxDOAEf
   HA1b1kA9t2oF08Zy61mk1oE/bVy3YtYg1cYrkqYOZo+OvDhQ3Vd/rDrVJ
   aSkByZ05IV839dYK9EXYpQFjgeqVXCDegYz9iWYM9W7LeqreOgdTA+mZu
   Nacl1s+pQysguqO6IwejO89UpO5LKigsbHqgIJClxe30YslhJgjnO1VcF
   A==;
X-CSE-ConnectionGUID: VzmoCpmcTx2l5+budWaoXQ==
X-CSE-MsgGUID: wyYqbWw9T+qTX4izxKve4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="2067235"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="2067235"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:54:27 -0800
X-CSE-ConnectionGUID: o2P4ThFRSgOB3IyP/BW4dg==
X-CSE-MsgGUID: 8Bkl9XBxSoOGryEc96OvUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="17077887"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 26 Dec 2026 08:54:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhV2F-0000000031J-3ECh;
	Sat, 26 Dec 2026 16:54:23 +0000
Date: Sat, 26 Dec 2026 17:53:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Message-ID: <20261226174937.ViTYAUSh-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <1798284044.7046-2-zeroxjacks@gmail.com>
References: <1798284044.7046-2-zeroxjacks@gmail.com>
TO: Ibrahim Zein <zeroxjacks@gmail.com>
TO: gregkh@linuxfoundation.org
CC: linux-usb@vger.kernel.org
CC: Neill Kapron <nkapron@google.com>
CC: stable@vger.kernel.org
CC: Rohith Kollalsi <rohithkollalsi@google.com>

Hi Ibrahim,

kernel test robot noticed the following build errors:

[auto build test ERROR on usb/usb-testing]
[also build test ERROR on usb/usb-next usb/usb-linus westeri-thunderbolt/next linus/master peter-chen-usb/for-usb-next v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ibrahim-Zein/usb-gadget-f_printer-keep-the-io-requests-reachable-across-disable/20261226-132044
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
patch link:    https://lore.kernel.org/r/1798284044.7046-2-zeroxjacks%40gmail.com
patch subject: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: hexagon-randconfig-2001-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226174937.ViTYAUSh-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226174937.ViTYAUSh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226174937.ViTYAUSh-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/usb/gadget/function/f_printer.c:977:31: error: too many arguments to function call, expected single argument 'dev', have 2 arguments
     977 |         printer_reset_interface(dev, false);
         |         ~~~~~~~~~~~~~~~~~~~~~~~      ^~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: 'printer_reset_interface' declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^                       ~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:981:32: error: too many arguments to function call, expected single argument 'dev', have 2 arguments
     981 |                 printer_reset_interface(dev, false);
         |                 ~~~~~~~~~~~~~~~~~~~~~~~      ^~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: 'printer_reset_interface' declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^                       ~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
>> drivers/usb/gadget/function/f_printer.c:984:19: error: no member named 'interface_gone' in 'struct printer_dev'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                            ~~~  ^
   9 errors generated.


vim +/dev +977 drivers/usb/gadget/function/f_printer.c

b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   969  
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   970  /* Change our operational Interface. */
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   971  static int set_interface(struct printer_dev *dev, unsigned number)
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   972  {
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   973  	int			result = 0;
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   974  	unsigned long		flags;
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   975  
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   976  	/* Free the current interface */
7a55f507c1cdb47 Ibrahim Zein          2026-12-26  @977  	printer_reset_interface(dev, false);
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   978  
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   979  	result = set_printer_interface(dev);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   980  	if (result) {
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   981  		printer_reset_interface(dev, false);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   982  	} else {
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   983  		WRITE_ONCE(dev->interface, number);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26  @984  		WRITE_ONCE(dev->interface_gone, false);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   985  
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   986  		/*
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   987  		 * The reset above disabled the endpoints, so the receive
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   988  		 * requests that were queued are back on rx_reqs and nothing
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   989  		 * has queued them again.  Do it here, or a reader that is
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   990  		 * waiting for data waits forever.
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   991  		 */
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   992  		spin_lock_irqsave(&dev->lock, flags);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   993  		setup_rx_reqs(dev);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   994  		spin_unlock_irqrestore(&dev->lock, flags);
7a55f507c1cdb47 Ibrahim Zein          2026-12-26   995  	}
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   996  
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   997  	if (!result)
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   998  		INFO(dev, "Using interface %x\n", number);
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03   999  
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03  1000  	return result;
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03  1001  }
b185f01a9ab7af5 Andrzej Pietrasiewicz 2015-03-03  1002  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
