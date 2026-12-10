Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922534;
	b=FU8ascQPn7pSV3hb9CoQ75Tmc9s30rM18BmxOFZPGVwPEp4yCPoYU/X6C3p6kcDjNwi4
	 zpGMC04fKUSLE3aDr0/HDh3Kkr32LNVvVgH4tmWXIXt6RyqJUxny2491/9b3r+4W+QKL3
	 We8eTEjbKq8hPbXuCadSV3aANetjMscFWa0xZ1Afu/U/7iC+mJclqofb53kwLpwXe7eZe
	 TNEJpHGcza51w5ewNJlGMxAQcPF/DIHwMRKAZQmAS9SA03hy3pkPD1xp3Kcx/sCNyFa9b
	 FMMeeuGMPHdWQ01pOgIZZHnw1VHP6OKat8MOZ3XJm52U2QkO1l9uoBELTNDO85cJzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mw/46cbHkBKQxaOtl25sVQr31ov2BThCIXHJVYyE7cc=;
	b=Pty9qVpCN6oMSWCBfZOYe/5T/5R6JB1jyHJO+Dsb6RNVSs99y6+eH2xeIXs8SF9Xf3UV
	 FsV566MJhJE2Gtj9zgue1I1eFtFdhP3vgIVxqg6wVwmGn/iUy2od0wMDal2lNg1JAAxaQ
	 Tpsg0ui/8n8QO/g10FcadcVkBCRqbUrqaSzFviPiObox+00/kySzI9D0VlD25QK1yPZc/
	 wYigWgB06dGRVo1XjRcJwQxbsV53d6LqfS5VaKmKsrMJNuVE/rVxHJukqKO2t8Lva8ZkA
	 cliO7ri0mhj7QfKB4A9sjwMZ7fJmCPEH0YxTvC0spmkYxyoCKYQbVFJozdoAg1hwILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpWUt3kg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71310606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpWUt3kg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398051F0092B;
	Thu, 10 Dec 2026 17:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922534;
	bh=mw/46cbHkBKQxaOtl25sVQr31ov2BThCIXHJVYyE7cc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cpWUt3kg0ZHZkQtrnWPsTBVDjEKPKPsVAHHL3spuzuexmTC77ZDwkL1pqsJrGF2e6
	 AM/Rk/evtG/qAyvQDZUzZ6AFkmHirN9Uzjy3V8tcmIWtDjHIN+FA9h0IXutSQVyIIy
	 Nf7bBA/yhbNJB/s0QKWpJYd7DDiEa17aZeWhetoeilB+ha3wV9QAbJQJMeaRbaHXqg
	 g/Sa/o+r97vMf54kEisADumIriErsfboIayRcGKPdIjNc2TAKkT3HGO0UOHHV4Vtwe
	 NgJ7J0rqnQU53tZRnV2jBLt5fgLH/+qsADUSu5JUnupLoI64uzaZGbQyKrtcap/pwQ
	 4+JF6fmLnxKvA==
Message-ID: <sashiko-outbox-261707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync
 when invalidating freed image
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, bpf@vger.kernel.org
In-Reply-To: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
 <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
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
Date: Thu, 10 Dec 2026 17:08:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: patching: stale kernel-doc comment on
  aarch64_insn_set_nosync()
--

commit b19ca865e4590f9d04a525b98fc9016f5736b9eb
Author: Xu Kuohai <xukuohai@huawei.com>

bpf, arm64: Remove instruction sync when invalidating freed image

This commit renames aarch64_insn_set() to aarch64_insn_set_nosync() and
skips the remote CPU instruction sync IPI when bpf_arch_text_invalidate()
fills a freed BPF image with break instructions.

> diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
> index 82706c6e4b3af..8a12204d9ffe5 100644
> --- a/arch/arm64/kernel/patching.c
> +++ b/arch/arm64/kernel/patching.c
> @@ -190,12 +190,12 @@ noinstr void *aarch64_insn_copy_nosync(void *dst, v=
oid *src, size_t len)
>   *
>   * Useful for JITs to fill regions of RX memory with illegal instruction=
s.
>   */
> -noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
> +noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
>  {
>  	if ((uintptr_t)dst & 0x3)
>  		return NULL;
> =20
> -	return __text_poke(text_poke_memset, dst, &insn, len, true);
> +	return __text_poke(text_poke_memset, dst, &insn, len, false);
>  }

[Severity: Low]
Should the kernel-doc comment immediately above aarch64_insn_set_nosync()
be updated to match the renamed function?  It still documents
aarch64_insn_set, which triggers a W=3D1 scripts/kernel-doc prototype
mismatch warning.

It could also note that remote CPUs are not IPIed to refetch instructions,
matching the comment on aarch64_insn_copy_nosync() above it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796919881.gi=
t.xukuohai@huaweicloud.com?part=3D3
