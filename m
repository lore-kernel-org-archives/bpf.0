Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880620;
	b=mG/yXEHXGjbC967O8TqOKB2KjGu1+1E4TGuriu5QPmgdtZEffPovj4sn8dN6o4VWZ+l+
	 ECvN7HM2e/63x8dd9i3R3kY2Q9lmYTtrP2UqaseokjhwI07EaNw+OnsyY+9s32CwnBqBZ
	 sGF31SxVqq/w2MkkRLA2XiU1bAOXNhFVN2Zf4KuzqLnwRxXZ8QPw9+sLHA+NN9TfoYEVj
	 fK3QOrxOUGB9otGxf8FPBsQfILXYW49wbbzF5wCJmClgeR1vXN7HJCI85n7U5dSYyr7Lp
	 lpSdGu6JWDKxZGloEqsdntftuUMVecGivhM9Pb1VW/OohZUjGgaGnEVC94fSzGrAluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHBxJLeisDUnLPyBqI6MT607ko6Q8+7qYpDe7zDrKP8=;
	b=C/Wciw6DBlUu4af2Exzhk+vLalw3U/Mjwci42CQIfArJuo03nLM+Pa/dHUtj5/GtxEgI
	 P7Ow1uYPvZ5VZ82q9unTfUCkhrAOfqykkDP8SUyNBmi/j4QooTfCPfJrmgwbjp/+F3U8q
	 SFDBYrfxczmSos5VHITXBl20iw386YkdIr/qirgjFl9wmCNSBXeZokYFWUYldV9kkNzjG
	 1jxOrNdMzyNIEzpdin7lClZVoRzGcAMlB2jd5Tg7mtffvlzLrZzCOepoYjxd11eqdwJjl
	 438iCmz9y2m8mvBwABX75yjW/uiPdw0amoXn9LGNYoTgDB/tE4Ml8otcAeLzFbMX5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dQL/V7Un";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA50A606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQL/V7Un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C461F0092B;
	Thu, 10 Dec 2026 05:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796880620;
	bh=dHBxJLeisDUnLPyBqI6MT607ko6Q8+7qYpDe7zDrKP8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dQL/V7UnUao3acCFcAwfBRHWheha2OixEMEFD69OdtRB54NfKqk37Lp1ABeZb59Qm
	 oBCYqFPWqoDDHCKro10rWdldZ8oreIFDjKFxl3Vjags7/1vCtPw+pyLTeCD3zvTO8f
	 gWdFR14ceHNO512ZNqSCBuOvUPKyXdlif8xUoNG2fK+qHvgBKLvDk+LLal1J19FNeC
	 nyx1IJsNO6s6eqY2S00Vs0RMkcfnmr9M34km9nrohzQ5kiNnAtGnsME3pk910/wxQ8
	 gfZ9kDa/hFjYME6EcJC9hv50fHMO2X/DPLEhhUJlsBiN4Dzut7DTLmEMAAKWkXTGYG
	 ipQje/Bbv/PGQ==
Message-ID: <sashiko-outbox-260242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test libbpf on invalid BTF
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261210052021.119122-5-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
 <20261210052021.119122-5-mehmetozkal12@gmail.com>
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
Date: Thu, 10 Dec 2026 05:30:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: test_dump_zero_align() duplicates
  btf_type_c_dump()
--

commit c679489bc8e4d300e55ff81dbfeae8011c95342f
Author: Mehmet R=C4=B1fat =C3=96zkal <mehmetozkal12@gmail.com>

selftests/bpf: Test libbpf on invalid BTF

This commit adds a new btf_invalid selftest with three subtests covering
invalid FUNC_PROTO return types, reference loops, and btf_dump handling of a
zero-sized INT member.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_invalid.c b/tools=
/testing/selftests/bpf/prog_tests/btf_invalid.c
> new file mode 100644
> index 0000000000000..ee0d32a25b1fd
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_invalid.c

[ ... ]

> +static void dump_printf(void *ctx, const char *fmt, va_list args)
> +{
> +	vfprintf(ctx, fmt, args);
> +}
> +
> +static void test_dump_zero_align(void)
> +{
> +	static const __u32 types[] =3D {
> +		BTF_TYPE_INT_ENC(1, BTF_INT_SIGNED, 0, 8, 1),	/* [1] char */
> +		BTF_TYPE_INT_ENC(6, 0, 0, 0, 0),		/* [2] z, size 0 */
> +		BTF_STRUCT_ENC(8, 2, 8),			/* [3] struct s */
> +		BTF_MEMBER_ENC(10, 1, 0),			/*     char a */
> +		BTF_MEMBER_ENC(12, 2, 32),			/*     z b, after a gap */
> +	};
> +	static const char strs[] =3D "\0char\0z\0s\0a\0b";
> +	struct btf_dump *d =3D NULL;
> +	char *buf =3D NULL;
> +	size_t buf_sz =3D 0;
> +	FILE *f =3D NULL;
> +	struct btf *btf;
> +	int err;
> +
> +	btf =3D btf_from_raw(types, sizeof(types), strs, sizeof(strs));
> +	if (!ASSERT_OK_PTR(btf, "btf"))
> +		return;
> +	f =3D open_memstream(&buf, &buf_sz);
> +	if (!ASSERT_OK_PTR(f, "open_memstream"))
> +		goto out;
> +	d =3D btf_dump__new(btf, dump_printf, f, NULL);
> +	if (!ASSERT_OK_PTR(d, "btf_dump__new"))
> +		goto out;
> +	/* divided by zero before the fix */
> +	err =3D btf_dump__dump_type(d, 3);
> +	ASSERT_OK(err, "dump_type");
> +	fflush(f);
> +	ASSERT_HAS_SUBSTR(buf, "struct s {", "dump");
> +out:
> +	btf_dump__free(d);
> +	if (f)
> +		fclose(f);
> +	free(buf);
> +	btf__free(btf);
> +}

[Severity: Low]
Can test_dump_zero_align() reuse btf_type_c_dump() from btf_helpers.h inste=
ad
of adding dump_printf() and managing the in-memory FILE stream and btf_dump
lifecycle manually?

btf_type_c_dump() in tools/testing/selftests/bpf/btf_helpers.c already sets=
 up
an in-memory stream, calls btf_dump__dump_type() over all types in the BTF,
and returns the dumped C text or NULL on error.  Since types [1] and [2] are
INT types that emit no top-level declarations, calling btf_type_c_dump(btf)
would exercise the same struct dump path while avoiding the duplicated
boilerplate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210052021.1191=
22-1-mehmetozkal12@gmail.com?part=3D4
