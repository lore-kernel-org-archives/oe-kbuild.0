Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267284;
	b=PeMSHCbiQmJDEPDudwDubH0LmsDJDWk04vh4F05I8O6my4p9XLp4ytOMJQaZPUcslQ2s
	 wk9PZc6/KMikdEtkodNEQObrXiU/gTL/vkXVWrrhdqsdVcEpma+QyCwqak3LmWxi0Uy1m
	 TojuFFwn+NczjBZiBlSeGyEQ6vx19DnuWsHgWjHFhHvKnZr3oeeYWBDQvyl1CqW+KvpRn
	 nL8xJb39lG5GbGsJpPYiyXU48P+yl4tCQgwC1zMs0Yk2m/QKeuc5JfiPjPOi2vS0NEkrt
	 sll+VprLjJRMEVa+qXb95ZsfkV+juDvMO/Cx+IK6/biddaKSf9v9BRTtTpSeqBtiQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=IAY2vsg6BGril0yKicANd71bX1kxqtXmmmn3TjhOZKk=;
	b=d6sefQr1FFperABgl0EwBPF0E+CBcrvj4biPHkUtTLZHDa54qnzIA9N/563sQhJ+do+E
	 MSXtlNn6Idi7apUfucZFLpa/s4HUUJmtHmcFJo2hN3VMVR17juXjT72rAc30rtMzKnx/t
	 rB7Nsl0QX+Jm6vVRctsbRP9IkzQdvmpIv1X8sWoSANGenLApJWcljBXodcclOfAS+OB72
	 NJv/OyT6mt64hzdy1xng1t34evuEISDdtQRtWf/vQ87AzSrJrDxaE0WsGnn5bvucdmSAF
	 4xUxY/YHmPlrfYBDId3MBwe3/KKhiy9+lsKgAys5+K6p0mmDPobG0+mDLy0Jcg0dFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EXbGIzK+;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EC1606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 16:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EXbGIzK+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797267284; x=1828803284;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=IAY2vsg6BGril0yKicANd71bX1kxqtXmmmn3TjhOZKk=;
  b=EXbGIzK+asQjIk4upuld4CxKJSY859uGrcwptyqxoQjByX36NfvQbI4H
   g0yJ/Y+7xWK4LMH0ZqgJrSNefjx4TIfShsL6omnrnjFG3g+eShWpecL41
   PratNoKiOo9n/gcQEKXem+KFi9YXTQcWjlJP9PeLTPagJkiFkUofxBGNx
   sFOZiXBbrwbJTMdSV3xF0GJ/SywdOorbeBGNTf6X5cIg/iyNUmmmDyPsB
   Nbke9rPsiJFaR23kbb5sIz2C7jNYb30lQA6dPQPaCzDzV9CvxIRZCogWG
   IVbPi29QqDaTzNfKPUN27Kw5Ks/iSFk1AbOiSGvp9cTpTcKfwmwguvR5w
   w==;
X-CSE-ConnectionGUID: lP6UYDWNRjetbBJrtswTXw==
X-CSE-MsgGUID: I50U9y0nRki5JbizH7A5gQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6219717"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6219717"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:54:44 -0800
X-CSE-ConnectionGUID: j2vVMYzySY2SSIbY91K9ZQ==
X-CSE-MsgGUID: Q4Bp+vKTQp2TlrqgHri9lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16631548"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 14 Dec 2026 08:54:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd9Jw-00000000HEd-0WtY;
	Mon, 14 Dec 2026 16:54:40 +0000
Date: Tue, 15 Dec 2026 00:53:41 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver to
 handle enabling tail tagging
Message-ID: <20261215004105.X5hn4HSf-lkp@intel.com>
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
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261211024928.12686-6-Tristram.Ha@microchip.com>
References: <20261211024928.12686-6-Tristram.Ha@microchip.com>
TO: Tristram.Ha@microchip.com
TO: Woojung Huh <woojung.huh@microchip.com>
TO: Dipinder Chhabra <dipinder_chhabra@dell.com>
TO: Andrew Lunn <andrew@lunn.ch>
TO: Vladimir Oltean <olteanv@gmail.com>
CC: Eric Dumazet <edumazet@kernel.org>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>
CC: UNGLinuxDriver@microchip.com
CC: netdev@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: devicetree@vger.kernel.org
CC: Tristram Ha <tristram.ha@microchip.com>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Tristram-Ha-microchip-com/dt-bindings-net-dsa-add-Microchip-KSZ-IBA-transport/20261210-184918
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211024928.12686-6-Tristram.Ha%40microchip.com
patch subject: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver to handle enabling tail tagging
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215004105.X5hn4HSf-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215004105.X5hn4HSf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215004105.X5hn4HSf-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/dsa/microchip/ksz_iba.c:201:5: warning: no previous prototype for function 'ksz_iba_encode' [-Wmissing-prototypes]
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:201:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:218:5: warning: no previous prototype for function 'ksz_iba_decode' [-Wmissing-prototypes]
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:218:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:234:5: warning: no previous prototype for function 'ksz_iba_command' [-Wmissing-prototypes]
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:234:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:242:14: warning: no previous prototype for function 'ksz_iba_attempts' [-Wmissing-prototypes]
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         |              ^
   drivers/net/dsa/microchip/ksz_iba.c:242:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:249:5: warning: no previous prototype for function 'ksz_iba_validate_control' [-Wmissing-prototypes]
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:249:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:262:14: warning: no previous prototype for function 'ksz_iba_transfer_attempts' [-Wmissing-prototypes]
     262 | unsigned int ksz_iba_transfer_attempts(unsigned int operation,
         |              ^
   drivers/net/dsa/microchip/ksz_iba.c:262:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     262 | unsigned int ksz_iba_transfer_attempts(unsigned int operation,
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:306:6: warning: no previous prototype for function 'ksz_iba_tail_tag_transition' [-Wmissing-prototypes]
     306 | bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
         |      ^
   drivers/net/dsa/microchip/ksz_iba.c:306:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     306 | bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:483:6: warning: no previous prototype for function 'ksz_iba_response_matches' [-Wmissing-prototypes]
     483 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         |      ^
   drivers/net/dsa/microchip/ksz_iba.c:483:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     483 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         | ^
         | static 
   drivers/net/dsa/microchip/ksz_iba.c:793:6: warning: no previous prototype for function 'ksz_iba_supplier_unbinding' [-Wmissing-prototypes]
     793 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         |      ^
   drivers/net/dsa/microchip/ksz_iba.c:793:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     793 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         | ^
         | static 
   9 warnings generated.


vim +/ksz_iba_transfer_attempts +262 drivers/net/dsa/microchip/ksz_iba.c

af76d0938e2fb8e Tristram Ha 2026-12-10  247  
af76d0938e2fb8e Tristram Ha 2026-12-10  248  VISIBLE_IF_KUNIT
af76d0938e2fb8e Tristram Ha 2026-12-10 @249  int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
af76d0938e2fb8e Tristram Ha 2026-12-10  250  {
af76d0938e2fb8e Tristram Ha 2026-12-10  251  	if (!(control & SW_IBA_ENABLE))
af76d0938e2fb8e Tristram Ha 2026-12-10  252  		return -ENODEV;
af76d0938e2fb8e Tristram Ha 2026-12-10  253  
af76d0938e2fb8e Tristram Ha 2026-12-10  254  	if (((control >> SW_IBA_PORT_S) & SW_IBA_PORT_M) != cpu_port)
af76d0938e2fb8e Tristram Ha 2026-12-10  255  		return -EINVAL;
af76d0938e2fb8e Tristram Ha 2026-12-10  256  
af76d0938e2fb8e Tristram Ha 2026-12-10  257  	return 0;
af76d0938e2fb8e Tristram Ha 2026-12-10  258  }
af76d0938e2fb8e Tristram Ha 2026-12-10  259  EXPORT_SYMBOL_IF_KUNIT(ksz_iba_validate_control);
af76d0938e2fb8e Tristram Ha 2026-12-10  260  
790c6a3292cce81 Tristram Ha 2026-12-10  261  VISIBLE_IF_KUNIT
790c6a3292cce81 Tristram Ha 2026-12-10 @262  unsigned int ksz_iba_transfer_attempts(unsigned int operation,
790c6a3292cce81 Tristram Ha 2026-12-10  263  				       bool tail_tag_transition)
790c6a3292cce81 Tristram Ha 2026-12-10  264  {
790c6a3292cce81 Tristram Ha 2026-12-10  265  	return tail_tag_transition ? 2 : ksz_iba_attempts(operation);
790c6a3292cce81 Tristram Ha 2026-12-10  266  }
790c6a3292cce81 Tristram Ha 2026-12-10  267  EXPORT_SYMBOL_IF_KUNIT(ksz_iba_transfer_attempts);
790c6a3292cce81 Tristram Ha 2026-12-10  268  
af76d0938e2fb8e Tristram Ha 2026-12-10  269  static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
af76d0938e2fb8e Tristram Ha 2026-12-10  270  				       u32 value, u8 sequence,
af76d0938e2fb8e Tristram Ha 2026-12-10  271  				       const u8 source[ETH_ALEN])
af76d0938e2fb8e Tristram Ha 2026-12-10  272  {
af76d0938e2fb8e Tristram Ha 2026-12-10  273  	struct sk_buff *skb;
af76d0938e2fb8e Tristram Ha 2026-12-10  274  	u8 *frame;
af76d0938e2fb8e Tristram Ha 2026-12-10  275  
af76d0938e2fb8e Tristram Ha 2026-12-10  276  	skb = alloc_skb(LL_RESERVED_SPACE(iba->conduit) +
af76d0938e2fb8e Tristram Ha 2026-12-10  277  			KSZ_IBA_FRAME_LENGTH + KSZ_IBA_TAIL_TAG_LENGTH,
af76d0938e2fb8e Tristram Ha 2026-12-10  278  			GFP_KERNEL);
af76d0938e2fb8e Tristram Ha 2026-12-10  279  	if (!skb)
af76d0938e2fb8e Tristram Ha 2026-12-10  280  		return NULL;
af76d0938e2fb8e Tristram Ha 2026-12-10  281  
af76d0938e2fb8e Tristram Ha 2026-12-10  282  	skb_reserve(skb, LL_RESERVED_SPACE(iba->conduit));
af76d0938e2fb8e Tristram Ha 2026-12-10  283  	frame = skb_put_zero(skb, KSZ_IBA_FRAME_LENGTH);
af76d0938e2fb8e Tristram Ha 2026-12-10  284  	ether_addr_copy(frame, iba->destination);
af76d0938e2fb8e Tristram Ha 2026-12-10  285  	ether_addr_copy(frame + ETH_ALEN, source);
af76d0938e2fb8e Tristram Ha 2026-12-10  286  	put_unaligned_be16(KSZ_IBA_ETHERTYPE, frame + 12);
af76d0938e2fb8e Tristram Ha 2026-12-10  287  	frame[KSZ_IBA_MODE_OFFSET] = KSZ_IBA_MODE;
af76d0938e2fb8e Tristram Ha 2026-12-10  288  	frame[KSZ_IBA_SEQUENCE_OFFSET] = sequence;
af76d0938e2fb8e Tristram Ha 2026-12-10  289  	put_unaligned_be16(KSZ_IBA_LENGTH, frame + KSZ_IBA_LENGTH_OFFSET);
af76d0938e2fb8e Tristram Ha 2026-12-10  290  	put_unaligned_be16(KSZ_IBA_FORMAT, frame + KSZ_IBA_FORMAT_OFFSET);
af76d0938e2fb8e Tristram Ha 2026-12-10  291  	put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
af76d0938e2fb8e Tristram Ha 2026-12-10  292  	put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
af76d0938e2fb8e Tristram Ha 2026-12-10  293  	put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
af76d0938e2fb8e Tristram Ha 2026-12-10  294  	if (iba->tail_tagging)
af76d0938e2fb8e Tristram Ha 2026-12-10  295  		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
af76d0938e2fb8e Tristram Ha 2026-12-10  296  				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
af76d0938e2fb8e Tristram Ha 2026-12-10  297  
af76d0938e2fb8e Tristram Ha 2026-12-10  298  	skb->dev = iba->conduit;
af76d0938e2fb8e Tristram Ha 2026-12-10  299  	skb->protocol = htons(KSZ_IBA_ETHERTYPE);
af76d0938e2fb8e Tristram Ha 2026-12-10  300  	skb_reset_mac_header(skb);
af76d0938e2fb8e Tristram Ha 2026-12-10  301  	skb_set_network_header(skb, ETH_HLEN);
af76d0938e2fb8e Tristram Ha 2026-12-10  302  	return skb;
af76d0938e2fb8e Tristram Ha 2026-12-10  303  }
af76d0938e2fb8e Tristram Ha 2026-12-10  304  
790c6a3292cce81 Tristram Ha 2026-12-10  305  VISIBLE_IF_KUNIT
790c6a3292cce81 Tristram Ha 2026-12-10 @306  bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
790c6a3292cce81 Tristram Ha 2026-12-10  307  				 u32 reg, u32 value, u32 cpu_port_ctrl,
790c6a3292cce81 Tristram Ha 2026-12-10  308  				 bool *enabled)
790c6a3292cce81 Tristram Ha 2026-12-10  309  {
790c6a3292cce81 Tristram Ha 2026-12-10  310  	if (operation != KSZ_IBA_CMD_WRITE || width != 8)
790c6a3292cce81 Tristram Ha 2026-12-10  311  		return false;
790c6a3292cce81 Tristram Ha 2026-12-10  312  
790c6a3292cce81 Tristram Ha 2026-12-10  313  	if (reg != cpu_port_ctrl)
790c6a3292cce81 Tristram Ha 2026-12-10  314  		return false;
790c6a3292cce81 Tristram Ha 2026-12-10  315  
790c6a3292cce81 Tristram Ha 2026-12-10  316  	*enabled = value & PORT_TAIL_TAG_ENABLE;
790c6a3292cce81 Tristram Ha 2026-12-10  317  	return true;
790c6a3292cce81 Tristram Ha 2026-12-10  318  }
790c6a3292cce81 Tristram Ha 2026-12-10  319  EXPORT_SYMBOL_IF_KUNIT(ksz_iba_tail_tag_transition);
790c6a3292cce81 Tristram Ha 2026-12-10  320  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
