Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992547;
	b=UCQNZQ7USd6qXiuYIqAh9o22WmDjUh5E9GxrczNO7No+3Y/PumeluvBq+j6r3+beC7TP
	 cmkaWL6xyFCuj5yr/insbTMWKkNAQdtDHDWo7mkzk6LJq4TdHy5HeKfV0dYU9PxO9yx55
	 3BsYygDg8OJ90UaAbJ51ze44wydDevC8ApFRS002thShBuQUl9kYJ5fhk7FQpQo9USjWQ
	 SiwesMWYWUuFSN9Uja2M31f20NwNQEBFsugiRbz++jbSxCHcn+wS0n4loGq6ZjLHN51oe
	 WEgU/CXmOtyFy6XJzfOhBKBZA1QbLb4NqPtPA4dUxUhz9LmcJkVMI20zWLydbYKm1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992547;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tlLQUJB+aYdqxbBkmMsiIif6QxQ2aTog5S1TN/kVcJA=;
	b=1C58ky2VPOtv3MC//x+N7fWQEH379xse8OxskRnoeNNGRPvU5bVIzRnvTNv8OOrWlGq6
	 F+tz5ZfShft6DJfvT5LiJkonGUFYEajSP7vErxSbux0p4rItE8T6H3fWqzz5Iv5pRPx8o
	 vANzNTXfhFhmTxVivp9A6ZL7RfhXzm3c2Ll9LAKe32AUiX+VwLYC3mJPhH3ztvoV8+wIX
	 LkQPcLGQXEoQDwCaSFy4CBFv+gymVGkDyoLZk+XTFlHm/LFnAcwLBGP6DJ5EJI0sgTbCG
	 c4ZPOf6UIZVXGPrEi6vFQq8gNeEGeO4FKJ6anTiz9c0bUOU4Jg9wJHachO2RxrBuxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA59606A31A;
	Fri, 11 Dec 2026 12:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id EB812100494; Fri, 11 Dec 2026 13:35:43 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 39E18C118D; Fri, 11 Dec 2026 13:30:50 +0100 (CET)
Date: Fri, 11 Dec 2026 13:30:50 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>, bpf@vger.kernel.org
Subject: Re: [PATCH 0/5] MIPS: Select the R10000 LL/SC workaround at boot
Message-ID: <axvs-hPfCr08ovbt@alpha.franken.de>
References: <20261026134147.15988-1-kaloz@kernel.org>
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
In-Reply-To: <20261026134147.15988-1-kaloz@kernel.org>

On Mon, Oct 26, 2026 at 02:41:40PM +0100, Imre Kaloz wrote:
> Kernels for IP27, IP28 and IP30 select CONFIG_WAR_R10000_LLSC, which
> retries ll/sc sequences with a branch-likely that only R10000s before
> revision 3.0 need. On an R12000 Octane, dropping it makes fork, pipe,
> futex and file creation 1-4% faster.
> 
> This series keeps it built in and decides at boot. Unless an affected
> CPU is present, sc branches become beqz, modules are patched at load,
> and tlbex and the BPF JIT emit beqz.
> 
> Patch 3 conflicts in context with the IP35 series' "MIPS: SGI-IP27:
> give each CPU its own topology package id"; it resolves in one line.
> 
> Patch 5 depends on patch 2, so I'd like the whole series to go through
> the MIPS tree, with an Acked-by from the BPF maintainers on patch 5.
> 
> Tested on an R12000 Octane, and the BPF JIT with test_bpf on QEMU
> 64-bit Malta. No R10000 before revision 3.0 was available.
> 
> Imre Kaloz (5):
>   MIPS: Use SC_BEQZ in the futex and sysmips ll/sc loops
>   MIPS: Select the R10000 LL/SC workaround at boot
>   MIPS: SGI-IP27: Report all CPUs to the R10000 LL/SC workaround
>   MIPS: tlbex: Follow the boot-time R10000 LL/SC choice
>   bpf, mips: Follow the boot-time R10000 LL/SC choice
> 
>  arch/mips/Kconfig                 |   5 +-
>  arch/mips/include/asm/asm.h       |   7 +-
>  arch/mips/include/asm/futex.h     |   5 +-
>  arch/mips/include/asm/r10k-llsc.h |  29 ++++++++
>  arch/mips/kernel/Makefile         |   1 +
>  arch/mips/kernel/module.c         |   5 ++
>  arch/mips/kernel/r10k-llsc.c      | 111 ++++++++++++++++++++++++++++++
>  arch/mips/kernel/setup.c          |   2 +
>  arch/mips/kernel/smp.c            |   2 +
>  arch/mips/kernel/syscall.c        |   2 +-
>  arch/mips/kernel/vmlinux.lds.S    |   8 +++
>  arch/mips/mm/tlbex.c              |   3 +-
>  arch/mips/net/bpf_jit_comp.c      |   5 +-
>  arch/mips/net/bpf_jit_comp.h      |  12 ++--
>  arch/mips/net/bpf_jit_comp32.c    |   1 +
>  arch/mips/net/bpf_jit_comp64.c    |   5 +-
>  arch/mips/sgi-ip27/ip27-smp.c     |   2 +
>  17 files changed, 188 insertions(+), 17 deletions(-)
>  create mode 100644 arch/mips/include/asm/r10k-llsc.h
>  create mode 100644 arch/mips/kernel/r10k-llsc.c
> 
> 
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
> -- 
> 2.47.3

series applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
