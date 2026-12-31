Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707447;
	b=2ojF91MCx/D4jGxssF3ohi81IdNTY4JDfhhwG0YV/UwhxWk+g4gixTLHiyaLunpjsy9N
	 51LRvPan01Xpi1B+e0SKFGEp9TgR4z+gwVk1RgEu/+nmleJXhTateNASpBK4xhMF5+tVD
	 QCpIxpD6+asd5C+X/Lvl7HgRECRCSkuYdz6jzDOJj17WZ+F5IkXM51JmecOQe6xLkyDWN
	 sDSvdo87ffWPRDa5Ehgv4w7pAs0gzlqB+0tVXNHACyv9NCo+jaPy46fLdiL3z0i9OLu0a
	 ffyFaB8F7Mjaxnpr+6logWGIOONkp2Q2jkJ4y2aaWJ1QwAq3LCF72F0nKtU8KkLDmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=diiDbE3FS0UJrwVB8uba8dYuXkM6bwPLEIeumF67Vjw=;
	b=WaRHYrT5+xo7828AQ8yaCZ9GoQutVlHBW8zEWWxBcAoPDgVZTNb/p3NTJYARkEUIT7be
	 OalBpQXZCg645XYcuNkH+NzS6lrdXSTIjk3XG0U7aKUcAmmHCn1Jczey5lcECIOaNote8
	 lMaDf7Lgbxk1phh0d52HM5X+87dKn4sC2t+qiPdezBIVywuZw6HifG4iFtkh0ndl1y79q
	 A0xFCwfNpfUNMQBRYLQoYhdLDFctD15oAQMZPElksMlW9iDc4HmCXzSSpX6zwCcEBOVNC
	 NJYVtv2UthjmhsNDfG89AJqhJMdXoZzZwuLTKL/WPTnoCB/9PL13aU+MpqurRbCeTUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/e2rUiW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109F0606A31F
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 08:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/e2rUiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9791F000DA;
	Thu, 31 Dec 2026 08:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707446;
	bh=diiDbE3FS0UJrwVB8uba8dYuXkM6bwPLEIeumF67Vjw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=B/e2rUiWGVKFFiNaL+mk0TioEuXf7xhn8Aj57KPf8JPKeT51J9NyHEmsoYV4aM+Xx
	 av5lL89GqHjDeJsNYaRGKwxWXVNj9iGN+Irerf0gMDHqXX8AVzFLmtgrRvARjFFXvQ
	 45qsMZ7D9TBo+OEJoEf3iE2ua8JLNd95zUBNZIkMsggujuNC/PdPd3YJUcAIjHJW6L
	 OL7T1HLXX7Nan4Rwkb4TM7eVR7xhK34rINTznGCDDHliWnogZFU4Uvnx1PuxXm5dT8
	 r62zJWfK2jDYOzr8yrTihSGx4ttw5YycUB5Q5qpuuYNspbY+/zRPCab3gfQvih+NjW
	 K8376YZj2nhRQ==
Message-ID: <sashiko-outbox-293764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] libbpf: Use the local entry point for uprobes
 on PPC64 ELFv2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saket Kumar Bhaskar" <skb99@linux.ibm.com>, bpf@vger.kernel.org
In-Reply-To: <20261231084346.1600065-1-skb99@linux.ibm.com>
References: <20261231084346.1600065-1-skb99@linux.ibm.com>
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
Date: Thu, 31 Dec 2026 08:57:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: elf_sym_offset() breaks non-zero func_offset uprobes
  on PPC64 ELFv2
--

commit f317bde98bc0add66f7ee7927fb1e3f3ec5f647c
Author: Saket Kumar Bhaskar <skb99@linux.ibm.com>

libbpf: Use the local entry point for uprobes on PPC64 ELFv2

This commit adjusts elf_sym_offset() on PPC64 ELFv2 to add
PPC64_LOCAL_ENTRY_OFFSET(sym->sym.st_other) to st_value so that name-based
uprobes attach at the local entry point rather than the global entry point.

> diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
> index 2d68d8ae3a8de..3a1febbd6336e 100644
> --- a/tools/lib/bpf/elf.c
> +++ b/tools/lib/bpf/elf.c
> @@ -265,7 +265,19 @@ static bool symbol_match(struct elf_sym_iter *iter, =
int sh_type, struct elf_sym
>   */
>  static unsigned long elf_sym_offset(struct elf_sym *sym)
>  {
> -	return sym->sym.st_value - sym->sh.sh_addr + sym->sh.sh_offset;
> +	unsigned long offset =3D sym->sym.st_value;
> +
> +#if defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF =3D=3D 2
> +	/*
> +	 * On PPC64 ELFv2, st_value points to the global entry point, which
> +	 * sets up the TOC pointer (r2) before falling through to the local
> +	 * entry point. Calls within the same binary branch directly to the
> +	 * local entry and would bypass a uprobe at the global entry. Use
> +	 * the local entry so that all callers are intercepted.
> +	 */
> +	offset +=3D PPC64_LOCAL_ENTRY_OFFSET(sym->sym.st_other);
> +#endif

[Severity: Medium]
Does adding PPC64_LOCAL_ENTRY_OFFSET() unconditionally in elf_sym_offset()
shift uprobes that specify a non-zero func_offset?

bpf_program__attach_uprobe_opts() resolves the symbol via elf_sym_offset()
and adds the caller's func_offset to it.  Since disassembly tools report
intra-function offsets from the global entry point (st_value), probes with
a non-zero func_offset will land on the wrong instruction.

Both perf (arch__fix_tev_from_maps()) and powerpc kprobes
(kprobe_lookup_name()) only apply the local entry point offset when the
requested offset is 0.  Should libbpf restrict this adjustment to zero
func_offset as well?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231084346.1600=
065-1-skb99@linux.ibm.com?part=3D1
