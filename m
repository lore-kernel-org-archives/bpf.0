Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938402;
	b=HllJOryw7Jfzs5VJOr6iM5c/2HGzjoGslcxxsBi3POF+lefZ2IFWHPLecpKdsuAyyVFe
	 Dg+F+/HbOpWWreY8uDMH/Yt0CC6Hsn5xa6MXJtzcGjqwxbSH3UHqjtOSf9/o6IQdFEDgE
	 VgWud9YExjKjHV3wvs8UI733YEVkpHL+kmBVtlrN1VdFUgHcMvCnz/5qhFFKQXYIncf6z
	 NhG711e5CRIt0fTPjyiaz75fkO2AynbRf3Uito8JsMWV8oa3oh9JaorXK0/u18jLBTNF1
	 TFzoQf8Jfs0pTGN2Q2R47AXHgTfWbp/Kq5Fnw33tsoD0EcLiH7QjRig7YzWQm40+AZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gWGBXI2aCjOQQaDdb0zsp0m574OpzD8L0ksYV67Gr/o=;
	b=mrnCZgE3wXVQZKYrgjCt5juYRiFDdRyZTyLjPADmlrS0X3F8XNspAsiIZ4YUBeCxKoqn
	 8GxRERo354Muvyl/0ZCfeGxO4qQMThT4lgC9OJ8MFOm3ZJATb8ybIEHTx9+ts4hlUOARA
	 JciJLG9a1Gm81nOy/H0jDalfceMQTGSXg+9yfrCNINKadmGLLwPiNCc1HqqU4wPu+AicV
	 xyoTIqnUtDOwXGOwXdfGzSruhCi7YNAKm83muTLhu2DNbGxmV0+pprKCCfs8mKppbiExQ
	 J/Dw8RGPZ8oz4OXTXyhNWcCiX1ERGwIoED2+35GIu1YOjnDiVUS11utVk28yNYHJWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hXtm4hsb;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8572F606A333;
	Tue, 22 Dec 2026 11:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8572F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hXtm4hsb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938402; x=1829474402;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gWGBXI2aCjOQQaDdb0zsp0m574OpzD8L0ksYV67Gr/o=;
  b=hXtm4hsbbMKKfXnDwi/QqUt3Ry+7Da+8zdPhHNLAcLwJAoNNjpIN4sTN
   Cflshy1KxjkfbGmHeWTOKLfnyHWRL9WveT7KynhYvJbZ9KPRH65182eje
   u2qQpkx6fRqggrFP0TVjPF0RbTMTkSt7myMTasjdFMWxWINInO5Iv5uVT
   FQjC38M9+uUK9ZWGcTa4I22B+rsNWjwSYKv1I3EdU4tDe4uqgnjDNhxGG
   sJ2FgvIGWwGrHbQ4LYZSiuPwEvi5zlXKxjCWK0OpHXrm3NAj2ETNpn6GF
   wZVi06gJyfvppjDK49IYln/iClfMZpkLxrPYuRVJhpg+w2mZ+vqFm5X2x
   g==;
X-CSE-ConnectionGUID: vpTbvy9WQ6qQ//2mnKC/cA==
X-CSE-MsgGUID: RFcuWckQQNuV6q2q7guXEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7067389"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7067389"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:20:01 -0800
X-CSE-ConnectionGUID: /az+qi34QgW7TyWDqfHQ9g==
X-CSE-MsgGUID: Q213ZF9KRv6WAshPfozpdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18955829"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 22 Dec 2026 03:19:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxuM-000000000np-3NPC;
	Tue, 22 Dec 2026 11:19:54 +0000
Date: Tue, 22 Dec 2026 12:18:59 +0100
From: kernel test robot <lkp@intel.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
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
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>,
	Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: Re: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
 updates
Message-ID: <20261222121621.g0l2jJgZ-lkp@intel.com>
References: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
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
In-Reply-To: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>

Hi Qiliang,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6eb627effe3d01088c29ad34b9d9434141efd8a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Qiliang-Yuan/bpf-Use-synchronize_net-for-XDP-dispatcher-updates/20261221-045725
base:   6eb627effe3d01088c29ad34b9d9434141efd8a3
patch link:    https://lore.kernel.org/r/20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f%40linux.dev
patch subject: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher updates
config: sparc64-randconfig-r2308-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222121621.g0l2jJgZ-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222121621.g0l2jJgZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222121621.g0l2jJgZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: sparc64-linux-ld: DWARF error: could not find abbrev number 99
   kernel/bpf/dispatcher.o: in function `bpf_dispatcher_change_prog':
   dispatcher.c:(.text+0x3e4): undefined reference to `synchronize_net'
>> sparc64-linux-ld: dispatcher.c:(.text+0x3f4): undefined reference to `synchronize_net'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
