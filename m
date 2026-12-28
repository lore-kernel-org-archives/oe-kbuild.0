Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455683;
	b=IIbTBCE/ybd7pn9DUvC2zuM2LyYic3OWq/WLMZlq+lIXKJaM+xhs2JBp18wcaWORHXfv
	 BBddkzShAqnrBAznRL4kjwzMpG177ePbTv7SLSyDFEfIWpKaTUY+74m0uNmHRL1O81p3R
	 9MAd2jzJreEzduVCdkkUN5tnjJP15svWa1vo3SoE88ezvniuwiy0jbR5lk38RM4ge7pwc
	 rlv/X3/f5S+gdJGCNJ3HkmaEHV7qM9gFPqs49dNZ7JvWX7ka8PWMPEXC5n+1UMbFCQhWf
	 IFReocRVmAR1C/0D8BNF5Orl6IawuqR4wh2BdNjo3vDin58XS5VXhG3ffFKHr0C4QCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ya9eXPjs5JNyQ/x0lXd9j+YoM3nWv0PePXE2EiCsa/s=;
	b=SoZL/7DMBzKLBlD6X1dAzoz8AaskFIez/NcnBxe9GzqSReKjNcyDBgaEj2BL/UHACi+1
	 sPDEEEo97QIS0B7tMgC6SFlAxGK8T3YiaMGo5fWOfWuz7kYZdj2H/raJcqvgcMEcZbST/
	 y/hbQljSYuEbp7pkJFMwrpGukShw8i26TaxMJsI3Of3uCCzDOpA/RExTxU96numcxiOrv
	 CGEVIQMO815jCY4sGGE9+wiJx1+h7PEHgoC65RWp5AGPrLXOXhWv3Ooy0dpfYX13GrgWM
	 bUfXBVwvjjwDgyDwdg/+Po8StEauSITgDvHNYRhH6cECbnslpiCmIB17fvhjix84Kzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RzPzwRso;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDF3606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 11:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RzPzwRso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798455683; x=1829991683;
  h=date:from:to:cc:subject:message-id;
  bh=ya9eXPjs5JNyQ/x0lXd9j+YoM3nWv0PePXE2EiCsa/s=;
  b=RzPzwRsoNXkIkhIpuair+r2dEd0ko/pJdP/eW0aT+yDkjLwkW66zWh+D
   D9uEmBsZQ95nI1YKesxHem27WauNdkRUg69tImkBxXyBWuaFQa/pp+jGr
   cCdMMluAawL9yRNElFOc5jZJxQcXHgyh2L2Sx121e1m0lRbRZt6luJmII
   KLjKYG8bRoi227m/lBXeRHPwdgPWUoedy/Mxj6EICzKjb6TDUBM8BtlJp
   uIrPOyFCTpziO8PudXMt1QhaBrMBvbplndG8tYuBAd1I7bRUZd1z5FEYP
   eNHb0lCcrqbFPOICJA3oiuWx86s4BSlAX9tYb3wtd2aV+CgZNhA9LwFVJ
   A==;
X-CSE-ConnectionGUID: dZzIyFOtSRCUXm1FQ+87sw==
X-CSE-MsgGUID: izaxd6qjSsG0FOhdZUNZsA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7398516"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7398516"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 03:01:22 -0800
X-CSE-ConnectionGUID: UtYBNX78Tz+AE3LN1rA++A==
X-CSE-MsgGUID: GTWxxxekTLq4Pn9rtvpyfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="18023646"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Dec 2026 03:01:20 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi8Te-000000003hn-13SF;
	Mon, 28 Dec 2026 11:01:18 +0000
Date: Mon, 28 Dec 2026 12:00:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/scsi/leapraid/leapraid_func.c:976:1-19:
 leapraid_hold_lock_get_sas_dev_from_tgt() asserts
 &adapter->dev_topo.sas_dev_lock is held but lacks
 __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
Message-ID: <20261228115505.Ap0ylG3X-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Dongdong Hao <doubled@leap-io-kernel.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
CC: Damien Le Moal <dlemoal@kernel.org>
CC: Hannes Reinecke <hare@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 5597088c9e79c94905367c580bb3ff21136b084a scsi: leapraid: Add new SCSI driver
date:   5 months ago
:::::: branch date: 4 days ago
:::::: commit date: 5 months ago
config: i386-randconfig-2104-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228115505.Ap0ylG3X-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228115505.Ap0ylG3X-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/leapraid/leapraid_func.c:976:1-19: leapraid_hold_lock_get_sas_dev_from_tgt() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1059:1-19: leapraid_hold_lock_get_sas_dev_by_addr_and_rphy() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1089:1-19: leapraid_hold_lock_get_sas_dev_by_addr() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1132:1-19: leapraid_hold_lock_get_sas_dev_by_hdl() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype

vim +976 drivers/scsi/leapraid/leapraid_func.c

5597088c9e79c94 Dongdong Hao 2026-08-04   971  
5597088c9e79c94 Dongdong Hao 2026-08-04   972  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_from_tgt(
5597088c9e79c94 Dongdong Hao 2026-08-04   973  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   974  		struct leapraid_starget_priv *tgt_priv)
5597088c9e79c94 Dongdong Hao 2026-08-04   975  {
5597088c9e79c94 Dongdong Hao 2026-08-04  @976  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04   977  	if (tgt_priv->sas_dev)
5597088c9e79c94 Dongdong Hao 2026-08-04   978  		leapraid_sdev_get(tgt_priv->sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04   979  
5597088c9e79c94 Dongdong Hao 2026-08-04   980  	return tgt_priv->sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   981  }
5597088c9e79c94 Dongdong Hao 2026-08-04   982  
5597088c9e79c94 Dongdong Hao 2026-08-04   983  struct leapraid_sas_dev *leapraid_get_sas_dev_from_tgt(
5597088c9e79c94 Dongdong Hao 2026-08-04   984  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   985  		struct leapraid_starget_priv *tgt_priv)
5597088c9e79c94 Dongdong Hao 2026-08-04   986  {
5597088c9e79c94 Dongdong Hao 2026-08-04   987  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   988  	unsigned long flags;
5597088c9e79c94 Dongdong Hao 2026-08-04   989  
5597088c9e79c94 Dongdong Hao 2026-08-04   990  	spin_lock_irqsave(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04   991  	sas_dev = leapraid_hold_lock_get_sas_dev_from_tgt(adapter, tgt_priv);
5597088c9e79c94 Dongdong Hao 2026-08-04   992  	spin_unlock_irqrestore(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04   993  	return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   994  }
5597088c9e79c94 Dongdong Hao 2026-08-04   995  
5597088c9e79c94 Dongdong Hao 2026-08-04   996  static struct leapraid_card_port *leapraid_get_port_by_id(
5597088c9e79c94 Dongdong Hao 2026-08-04   997  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   998  		u8 port_id, bool skip_dirty)
5597088c9e79c94 Dongdong Hao 2026-08-04   999  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1000  	struct leapraid_card_port *port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1001  	struct leapraid_card_port *dirty_port = NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1002  
5597088c9e79c94 Dongdong Hao 2026-08-04  1003  	if (!adapter->adapter_attr.enable_mp)
5597088c9e79c94 Dongdong Hao 2026-08-04  1004  		port_id = LEAPRAID_DISABLE_MP_PORT_ID;
5597088c9e79c94 Dongdong Hao 2026-08-04  1005  
5597088c9e79c94 Dongdong Hao 2026-08-04  1006  	list_for_each_entry(port, &adapter->dev_topo.card_port_list, list) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1007  		if (port->port_id != port_id)
5597088c9e79c94 Dongdong Hao 2026-08-04  1008  			continue;
5597088c9e79c94 Dongdong Hao 2026-08-04  1009  
5597088c9e79c94 Dongdong Hao 2026-08-04  1010  		if (!(port->flg & LEAPRAID_CARD_PORT_FLG_DIRTY))
5597088c9e79c94 Dongdong Hao 2026-08-04  1011  			return port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1012  
5597088c9e79c94 Dongdong Hao 2026-08-04  1013  		if (skip_dirty && !dirty_port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1014  			dirty_port = port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1015  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1016  
5597088c9e79c94 Dongdong Hao 2026-08-04  1017  	if (dirty_port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1018  		return dirty_port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1019  
5597088c9e79c94 Dongdong Hao 2026-08-04  1020  	if (unlikely(!adapter->adapter_attr.enable_mp)) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1021  		port = kzalloc_obj(*port, GFP_ATOMIC);
5597088c9e79c94 Dongdong Hao 2026-08-04  1022  		if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1023  			dev_warn(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  1024  				 "%s: Failed to alloc port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1025  			return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1026  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1027  
5597088c9e79c94 Dongdong Hao 2026-08-04  1028  		port->port_id = LEAPRAID_DISABLE_MP_PORT_ID;
5597088c9e79c94 Dongdong Hao 2026-08-04  1029  		list_add_tail(&port->list, &adapter->dev_topo.card_port_list);
5597088c9e79c94 Dongdong Hao 2026-08-04  1030  		return port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1031  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1032  
5597088c9e79c94 Dongdong Hao 2026-08-04  1033  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1034  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1035  
5597088c9e79c94 Dongdong Hao 2026-08-04  1036  struct leapraid_vphy *leapraid_get_vphy_by_phy(struct leapraid_card_port *port,
5597088c9e79c94 Dongdong Hao 2026-08-04  1037  					       u32 phy_seq_num)
5597088c9e79c94 Dongdong Hao 2026-08-04  1038  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1039  	struct leapraid_vphy *vphy;
5597088c9e79c94 Dongdong Hao 2026-08-04  1040  
5597088c9e79c94 Dongdong Hao 2026-08-04  1041  	if (!port || !port->vphys_mask)
5597088c9e79c94 Dongdong Hao 2026-08-04  1042  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1043  
5597088c9e79c94 Dongdong Hao 2026-08-04  1044  	list_for_each_entry(vphy, &port->vphys_list, list) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1045  		if (vphy->phy_mask & BIT(phy_seq_num))
5597088c9e79c94 Dongdong Hao 2026-08-04  1046  			return vphy;
5597088c9e79c94 Dongdong Hao 2026-08-04  1047  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1048  
5597088c9e79c94 Dongdong Hao 2026-08-04  1049  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1050  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1051  
5597088c9e79c94 Dongdong Hao 2026-08-04  1052  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr_and_rphy(
5597088c9e79c94 Dongdong Hao 2026-08-04  1053  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1054  		u64 sas_address,
5597088c9e79c94 Dongdong Hao 2026-08-04  1055  		struct sas_rphy *rphy)
5597088c9e79c94 Dongdong Hao 2026-08-04  1056  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1057  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1058  
5597088c9e79c94 Dongdong Hao 2026-08-04 @1059  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1060  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1061  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1062  		    sas_dev->rphy == rphy) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1063  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1064  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1065  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1066  
5597088c9e79c94 Dongdong Hao 2026-08-04  1067  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1068  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1069  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1070  		    sas_dev->rphy == rphy) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1071  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1072  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1073  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1074  
5597088c9e79c94 Dongdong Hao 2026-08-04  1075  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1076  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1077  
5597088c9e79c94 Dongdong Hao 2026-08-04  1078  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr(
5597088c9e79c94 Dongdong Hao 2026-08-04  1079  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1080  		u64 sas_address, struct leapraid_card_port *port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1081  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1082  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1083  
5597088c9e79c94 Dongdong Hao 2026-08-04  1084  	if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1085  		dev_warn(&adapter->pdev->dev, "%s: Invalid port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1086  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1087  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1088  
5597088c9e79c94 Dongdong Hao 2026-08-04 @1089  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1090  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1091  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1092  		    sas_dev->card_port == port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1093  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1094  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1095  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1096  
5597088c9e79c94 Dongdong Hao 2026-08-04  1097  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1098  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1099  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1100  		    sas_dev->card_port == port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1101  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1102  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1103  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1104  
5597088c9e79c94 Dongdong Hao 2026-08-04  1105  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1106  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1107  
5597088c9e79c94 Dongdong Hao 2026-08-04  1108  struct leapraid_sas_dev *leapraid_get_sas_dev_by_addr(
5597088c9e79c94 Dongdong Hao 2026-08-04  1109  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1110  		u64 sas_address, struct leapraid_card_port *port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1111  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1112  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1113  	unsigned long flags;
5597088c9e79c94 Dongdong Hao 2026-08-04  1114  
5597088c9e79c94 Dongdong Hao 2026-08-04  1115  	if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1116  		dev_warn(&adapter->pdev->dev, "%s: Invalid port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1117  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1118  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1119  
5597088c9e79c94 Dongdong Hao 2026-08-04  1120  	spin_lock_irqsave(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04  1121  	sas_dev = leapraid_hold_lock_get_sas_dev_by_addr(adapter, sas_address,
5597088c9e79c94 Dongdong Hao 2026-08-04  1122  							 port);
5597088c9e79c94 Dongdong Hao 2026-08-04  1123  	spin_unlock_irqrestore(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04  1124  	return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1125  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1126  
5597088c9e79c94 Dongdong Hao 2026-08-04  1127  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_hdl(
5597088c9e79c94 Dongdong Hao 2026-08-04  1128  		struct leapraid_adapter *adapter, u16 hdl)
5597088c9e79c94 Dongdong Hao 2026-08-04  1129  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1130  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1131  
5597088c9e79c94 Dongdong Hao 2026-08-04 @1132  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1133  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1134  		if (sas_dev->hdl == hdl) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1135  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1136  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1137  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1138  
5597088c9e79c94 Dongdong Hao 2026-08-04  1139  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1140  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1141  		if (sas_dev->hdl == hdl) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1142  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1143  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1144  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1145  
5597088c9e79c94 Dongdong Hao 2026-08-04  1146  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1147  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1148  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
