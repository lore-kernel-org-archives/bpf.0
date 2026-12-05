Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464566;
	b=mYTuam72qUW3fOCP/c8ctQEfDggOPkD9KxzmfjW26eO1jOtI1Kg8jqwLcD6qRd7dTXR+
	 jdPb/1vig6QsjXLsGS0rlYJTxQRPQOua0kzu6AYRIzueKHJuGcgXUfJuF/zOW8EoXnX2I
	 gd9JP+9AcsbaXUOmyF/gp5j05t51PkJsXqWPwlRprfzIrSR2+DNN6pa6ezT6hexmYZ83B
	 MAku/ld3n4E9C49gkY6nRpRyg5KyxNBT11GhtlQBkJN0F7ycNm+hkWOGJbYILyQoksWwD
	 8ggl6XKW7pu6Aml56V2kAJ/n7JK4RjwzdNKY364AUM/ITvbwXuEduYwc3RwnstdBP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wV44nXhtGPgD4oHOOYEHr/Qqb3kZPUCGyMFjCuFYSQ4=;
	b=ntxDxmu6QPgx2aWFagPO+la4r866GJwiRsBA5TxPxjEYW/QWYJ2Fht6sYg2j1c1srpDa
	 NWzHcz4ywahJjCxsHdSxdZPAGDHm7Jem9VC5NrazJI7X6gSL0XMeEZnIzFOMEPKBD3HaK
	 1guEsbXHaZK1ggeVNrjoVPJR0ZTR3jvnMj8HfwPquRvs6GnoU+qvzqzXvKzs1K+/H4bzD
	 7/OydMIdntDV/cgWqh/H2toXEc6EAfeu+WqfgIfiBU5i7NIufMuAzK9cwFNxh67dypOrV
	 RZguHOVHdsgV6C256at9T8ypm6zLJ0nrCBH6GaxiiE93dA5KKJwSHR3bzcqqcILAmNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IqE3vtQY;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7F060A2621
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7F060A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IqE3vtQY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464566; x=1828000566;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wV44nXhtGPgD4oHOOYEHr/Qqb3kZPUCGyMFjCuFYSQ4=;
  b=IqE3vtQY9zYkoxfZaPkR/jmK1CvHUU4OSoXWCNEuoucS2aY7GLsnPBSI
   +N5XUz0iKBL1ISSC6Dtk44FLw3NP4kysc1gOkGz2WTH0WdwaTuWUIEO8p
   yrZJ4iVIDWvbZkaBZU2w5CF6iaJEuSk1h2pVR5hKXxT6ltYRA1s/2RNyy
   I0CSJktplTZ2+O9UMlWIZATbHSpKQWSZPmSEuDbMck6zmLJJguFzaYvI8
   uHy9BHZ6jhy6ZGXOjmqep8KGUZNkm2ygsyne31v2SZU6zqOCWy+ulG9kI
   g2TENDZjk5g8j7ev6VKYshPhhtIkKqpLBk6lNTSHQbMw7DMlpzNonWrIW
   A==;
X-CSE-ConnectionGUID: gfqTrmu/SsOgZqqJKB1sZg==
X-CSE-MsgGUID: ceh9TxSbQAaYefIdiNATwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442179"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442179"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:05 -0800
X-CSE-ConnectionGUID: qjnSrIqwQpS0U50HqtrzRQ==
X-CSE-MsgGUID: wx6FKQmdQuCJ9o3iom5kaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292177"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m24-0H62;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:14 +0800
From: kernel test robot <lkp@intel.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>, Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
Message-ID: <20261205022615.mCaIxAaM-lkp@intel.com>
References: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]
[also build test ERROR on linux-review/Xu-Kuohai/bpf-Invalidate-freed-prog-pack-memory-without-holding-pack_mutex/20261203-140921 next-20261203]
[cannot apply to bpf/master tip/x86/core linus/master v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-CPUs-that-have-executed-a-BPF-program/20261204-144401
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF program
config: m68k-m5208evb_defconfig (https://download.01.org/0day-ci/archive/20261205/20261205022615.mCaIxAaM-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205022615.mCaIxAaM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205022615.mCaIxAaM-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: drivers/net/ethernet/freescale/fec_main.o: in function `fec_enet_rx_queue_xdp':
>> fec_main.c:(.text+0x50a6): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: fec_main.c:(.text+0x50b2): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: fec_main.c:(.text+0x4e60): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: fec_main.c:(.text+0x517c): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/dev.o: in function `bpf_prog_run_generic_xdp':
>> dev.c:(.text+0xd960): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: dev.c:(.text+0xd96c): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: dev.c:(.text+0xd77c): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: dev.c:(.text+0xda9a): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/packet/af_packet.o: in function `bpf_prog_run_pin_on_cpu':
>> af_packet.c:(.text+0x418): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: af_packet.c:(.text+0x424): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: af_packet.c:(.text+0x30c): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: af_packet.c:(.text+0x40e): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: kernel/seccomp.o: in function `seccomp_run_filters':
>> seccomp.c:(.text+0x11a0): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: seccomp.c:(.text+0x11b8): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: seccomp.c:(.text+0x10f8): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: seccomp.c:(.text+0x12a2): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: io_uring/bpf_filter.o: in function `__io_uring_run_bpf_filters':
>> bpf_filter.c:(.text+0x4f4): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: bpf_filter.c:(.text+0x502): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: bpf_filter.c:(.text+0x45a): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/flow_dissector.o: in function `bpf_prog_run_pin_on_cpu':
>> flow_dissector.c:(.text+0x3d8): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: flow_dissector.c:(.text+0x3e4): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: flow_dissector.c:(.text+0x2cc): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: flow_dissector.c:(.text+0x3ce): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/filter.o: in function `__bpf_prog_run_save_cb':
>> filter.c:(.text+0x80a8): undefined reference to `bpf_prog_ran'
>> m68k-linux-ld: filter.c:(.text+0x80b2): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: net/core/filter.o: in function `bpf_run_sk_reuseport':
   filter.c:(.text+0x1952c): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: filter.c:(.text+0x19536): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: net/core/filter.o: in function `__bpf_prog_run_save_cb':
   filter.c:(.text+0x8060): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: filter.c:(.text+0x81a0): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/filter.o: in function `bpf_run_sk_reuseport':
   filter.c:(.text+0x194fe): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: filter.c:(.text+0x195b8): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/sock_reuseport.o: in function `__bpf_prog_run_save_cb':
   sock_reuseport.c:(.text+0x2e8): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: sock_reuseport.c:(.text+0x2f2): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: sock_reuseport.c:(.text+0x2a0): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: sock_reuseport.c:(.text+0x3e0): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/core/ptp_classifier.o: in function `ptp_classify_raw':
   ptp_classifier.c:(.text+0xc0): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: ptp_classifier.c:(.text+0xce): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: ptp_classifier.c:(.text+0xac): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: ptp_classifier.c:(.text+0x168): undefined reference to `bpf_pred_flush_enabled'
   m68k-linux-ld: net/ipv4/inet_hashtables.o: in function `bpf_sk_lookup_run_v4':
   inet_hashtables.c:(.text+0x240): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: inet_hashtables.c:(.text+0x24e): undefined reference to `bpf_prog_ran'
   m68k-linux-ld: inet_hashtables.c:(.text+0x190): undefined reference to `bpf_pred_flush_enabled'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
