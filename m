Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953873;
	b=NCJxFI4lXDDk1BOQ4KcHDZf9GR4yCGE9opisMUUo6nWal2mqMfDSYIUpDIP4id25Ol+5
	 gQRta3CoKK/Yak2II7M1A1L7rilCHqtZA7IOQZZQWM7ZuRSVwxDWvIzPb/CJ5ydu/LL5w
	 NOuXC4MAbOTSc6KSB4Yhhwl/X9/wV830aB1izURMKsdVZ0It0sxrkwpK8iMGwFGqTV0SR
	 k3O7/wfssSX+HAh5T2KxpwD7svLVHtF1zGP62GxG7MazLUAUZCSfiqJvpNsVNV/3nenaX
	 5ZOMrluHG3xJ4yjBzt+rugJ2ZkRiKjKSypsXR370TvAHAchDNyYme3Zhx0iriuM0NRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=niyJIFUni9rmE2/XpQx6LDqxBBqmVMLM/nuuztog+Pk=;
	b=GS/vmNycCrrcMfw7Szu0QEKdtuKYIryI8SlzpnfNGOVlC1KCFohWdYy3DYFgY55zmgFL
	 MGxFR5bgKNmYItz6x3A3l09CuLbIwWv5OXioiXxtkVSyqBBR64RT4jwfDAGJuyZrTfvEw
	 KL3C7a4UBRsIN+kp0ae5J1pegBBUTtKBp1XN1S73YaW5fGkP2OJ/o1n0Bsx4JTBvCtQ1I
	 hkbslTEVt7gK9GGTk92Q8NUvsiI6SpBNtfKHTVDLmduGSNg/ABbnUygMNLXoKb+SrozJk
	 FcDAKqt6pntxXqL83YXTdWd+94AVjfP/yMa+dC20MZoBxzvtmwSYXIYineYKK+5Gr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QH+ZlQP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42718606A331;
	Fri, 11 Dec 2026 01:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH+ZlQP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08D21F0093B;
	Fri, 11 Dec 2026 01:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953872;
	bh=niyJIFUni9rmE2/XpQx6LDqxBBqmVMLM/nuuztog+Pk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QH+ZlQP/U0mR9ToMGLzP4XTcHTOZHmAGnfG6CQm0IGDyTQCeDP1bG/+/uVZPmQkXV
	 HGRcr4uq9NjsLe3cAGFUNS4PWRCvE0nnabYfkSN2UhIuhinVopJjyvtj46NGmiSaGR
	 G71TKLZY1GVn0Qq97rslC2mkFbKym9eTTiwKkxV51PS30+M5cLhxXZUfWMNZvZA1GF
	 hsEOhyf6atqHq/9AP9KaCyDAt85n2gCahoI1mC73DRzyt6aYXZiNw6TemKnEhY7FyQ
	 YHEJqD4Z4Y9Nq+/u/CQgFVkOsxV7MOhyI6rtRxLNOB7Arcge3eFL0vsk32kZqSXUX3
	 WNd3OKguwzkIA==
Message-ID: <sashiko-outbox-262321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to
 /proc/kallsyms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samuel Wu" <wusamuel@google.com>
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261211013215.2443888-14-wusamuel@google.com>
References: <20261211013215.2443888-10-wusamuel@google.com>
 <20261211013215.2443888-14-wusamuel@google.com>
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
Date: Fri, 11 Dec 2026 01:51:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kallsyms: kallsyms_copy_sym_to_user() masks -EFAULT with
  -ENAMETOOLONG
- [Medium] kallsyms: kallsyms_query_name() does O(S) module size scan on
  every match
--

commit 4b40a9c8365e9fa8a5a3b27eadb07716263b46b4
Author: Samuel Wu <wusamuel@google.com>

kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms

This commit adds the KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms to look=
 up
kernel, module, ftrace, BPF, and kprobe symbols by exact name or prefix.

> diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
> index 053e99ca14449..b3833babd498d 100644
> --- a/kernel/kallsyms.c
> +++ b/kernel/kallsyms.c

[ ... ]

> +/*
> + * Both strings are always tried and *ksym is always copied back (so
> + * -ENAMETOOLONG returns the required sizes); the first error is preserv=
ed.
> + */
> +static int kallsyms_copy_sym_to_user(u64 usym, u64 usym_len,
> +				     struct kallsyms_query_sym *ksym,
> +				     const struct kallsyms_sym_match *m)
> +{
> +	size_t copy_sz =3D min_t(size_t, usym_len, sizeof(*ksym));
> +	int err, ret;
> +
> +	ksym->sym_addr =3D m->addr;
> +	ksym->sym_size =3D m->size;
> +
> +	ret =3D kallsyms_copy_str_to_user(ksym->sym_name, &ksym->sym_name_len, =
m->name);
> +	err =3D kallsyms_copy_str_to_user(ksym->sym_module, &ksym->sym_module_l=
en, m->modname);
> +	ret =3D ret ?: err;
> +
> +	if (copy_to_user(u64_to_user_ptr(usym), ksym, copy_sz))
> +		ret =3D ret ?: -EFAULT;
> +
> +	return ret;
> +}

[Severity: Medium]
Can an earlier -ENAMETOOLONG mask a subsequent -EFAULT here?

If sym_name is too small and usym points to read-only memory (which
kallsyms_copy_sym_from_user() only reads), the final copy_to_user()
faults, yet ret =3D ret ?: -EFAULT still returns -ENAMETOOLONG.  Copying
sym_module can similarly mask -EFAULT behind an earlier -ENAMETOOLONG.

That violates the struct kallsyms_query_sym contract that -ENAMETOOLONG
updates *_len in userspace, leaving a retrying caller with stale buffer
lengths.  Should -EFAULT take precedence over -ENAMETOOLONG?

[ ... ]

> +	for (; sec < end_sec; sec++, idx =3D 0) {
> +		if (sec =3D=3D KSYM_SEC_VMLINUX)
> +			err =3D kallsyms_query_name_vmlinux(&idx, q, m);
> +		else if (sec =3D=3D KSYM_SEC_MODULE)
> +			err =3D module_kallsyms_query_name(&idx, q, &m->addr, m->name, m->mod=
name);
> +		else
> +			err =3D kallsyms_query_name_other(sec, &idx, q, m);
> +		if (!err) {
> +			/* A lookup that lands inside another symbol gives no size */
> +			m->size =3D 0;
> +			if (kallsyms_lookup_size_offset(m->addr, &size, &offset) && !offset)
> +				m->size =3D size;
> +			*pos =3D ((u64)sec << 32) | idx;
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Does calling kallsyms_lookup_size_offset() on every match turn module
prefix queries into O(K * S) work?

For module addresses, kallsyms_lookup_size_offset() calls
module_address_lookup() -> find_kallsyms_symbol(), which linearly scans
the entire module symbol table under rcu_read_lock() and copies the name
into an unused stack buffer.

Iterating K matches via KALLSYMS_QUERY_NAME_PREFIX in a module with S
symbols then rescans all S entries on every match, defeating the
single-pass search in module_kallsyms_query_name() and making prefix
queries on large modules slower than reading /proc/kallsyms.

For BPF matches, bpf_kallsyms_query_name() already has struct bpf_ksym
with ksym->start and ksym->end, so this also repeats the lookup.  Should
per-section helpers return known sizes directly, or should sym_size be
opt-in so callers that only need addresses and names avoid the scan?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211013215.2443=
888-10-wusamuel@google.com?part=3D4
