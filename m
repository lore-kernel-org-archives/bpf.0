Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424487;
	b=Swzihh151gSJUOQDD5J1YCNRRRt7GOv65C37f2Mf7hpceXmk1RlHVtlSMSV2wVLE1s+K
	 QbcHoMgdkEI9XfarvMNY17v8sjlCBN6KKjBAzg3tGInfa4oXJgyndAw0rYb5eJqaotq6j
	 /xut29Oc83L8JXRutU+5l8hjyqnfI1t739per8CiElRd9v3MLRjoDX2XGOs5J3YPsKjvM
	 Y2ZYYMbeaFLN8drdMwxM1Ht+lNtljl0nw1IY+VVd13YsuvRaRFM6CbcLNyyLoQB8cFttR
	 ebqVgesROoIeJXWpizZ65sJ6XEg1xE/ft6BT7OOTFgBB0aTQvuyn5lAK5btfiFnQ5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424487;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vm4y8sx627Oq1eKGLgnCokQ6bZgsX5zokXdd40nGDUg=;
	b=WwuF5+lFOzxetaiqScKfUXscrlVJyGZ9rQ8pAEpoacnKQVFEB/wFSyAVamOSQpkI0pJV
	 XVHOxwTnU9vG7Vn/W+yN2bmfBsaIGCdG+WRHix/2nYEdnuxS6j5YwPsHJwzS6CwC+BnLB
	 Yklxw3B3lDYbs6lY0LUnICVjA+/Idg92QZ9Yef/XrJ/gUn1ztH+nG8IvdbZF0pFJX+HtN
	 LwVG+47HRChvfvNSoGWvfw0uOKMMFwy7gEA9d4h9cin4gJQ+j8FltHQu/yuhRO0h5I5Xf
	 vBPxI+mFC0QFpe7RVk7I3f4hEj1cbXNHh6InHkQ6YvV26IsoyqQRAtSCKYaG94T11lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FkQH1Tb6;
	arc=none smtp.remote-ip=91.218.175.102
Received: from out-102.mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDC1606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 02:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDC1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FkQH1Tb6
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mUpJ3yMfVppftucOHjyEcYR86jJbIRp5BhuCukM/CwE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798424483; v=1; x=1799029283;
 b=FkQH1Tb6Bir1RujRHLwoLIg5bAM2zjUn5VmCJbgeT8Ff7vkpAL7EzdI6tneL3Z/dX0xNZKHr
 0qba5sxKNmka4ULB+tx+d2NgDhFkek60dyEuA07At8zi2tlyVR6BPNdJVIyzqPG9GAt/9tz8dMH
 5ZbYfpS/98NDqDfM5pKWxlvU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8ad304d0a30fed0b;
	Mon, 28 Dec 2026 02:21:23 +0000
X-Mizu-Trace-ID: 8ad304d0a30fed0b
X-Migadu-Flow: FLOW_OUT
Message-ID: <11bba006-20df-4650-b7a0-e96449b6b586@linux.dev>
Date: Mon, 28 Dec 2026 10:21:17 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in
 __inet6_bind() on the NULL ipv6_pinfo
To: Junzhe Yu <junzheyu1@gmail.com>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Stanislav Fomichev <sdf@fomichev.me>, Eduard Zingerman <eddyz87@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Eric Dumazet <edumazet@google.com>, Daniel Borkmann <daniel@iogearbox.net>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Simon Horman <horms@kernel.org>, Song Liu <song@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Yonghong Song <yonghong.song@linux.dev>, Paolo Abeni <pabeni@redhat.com>
References: <20261227193857.311091553-1-junzheyu1@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261227193857.311091553-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/27/26 7:38 PM, Junzhe Yu wrote:
> Hello,
> 
> connect() on an AF_INET socket panics the kernel when a cgroup sock-addr
> program attached for BPF_CGROUP_INET4_CONNECT calls bpf_bind() with an
> AF_INET6 address.
> 
> bpf_bind() (net/core/filter.c) picks the bind implementation purely from
> the address family in its program-controlled buffer:
> addr->sa_family == AF_INET6 dispatches straight to __inet6_bind(), with
> no check that sk itself is an IPv6 socket. sock_addr_func_proto() grants
> the helper to both BPF_CGROUP_INET4_CONNECT and BPF_CGROUP_INET6_CONNECT
> programs, so an IPv4 socket gets there easily.
> 
> __inet6_bind() does np = inet6_sk(sk), which is inet_sk(sk)->pinet6 --
> NULL for every AF_INET socket, since pinet6 is only set in
> inet6_create(). With an all-zero sin6_addr (in6addr_any, IPV6_ADDR_ANY)
> both address-validation branches are skipped and the function reaches
> 
>   np->saddr = addr->sin6_addr;     /* net/ipv6/af_inet6.c:383 */
> 
> saddr is the first member of struct ipv6_pinfo, so this is a 16-byte
> store at address 0.
> 
> The history: commit ad84b1eefe28 ("bpf: remove ipv6_bpf_stub completely
> and use direct function calls") replaced the ipv6_bpf_stub indirection
> with a direct __inet6_bind() call. The stub was .inet6_bind =
> __inet6_bind, so the family mismatch oopsed the same way before that
> commit; what the commit removed was the NULL-stub crash for the
> ipv6-not-loaded case, together with a comment that overlooked the
> INET4_CONNECT hook entirely ("cannot be NULL, since it's called from
> bpf_cgroup_inet6_connect hook").
> 
> Reproducer
> ==========
> 
> Run as root (CAP_BPF + CAP_NET_ADMIN) inside a cgroup v2:
> 
>   1. load a BPF_PROG_TYPE_CGROUP_SOCK_ADDR program for
>      BPF_CGROUP_INET4_CONNECT whose body is, in C terms:
> 
>        struct sockaddr_in6 sa6 = {};
>        sa6.sin6_family = AF_INET6;
>        bpf_bind(ctx, &sa6, sizeof(sa6));
>        return 1;
> 
>      (raw instructions, no libbpf needed)
>   2. attach it to a cgroup and put the shell into it;
>   3. socket(AF_INET, SOCK_STREAM, 0) and connect() to 127.0.0.1:1.
> 
> Result on c44104f3642d (v7.4-rc3-803), KASAN inline + lockdep, oops=panic:
>   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   CPU: 0 UID: 0 PID: 234 Comm: repro Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
>   RIP: 0010:__inet6_bind+0x9d8/0x1a50
>   Call Trace:
>    <TASK>
>    bpf_bind+0xc7/0x1b0
>    bpf_prog_0740b31a883f364c+0x4e/0x59
>    __cgroup_bpf_run_filter_sock_addr+0x423/0x950
>    tcp_v4_pre_connect+0xd4/0x140
>    __inet_stream_connect+0x2fd/0xf90
>    inet_stream_connect+0x52/0xa0
>    __sys_connect+0xfc/0x130
>    __x64_sys_connect+0x6d/0xb0
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>   Kernel panic - not syncing: Fatal exception
> 
> RIP is the KASAN shadow check in front of the np->saddr store; without
> KASAN it is the store itself. Master a79543c10b20 (2026-12-24) still
> dispatches on the address family alone, and its __inet6_bind() still
> takes np = inet6_sk(sk) before any check of sk->sk_family.
> 
> Refusing the mismatched family in bpf_bind() fixes it. With the check,

This is insufficient. A v6 socket also needs to reject a v4 addr,
otherwise it triggers a bhash2 lock mismatch in __inet_put_port().

I'm thinking about another way to fix it.


