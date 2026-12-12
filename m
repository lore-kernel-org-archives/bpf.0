Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077947;
	b=RHc+oJxIdhCxBVxVqXwbTSBDf9OI3Rfga+SZH2BXguh8CB2g2YszvwOvdbKiuVzLRpUq
	 NFzf7ZxmT7KOsfoAhFUkZCQkZUq5hpRdnzaAVo2ptcFYIx7W6aQ/kH17LkqY4NoE5jUxq
	 gbrR2D/MwyHRmGzjwqVqQrR8WLwHrq8JnpACIp3z1zJVHCrR2Y3dWs/qRZScgRmmCptdP
	 BVqMwVib4KltfT9hsTGnL7t/CTyqPoyk39SyhNWfMJPT05hqsXo53yGzHI3m+cIpc+8t3
	 ghFPOTbJAWDMHxVF88bWzIPML+Kk/LOXfKFofwInWGgG/A4/Ko1zz3KfTJ2T+erzoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tFMmAYMjPgywNy3z/5Vtc0xlH3FdnWU575TfmQHtUdU=;
	b=Fhg4GoEByni7vjpqg3fXepiJ8xO+LUAprDunkUmkYQ30BQZG1HtVNRdqh3DE/EFntNxP
	 VI9sJ+2rE9zw4QqcQAldyD5KukBoaY4aIa5nkhhUSCn0wcmZMpRwIZh1Jg+/XxwkbZspk
	 dAJEEomzLmqJcnMZuJOFYeXkEQlw3M8ybrcKSjrfkG3flFyVeBv62amkJKTkBQgeEr9Qy
	 kZZ86C05BRyLJ5VAVuApS8xD7/YLgVIUoav0ByTuqxWN1Eb9YyNLejOp0wDSJuctPAFyT
	 2DUETSVFgGG1h02WltdE63hEXyHGXpLJzuFtOaqzTS7sk1zKo4ZO/WsIAXFEPmYLhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLYTYTcR;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B1D606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 12:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLYTYTcR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797077946; x=1828613946;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tFMmAYMjPgywNy3z/5Vtc0xlH3FdnWU575TfmQHtUdU=;
  b=OLYTYTcRtEzZwgwxhLRSN5YQJGESMkPrp3CJJD6mMWYrGdDNp+C/e0gL
   nRZVsa+VKRyWx9Uai6EzaS9FCwPx41ZRoq7u8wftknACuVZ/iaXgQXq/e
   b7Tw0y64N7hgANgGq5q39HujR3IGsBzguMxRZiyv7sp7KsHML0vhLpK5P
   Nko7fym8QKY6oFVyDqrLuoGLVCfgMXGQH7eOHMcmFXNNaVSYEk5yq2kY2
   cyPtHe29JIHgToQKr6ck51x9CL9ewxGxpSUFwhMCyzhzhi5zIqjhWWHHr
   4yNXJ1JiCPbzYwUSK6OGZpxJeIIvcz8U6Lj+YrGt9/DfeqfuMbHeVXrTY
   g==;
X-CSE-ConnectionGUID: AMaQGWt1RN++8jx4JR7Diw==
X-CSE-MsgGUID: +AXYjaebREmwaMyoV7bOYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6081471"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6081471"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 04:19:05 -0800
X-CSE-ConnectionGUID: x+Z5emftRWi/F7MqabxYoQ==
X-CSE-MsgGUID: Fe0mF66FT2Kmry9NY9PE1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15897501"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 04:18:59 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcM40-00000000Ci7-25ER;
	Sat, 12 Dec 2026 12:18:56 +0000
Date: Sat, 12 Dec 2026 20:18:19 +0800
From: kernel test robot <lkp@intel.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Alexei Starovoitov <ast@kernel.org>,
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
Message-ID: <20261212200841.Uy58Fa8V-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on bpf-next/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Viktor-Malik/bpf-Track-unprivileged-classic-BPF-programs/20261211-154253
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik%40redhat.com
patch subject: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before classic progs on nohz_full CPUs
config: arc-defconfig (https://download.01.org/0day-ci/archive/20261212/20261212200841.Uy58Fa8V-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212200841.Uy58Fa8V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212200841.Uy58Fa8V-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: net/core/flow_dissector.o: in function `bpf_flow_dissect':
>> flow_dissector.c:(.text+0xc8a): undefined reference to `bpf_flush_pred_local'
>> arc-linux-ld: flow_dissector.c:(.text+0xc8a): undefined reference to `bpf_flush_pred_local'
   arc-linux-ld: net/core/dev.o: in function `bpf_prog_run_generic_xdp':
>> dev.c:(.text+0xdd20): undefined reference to `bpf_flush_pred_local'
>> arc-linux-ld: dev.c:(.text+0xdd20): undefined reference to `bpf_flush_pred_local'
   arc-linux-ld: net/core/filter.o: in function `__bpf_prog_run_save_cb':
>> filter.c:(.text+0x4a32): undefined reference to `bpf_flush_pred_local'
   arc-linux-ld: net/core/filter.o:filter.c:(.text+0x4a32): more undefined references to `bpf_flush_pred_local' follow

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
