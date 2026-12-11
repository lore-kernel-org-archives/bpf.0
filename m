Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954002;
	b=z406/XahhRMu52m1t0oXyim+BpMHth/8JT402vbEzL1GJ6jCmB+y5VqhQ1F5tQ73oXpt
	 0ZgQXPY/Vos1f7AtSDtSBiMNiZ1NEzNX0IqAaudGuKqwimkaQLJ1ZHXq4bmIB4uKiwEcB
	 ezA18IfP+LYPtd3I/Uvpr3S1MIK8oXu+pHHITKpnzVnjgtB9+mtdlcj8DniALjXM5GRoh
	 SJXBTeZIhQ/n7dOBaciImqnTLhbXlJZPjU13l2OX77Grb3FuS1ninwfRIbFREsi7QcdOZ
	 xLyskvO6Wl8YZjXXpvkqtQRr4CWCrFjG/ftmL7h/fKGNZrWOFSLJhf3Pfw9+YRqKxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e2RhhCPSiTcAjgdf/nCcv9bjGh1ZhHNcOX/xiwWDG5k=;
	b=3grwAJKwTZmW5/uzhs7ODUysy2nSovNoNazBTM/QNWIBPSJdxlhciT5tNwSLVDrx9NUv
	 0Zyq1X0RYHlc/Kug55V57DVZa8dui1zUqvLhL9fNQHALO0fVYCZAz9yXsvWBGzv7FLA+d
	 j1Bc8+vnj+PWsE39noyZaHBu3UtIBiBBA/mPwkdl5swvdh4TSLZD156YLTohhs/CHajMH
	 olJx/fiYt4aFENkJp/sJMJwT/H3i+gGVNSBP1gh8hQ2h1OTFJ6QniCwizM7atMWiwSuoY
	 sln2iJbtskOUj+mDp/hhslREOwUX7kUDO1qzrYEyOMIEakRZm5rQNYv+ctLPQXFS/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+KUbJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3448606A330;
	Fri, 11 Dec 2026 01:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+KUbJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE521F00A04;
	Fri, 11 Dec 2026 01:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954002;
	bh=e2RhhCPSiTcAjgdf/nCcv9bjGh1ZhHNcOX/xiwWDG5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY+KUbJsFjFd+RsiuZ3Jp77bemCsHJNlMTkR5YY/hCKtSxpkDFzJc7sL3JV93Q6AE
	 F+AG1y9smAHTDt9KNQMv+VZv7KnkBipCInquXEmPtWq4u9Vn2AMPwBbp2RHb6WsIXy
	 w8bdILP3uR0PpIdvpcj3BiaICt9DYsbWvHrG26PTYvvRvnkHdOefwtHOKkWONUqs5+
	 BtnAv4agwSTeHc0abE0ygngebrekGGnWXUkLATS3h+IT6Ox6BEU1c5qbAPQn85QMW6
	 fNfTGOI/+OEi8CHxYsyXG6z9KadaS8dzHJHJZKv6f+JTQTpvc9971IjS9zBc60QtX8
	 3jH+G1fjqNklw==
Message-ID: <sashiko-outbox-262325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to
 /proc/kallsyms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samuel Wu" <wusamuel@google.com>
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261211013215.2443888-15-wusamuel@google.com>
References: <20261211013215.2443888-10-wusamuel@google.com>
 <20261211013215.2443888-15-wusamuel@google.com>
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
Date: Fri, 11 Dec 2026 01:53:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kallsyms: kallsyms_query_addr() returns bogus symbol for
  gate-area addresses
- [Low] kallsyms: stale modname on miss breaks BPF check in
  kallsyms_query_addr()
--

commit 899d830bbf1fb666087313fbc2a808e0f30694ef
Author: Samuel Wu <wusamuel@google.com>

kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms

This commit adds the KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms to
resolve a kernel address to its covering symbol, hiding BPF JIT symbols
when /proc/kallsyms hides them.

> diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
> index b3833babd498d..55f4431659193 100644
> --- a/kernel/kallsyms.c
> +++ b/kernel/kallsyms.c
> @@ -1204,6 +1204,61 @@ static int do_kallsyms_query_by_name(struct kallsy=
ms_query_by_name __user *uarg)
>  	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &bufs->=
m);
>  }
> =20
> +/*
> + * Look up symbol from addr. Copy the module name under RCU, and hide BP=
F JIT
> + * symbols as /proc/kallsyms hides them.
> + */
> +static int kallsyms_query_addr(unsigned long addr, struct kallsyms_sym_m=
atch *m)
> +{
> +	unsigned long offset;
> +	char *modname;
> +
> +	guard(rcu)();
> +	if (!kallsyms_lookup_buildid(addr, &m->size, &offset, &modname, NULL, m=
->name))
> +		return -ENOENT;

[Severity: Medium]
Can kallsyms_query_addr() return an unrelated vmlinux symbol for gate-area
addresses such as the x86_64 vsyscall page?

is_ksym_addr() returns true when in_gate_area_no_mm(addr) is true, so
kallsyms_lookup_buildid() routes VSYSCALL_ADDR into get_symbol_pos().
Because that address lies above _end with no /proc/kallsyms entry, the
lookup returns the last vmlinux symbol instead of -ENOENT.

When CONFIG_KALLSYMS_ALL is disabled and the last symbol is in inittext
after _etext, get_symbol_pos() falls back to symbol_end =3D _etext and
underflows m->size to near ULONG_MAX.  Rejecting in_gate_area_no_mm(addr)
before the lookup would avoid both.

> +
> +	/* Outside vmlinux, only BPF JIT symbols have no module name. */
> +	if (!modname && !is_ksym_addr(addr)) {
> +		if (!bpf_jit_kallsyms_enabled())
> +			return -ENOENT;
> +		modname =3D "bpf";
> +	}

[Severity: Low]
Can a stale modname from module_address_lookup() bypass the
bpf_jit_kallsyms_enabled() check here?

kernel/module/kallsyms.c:module_address_lookup() {
	...
	if (mod) {
		if (modname)
			*modname =3D mod->name;
		if (modbuildid)
			*modbuildid =3D module_buildid(mod);

		sym =3D find_kallsyms_symbol(mod, addr, size, offset);

		if (sym)
			ret =3D strscpy(namebuf, sym, KSYM_NAME_LEN);
	}
	...
}

kallsyms_lookup_buildid() falls through to bpf_address_lookup() without
clearing *modname when module_address_lookup() returns 0.  On x86_64 with
EXECMEM_ROX_CACHE, a BPF prog pack can sit immediately below a module text
region whose offset 0 has no symbol (for example, call-padding NOPs).

Because bpf_tree_comp() matches addr =3D=3D ksym->end inclusively, querying
that module base address leaves modname set to the adjacent module while
matching the trailing BPF ksym.  kallsyms_query_addr() then skips
bpf_jit_kallsyms_enabled() and reports the BPF symbol under that module.

Assigning *modname only when sym is non-NULL in module_address_lookup()
(or clearing *modname before bpf_address_lookup()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211013215.2443=
888-10-wusamuel@google.com?part=3D5
