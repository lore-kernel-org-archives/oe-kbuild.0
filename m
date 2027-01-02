Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887372;
	b=tPGD746FhWexBzDW6RMZHYhccYDqe+/uuArp5NjVKWvzCurii6BekJoq+ZlPowzqS820
	 zkiDwBvRN8gQ8mEdlR2SVU6vp6TP3Dca1e9Z1vUd3W3IFUFuIfzLb3rnNLh4o5D+EYO+3
	 LtEQBb0k4a8Am5aQja7EgG7zluxSijt7bcw/hVe2TIg++zsQmVGFQD8w4R47lR6YeabIM
	 buzv93bsPpBSixNqxyJROqyUFzpXE2i3T1gBfwIqjwKpDsZtZPTPPP/3ZtUDRbzSwuFvM
	 iUcnCJn3A2RXRS7E+5qFOPjkK4DMw3GiE1sMy4wdp3z1Ui/eAY4sku4ypBAA8wDWOpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4ho5Hf2xqp5noYFjqSSjVm5U9XkU23HmEXLovgsH3D8=;
	b=Twan1TEHGph3cLQYrRypJiDPtrCG5j7nypT9irtw1MFQmK1TNSK7BvHSh9dkIC8hRIlX
	 EcZ48At6zhqWM1GyQslSU4Fp0QutOx8DyshurGMN/g4Z/Pwqz5ZZHG8VltID75KL/BObn
	 vnyOoQZxWZlOHazrc6+Jr9S107Yf6SQSuerL4EiUhULdTN+DsWZjlJRoCYB5Ysh3XqMbV
	 cr2lGetMZnx7qDeTtTcI0nalkM+Yqqdx7ZckjbOCF1uRvPlgzNn9DI1BV8q5p6jnEKnR2
	 ktw8gBPeuxBoBUDh+OuP2E6Nr2kk7Q3YuaPZftwvDfzMqd15jPf1wZRe3YP8C9cu3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MmqkVs2p;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE57606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MmqkVs2p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798887371; x=1830423371;
  h=date:from:to:cc:subject:message-id;
  bh=4ho5Hf2xqp5noYFjqSSjVm5U9XkU23HmEXLovgsH3D8=;
  b=MmqkVs2psBOAYtPfqTfSQniln8eZUjU50MGRk6ZmKjqVcDh08KaEF0cP
   bjlQWtiFg41cgOA39UsUG3SUbiBy/Ej0ZMG+2/pZ6ECeJ0h4E3tDZGJHr
   sYXuUvADBuT/D4+u/h+DVcHxw8ZNHghQ0CLs9biX1gQNq1cuIbZ9tBehh
   rZo1nhrQvosUmCj3Syc+c5qVOwuzzVl8vj8Pfw2iY1f/bCUao4As7w63S
   RXanS3dzLuB2Hz9ke9ZXRudoblzUoXIQ5T6T+yHcQxzJu+BEN3m8DPTBt
   ZClK+oq78Nl9vIwaT0N8dWxNAHZQMWl5+nYpsTiJcLiCF1Vm0Fc2Q8jgX
   A==;
X-CSE-ConnectionGUID: 8r9dJbojSl6581fiSVgJVQ==
X-CSE-MsgGUID: CSgfidmdS9u1X6M6MnwzLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7642030"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7642030"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:56:09 -0800
X-CSE-ConnectionGUID: 3nFDTzMGQSGrtg2LN6yv7Q==
X-CSE-MsgGUID: 3KR/N+ihRJipxQ0XfBydsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21061738"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Jan 2027 02:56:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwmM-000000001FD-2u8I;
	Sat, 02 Jan 2027 10:56:06 +0000
Date: Sat, 02 Jan 2027 11:55:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [bvanassche:thread-safety 401/612]
 arch/x86/kvm/i8259.c:242:1-20: kvm_pic_read_irq() asserts
 &kvm->arch.vpic->pics[0].pics_state->lock is held but lacks
 __must_hold(&kvm->arch.vpic->pics[0].pics_state->lock) or
 __must_hold_shared(&kvm->arch.vpic->pics[0].pics_state->lock); check
 prototype
Message-ID: <20270102114754.mkB4rZ6Z-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: ecbd36be3d66123fda85a8919a4e075a4f51abf4 [401/612] KVM: Add lock context annotations
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: x86_64-randconfig-r2103-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102114754.mkB4rZ6Z-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102114754.mkB4rZ6Z-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/x86/kvm/i8259.c:242:1-20: kvm_pic_read_irq() asserts &kvm->arch.vpic->pics[0].pics_state->lock is held but lacks __must_hold(&kvm->arch.vpic->pics[0].pics_state->lock) or __must_hold_shared(&kvm->arch.vpic->pics[0].pics_state->lock); check prototype
>> arch/x86/kvm/i8259.c:243:1-20: kvm_pic_read_irq() asserts &kvm->arch.vpic->pics[1].pics_state->lock is held but lacks __must_hold(&kvm->arch.vpic->pics[1].pics_state->lock) or __must_hold_shared(&kvm->arch.vpic->pics[1].pics_state->lock); check prototype

vim +242 arch/x86/kvm/i8259.c

85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  233  
f52447261bc8c2 arch/x86/kvm/i8259.c Marcelo Tosatti   2008-07-26  234  int kvm_pic_read_irq(struct kvm *kvm)
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  235  {
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  236  	int irq, irq2, intno;
90bca0529e1bc9 arch/x86/kvm/i8259.c David Hildenbrand 2017-04-07  237  	struct kvm_pic *s = kvm->arch.vpic;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  238  
f3200d00ea42e4 arch/x86/kvm/i8259.c Gleb Natapov      2012-12-10  239  	s->output = 0;
f3200d00ea42e4 arch/x86/kvm/i8259.c Gleb Natapov      2012-12-10  240  
50a085bdd48af0 arch/x86/kvm/i8259.c Jan Kiszka        2010-02-24  241  	pic_lock(s);
ecbd36be3d6612 arch/x86/kvm/i8259.c Bart Van Assche   2026-01-21 @242  	lockdep_assert_held(&kvm->arch.vpic->pics[0].pics_state->lock);
ecbd36be3d6612 arch/x86/kvm/i8259.c Bart Van Assche   2026-01-21  243  	lockdep_assert_held(&kvm->arch.vpic->pics[1].pics_state->lock);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  244  	irq = pic_get_irq(&s->pics[0]);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  245  	if (irq >= 0) {
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  246  		pic_intack(&s->pics[0], irq);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  247  		if (irq == 2) {
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  248  			irq2 = pic_get_irq(&s->pics[1]);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  249  			if (irq2 >= 0)
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  250  				pic_intack(&s->pics[1], irq2);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  251  			else
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  252  				/*
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  253  				 * spurious IRQ on slave controller
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  254  				 */
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  255  				irq2 = 7;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  256  			intno = s->pics[1].irq_base + irq2;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  257  		} else
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  258  			intno = s->pics[0].irq_base + irq;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  259  	} else {
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  260  		/*
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  261  		 * spurious IRQ on host controller
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  262  		 */
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  263  		irq = 7;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  264  		intno = s->pics[0].irq_base + irq;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  265  	}
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  266  	pic_update_irq(s);
50a085bdd48af0 arch/x86/kvm/i8259.c Jan Kiszka        2010-02-24  267  	pic_unlock(s);
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  268  
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  269  	return intno;
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  270  }
85f455f7ddbed4 drivers/kvm/i8259.c  Eddie Dong        2007-07-06  271  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
