Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906848;
	b=TgV8KRh09U0VNO4Sja4j4AkiS+JLtLLpMUT5xzJ7W0cW0pYu1OVTvNUDeHKn2fhhFsM+
	 AGnpskAqDg76cyG+TzgLqLFQQ1C/nRctJeKK9MivBbG2iY08D+QxAcyrhOchG/ojUyKlu
	 4fKabzq38FNQFHpnOtXafl37l7W34AMoO5ZwCI78s1tw2C80gV059KcuvduWm6/5kxDjB
	 TIJuZkhUTS9klgQ00XAguEf3CH/47OfqCLi0V0HozHD/LARcdd2HzImSJSOKQ7i9UNY5K
	 FQwg2IMzYO/ay7fN/dqC7qmpoSBR8g8M4XLI6oIIx7kbUJl8DfRPyhJl9lgMnblSKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906848;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7y7szDe59DD31L7ejrRC49u5MMylnr61HoKNZ8EP6iE=;
	b=3l3YWQ86eUIpi2Dq3pPiZd779BDCp63oRhHTluxfrd+QRpZmjrMAAyBUkfrXD1HPX/SD
	 /akEEEaFZIEJgvEsThPrF1pN25lQbVNfb5XAHde8g/YTi7QIiFmGux8CVJ6l7v+nVo/dA
	 8EoH/q2597i6mflu2T5xFcOXZm3YAx1QlNLmfxht4QrQAbtHlQudmOxx3Er8rBdllywn1
	 Tyn0p0tU6I/80M6fgCE8ShIurkDJFLoI6I1CI0ASl0mnq55VALfZb/Qwc6I8SA8Ty+ltm
	 SFf388jti+WephsKROz/LvECUKb1WWHP0W+MJS9j6zT/i7NR7cshYe9FYOLns+q57tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQdiQkhh;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B45606A33B;
	Tue, 22 Dec 2026 02:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B45606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQdiQkhh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797906848; x=1829442848;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7y7szDe59DD31L7ejrRC49u5MMylnr61HoKNZ8EP6iE=;
  b=eQdiQkhhrOjsj3+D1FFj0vWsm6xpRQug/iz/lF3g+LoBc2guB7ciBw7r
   5jHOf175PvZxdDhrMs0lVcx39NNllhi2fFSETAOuVT7zglQTAc2N9CL/E
   5dUUs+DriLbXdVP2xExJ3jChP+nLLi50he8xFzu619qcvvg6Tx8mb0+U4
   P18fNE1H1r8IYKuoOxx0uC9jTo6fw3w/dT1ighz+LSpVS7h2CQRIjqqxv
   Qylw2d/yIMVnqyybQDL/43F1tRVD21k+h3EY8TY/8mXj4QfNeGLZdR3CD
   8ZYkKce6PZGJ7cOiFpZHEHM+zn4hiS3XRpjxe2K1AlVo2xV8ASHh8epz3
   w==;
X-CSE-ConnectionGUID: yGxosZYfQX6mt8AE+x5o9Q==
X-CSE-MsgGUID: IFKFTaEhTQu2YMDt2z7D+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7070751"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7070751"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:34:08 -0800
X-CSE-ConnectionGUID: iWUpNtS9QJ6PXzFIBht9UA==
X-CSE-MsgGUID: VJui0Ia4QAqRpogp5D8oYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18828171"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 18:34:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfphP-000000000dX-0rWM;
	Tue, 22 Dec 2026 02:33:59 +0000
Date: Tue, 22 Dec 2026 03:33:00 +0100
From: kernel test robot <lkp@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>
Subject: Re: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy
 when XSK zero-copy XDP_TX fails
Message-ID: <20261222032841.dszyqcYG-lkp@intel.com>
References: <20261221183927.15351-19-gsmecher@t0.technology>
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
In-Reply-To: <20261221183927.15351-19-gsmecher@t0.technology>

Hi Graeme,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 484e57d2728ce26614e362891e2567e84245eab3]

url:    https://github.com/intel-lab-lkp/linux/commits/Graeme-Smecher/i40e-fix-double-free-when-mapping-an-XDP-frame-fails/20261221-113929
base:   484e57d2728ce26614e362891e2567e84245eab3
patch link:    https://lore.kernel.org/r/20261221183927.15351-19-gsmecher%40t0.technology
patch subject: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261222/20261222032841.dszyqcYG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222032841.dszyqcYG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222032841.dszyqcYG-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/ethernet/ti/icssg/icssg_common.c:805 function parameter 'is_zc' not described in 'emac_run_xdp'
>> Warning: drivers/net/ethernet/ti/icssg/icssg_common.c:805 function parameter 'is_zc' not described in 'emac_run_xdp'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
