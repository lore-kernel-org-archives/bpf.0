Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019565;
	b=DYr4jr95exHPCUjAitqFZ1UzcZ+VdWcMhLAX1cTLpuBhrYJu76zJhAM20IutiwiWFbF2
	 OG1YYUb10wFgcblO+SXTk99iq+FFOkvJ7qlmFdMMVCtrgxsdKyImOiBcdgLmqwDKyRots
	 1OfIJSrl3IYdturQrdtmTBRbURcsVk5xNmzbtGhnlT6HN+DZfk0Z4rAMboAJbLYegybd9
	 fG9utND1nBB09NmXM2+AajQwhcZpdz1vY3lbucEjo16kNvCZwG4rlSvXgk2/wAHrhe714
	 68tHjtRgrPJaouXiBGfAsZmm0/G46LpR+3mCLxNwvxzjR33vLSqeTkitYoYi/lwrylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+wvzpmoBnsS/pXLV37cot6PTurFYksB4+uDam2AwJRQ=;
	b=A2vq1hoFo12Psy4146viVu5vXRWBZtBERfMkzH0RUjCMm+RNaPnL3opEQ/HGaTMmF7iG
	 /6dyHi7gOPzu9H2Q/4Sfaplb1T4DxDcl9mgU9VJ7xZVQKxtw460XhH5GrcGpQ3bVUveUZ
	 zwyPviJazIDeaDEW3i5VS/1K8dWKl0JSEsX7M5j2cdOpiez37bkkRvwV5OSRHU74A8KOZ
	 W0wE1xUDcWTrp7Oummm7ZzshKGt24BpyJNeYzxLjE2xmebrDuyYcPcupVWNQJMjRviI6T
	 yobUT+9+XV9vliXVz9R41IB17bthR2kjdaFEX5JYu4YPBCvY7iwFRJMJoShJZ/9t5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gu9CnkJ3;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088F6606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gu9CnkJ3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797019564; x=1828555564;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+wvzpmoBnsS/pXLV37cot6PTurFYksB4+uDam2AwJRQ=;
  b=gu9CnkJ3ypv5bTbA5lQgKuZw4czylZ8ZC6W9soRreARwFYIp/zMl9QQ2
   dkJ7cRJ9ZEOg2/wP75ZPUJ0fI6gWWn0wLyYbQgHSgqEQjKgVkiHD2vOrw
   0GF16EW5fqR4HucLYw4u0XSiGuiHHGzPIiyd6mHmHhZ7Mi+xIgwc8GYVE
   cn+QcRqmStSf5X8pAarJXDS27s2FKWVmcT7kVRTTMrAYTTGN+YAfAecRR
   VcnvQGp3g1WNiWXYqUPnWtZwrPICcIAPs2mF60aqJNERi3FLCLasbSQTz
   O1M8k6wV8KA8CqsjFPdPNn7JWxg0WZWX8z0oQVmz6/sMP5MoUlOCNqAcD
   g==;
X-CSE-ConnectionGUID: eqp+nSl4TGSXktNK1bxw7Q==
X-CSE-MsgGUID: EEqQ/ndDQDquZZQbjyFpMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5934441"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5934441"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:06:03 -0800
X-CSE-ConnectionGUID: 0OQIDplRSeizIVj+8leFIA==
X-CSE-MsgGUID: NpPtV/BOTlmTcnfwTCkvxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15751395"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 12:05:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc6sM-00000000B6R-1hWr;
	Fri, 11 Dec 2026 20:05:54 +0000
Date: Sat, 12 Dec 2026 04:05:21 +0800
From: kernel test robot <lkp@intel.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Message-ID: <20261212035416.pFDJhwUd-lkp@intel.com>
References: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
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
In-Reply-To: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>

Hi Viktor,

kernel test robot noticed the following build warnings:

[auto build test WARNING on bpf-next/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-unprivileged-classic-BPF-programs/20261211-154253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212035416.pFDJhwUd-lkp@intel.com/config)
compiler: clang version 21.1.8 (https://github.com/llvm/llvm-project 2078da43e25a4623cab2d0d60decddf709aaea28)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212035416.pFDJhwUd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212035416.pFDJhwUd-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from kernel/extable.c:14:
>> include/linux/filter.h:962:13: warning: function 'bpf_flush_pred_local' has internal linkage but is not defined [-Wundefined-internal]
     962 | static void bpf_flush_pred_local(const struct bpf_prog *prog);
         |             ^
   include/linux/filter.h:971:2: note: used here
     971 |         bpf_flush_pred_local(prog);
         |         ^
   1 warning generated.


vim +/bpf_flush_pred_local +962 include/linux/filter.h

   951	
   952	extern struct mutex nf_conn_btf_access_lock;
   953	extern int (*nfct_btf_struct_access)(struct bpf_verifier_log *log,
   954					     const struct bpf_reg_state *reg,
   955					     int off, int size);
   956	
   957	typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
   958						  const struct bpf_insn *insnsi,
   959						  unsigned int (*bpf_func)(const void *,
   960									   const struct bpf_insn *));
   961	
 > 962	static void bpf_flush_pred_local(const struct bpf_prog *prog);
   963	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
