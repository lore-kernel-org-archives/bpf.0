Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372141;
	b=TLih5JAMdFD3BlcmkkAUC7GCpgkuAJrPYFczwnht+RPyCwIt1EqnWIuIWe3jT6GvrMZS
	 DcuMoX82nz6xaZGObarxwb136xmCYJBWMciA9nuYeQ9mAS64elK6AJFfwlIVI6PshaZ9L
	 h1gQbDyx30MwfNnIqfSBgnEFREY28obNPJOfJ0iijsJhrGd+1XV6kAuM6a3XcyYiUMGyR
	 0+Vm6u8hLdTMeS7uVqXXfz5qbliftXxhhoKuUvjXohKrdyJthiqvS2piodJvNVxu0kxiJ
	 U+i638SMBG4O7tw1zFP5sWjPo35n8D15ZohbQkXeBxnhny1Z2ocjrgoFSwQ6m2aHY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UzmvWCUm4jPmFhfvqyEDz1gkiUsqgQSLAmZWBcrUhAo=;
	b=SaeCHAgHy+IMX033btxSOhaTVwrqXVsPJmctYrMfI1bbtBIGYqOMW4Anb/5+mnML2fw1
	 tWpVWkqDCHZ+p5YQBfbfotDOZzfjJzxyR71U+ba2Th1kgtiLfJ4M4JEYYu5NYilKiu32h
	 zvTe+wpS1NNrPBNNjUmie1KBrtoLImC0TRspeqLsniUVR3aErgzgFvKFPmtBHE6VFQZeq
	 kP+eL8dKJCa8CHdHz1csgQlyR5IQ2BhJBTzLojvfBFdnexJZlMoNvC4HRTF/P5aHnOrBd
	 1wmhNNzLXxwCBoMOFAHjiGG52DwIiuQmsf7b7stBHts2g/lTdrk/uN+XkoachGRMuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgvxImlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6A2606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 11:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgvxImlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DCD1F000DA;
	Sun, 27 Dec 2026 11:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798372140;
	bh=UzmvWCUm4jPmFhfvqyEDz1gkiUsqgQSLAmZWBcrUhAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fgvxImlO3xFrtNl122QZFol0qdlbpsBsu2aF8PMjH+gAI2W7raTy44PBx2tz2AHwQ
	 BLZnH8S2NKzOmLClNo6Mux62807QPyOhYd3oDq/lnAMRyzcndjeQru7qpAbp1GtZsd
	 6ip/yf/MgvOsRUEP54QLaRjQajqs05J30g4k4a4cGBne32Y3gfXawFmyZ9iKZyqEPP
	 9D9fQ7d/XtmKhCOG76uQxl64ZOWP0K2XbjhHJCeE6MsTjjcoOG/Vw5wY/M5jfriuq3
	 KdXqfrhfrlyCKKbarHBcl3ZKGrcYXEjzUgQPiOFbybrTh97C0WW7MUy2YWa5RgTCFT
	 3nlsODkvG14MQ==
Message-ID: <sashiko-outbox-289561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] bpf: bpf_bind() from an IPv4 cgroup connect hook oopses
 in __inet6_bind() on the NULL ipv6_pinfo
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261227193857.311091553-1-junzheyu1@gmail.com>
References: <20261227193857.311091553-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 11:49:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: commit message is missing mandatory Signed-off-by trailer
- [Low] bpf: multi-line comment in bpf_bind() violates BPF comment style
- [Low] bpf: commit message is missing Fixes trailer for crash fix
--

commit e8b20171c777076656bdefa6acebe113d983f98f
Author: Junzhe Yu <junzheyu1@gmail.com>

> bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind()=
 on the NULL ipv6_pinfo
>
> Hello,
>
> connect() on an AF_INET socket panics the kernel when a cgroup sock-addr
> program attached for BPF_CGROUP_INET4_CONNECT calls bpf_bind() with an
> AF_INET6 address.
>
> bpf_bind() (net/core/filter.c) picks the bind implementation purely from
> the address family in its program-controlled buffer:
> addr->sa_family =3D=3D AF_INET6 dispatches straight to __inet6_bind(), wi=
th
> no check that sk itself is an IPv6 socket. sock_addr_func_proto() grants
> the helper to both BPF_CGROUP_INET4_CONNECT and BPF_CGROUP_INET6_CONNECT
> programs, so an IPv4 socket gets there easily.
>
> __inet6_bind() does np =3D inet6_sk(sk), which is inet_sk(sk)->pinet6 --
> NULL for every AF_INET socket, since pinet6 is only set in
> inet6_create(). With an all-zero sin6_addr (in6addr_any, IPV6_ADDR_ANY)
> both address-validation branches are skipped and the function reaches
>
>   np->saddr =3D addr->sin6_addr;     /* net/ipv6/af_inet6.c:383 */
>
> saddr is the first member of struct ipv6_pinfo, so this is a 16-byte
> store at address 0.
>
> The history: commit ad84b1eefe28 ("bpf: remove ipv6_bpf_stub completely
> and use direct function calls") replaced the ipv6_bpf_stub indirection
> with a direct __inet6_bind() call. The stub was .inet6_bind =3D
> __inet6_bind, so the family mismatch oopsed the same way before that
> commit; what the commit removed was the NULL-stub crash for the
> ipv6-not-loaded case, together with a comment that overlooked the
> INET4_CONNECT hook entirely ("cannot be NULL, since it's called from
> bpf_cgroup_inet6_connect hook").
>
> Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Run as root (CAP_BPF + CAP_NET_ADMIN) inside a cgroup v2:
>
>   1. load a BPF_PROG_TYPE_CGROUP_SOCK_ADDR program for
>      BPF_CGROUP_INET4_CONNECT whose body is, in C terms:
>
>        struct sockaddr_in6 sa6 =3D {};
>        sa6.sin6_family =3D AF_INET6;
>        bpf_bind(ctx, &sa6, sizeof(sa6));
>        return 1;
>
>      (raw instructions, no libbpf needed)
>   2. attach it to a cgroup and put the shell into it;
>   3. socket(AF_INET, SOCK_STREAM, 0) and connect() to 127.0.0.1:1.
>
> Result on c44104f3642d (v7.4-rc3-803), KASAN inline + lockdep, oops=3Dpan=
ic:
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000000: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   CPU: 0 UID: 0 PID: 234 Comm: repro Not tainted 7.4.0-rc3 #1 PREEMPT(laz=
y)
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
> takes np =3D inet6_sk(sk) before any check of sk->sk_family.
>
> Refusing the mismatched family in bpf_bind() fixes it. With the check,
> the same program makes bpf_bind() return -EAFNOSUPPORT; the program
> ignores it and the connect proceeds over the normal IPv4 path (it
> reports the usual ECONNREFUSED), no oops.
>
> I can send the reproducer (a single C file, raw bpf() calls) and the
> full log if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com

[Severity: High]
The commit message is missing a Signed-off-by: trailer, which is required
for kernel patches under the Developer's Certificate of Origin:

  Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>

[Severity: Low]
Since this fixes a kernel NULL pointer dereference introduced when
bpf_bind() was added, should this include a Fixes: trailer?

  Fixes: d74bad4e74ee ("bpf: Hooks for sys_connect")

> diff --git a/net/core/filter.c b/net/core/filter.c
> index a89c777a3da6c..3cffa5305af3d 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -6283,6 +6283,12 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, =
ctx, struct sockaddr *, addr,
>  	} else if (addr->sa_family =3D=3D AF_INET6) {
>  		if (addr_len < SIN6_LEN_RFC2133)
>  			return err;
> +		/* __inet6_bind() dereferences inet6_sk(sk), which is only
> +		 * valid on an AF_INET6 socket; refuse instead of binding an
> +		 * IPv6 address onto a socket of another family.
> +		 */

[Severity: Low]
BPF code, including net/core/filter.c, expects multi-line comments to
place the opening /* on its own line with the comment text starting on
the next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227193857.3110=
91553-1-junzheyu1@gmail.com?part=3D1
