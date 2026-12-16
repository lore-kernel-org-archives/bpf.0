Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421669;
	b=o9rN5mnmeNy2ZfHG2mWqairJpfPVJLHf95jfCZh3LbzLUeWpYknUgneh2WuJwPFgELTV
	 AdvzgjH8brz6xRzsBma/qjgfv1MfelHPaptP/dy8qX2XZjRLtvqQWRkHIM/quKkMfdoh0
	 s+VuizfeL9pfgQLiwLwLesiCngyui7sk0A/0UPVCVoFi7rldNqH5fysrcSLIASwW4jFVs
	 2ZdcZmmw1a7mgT68XMTC/50s/xjRkMLNYVmMn8esybC+4R65Egu3hZaF7ep9Z53THTeby
	 z6eCRhWD4d0DB/CS/aMrVGEHmpb6fOEElZJqwzlEklx6QW41PZolIVjFecF37vMbPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c1zUt8m/YJCP3v9k4A+nR6wkOjYbDPxLHxmVJkO5ykU=;
	b=tkb5VO2u5CRgsEmfhcoAB4sj49gRdwlEh8LbZfofQ8nTKModjWNExx6ENeEScSiBJiLW
	 mAre1xe7OWayJwJQYM09G9U7U2DPASJAFAIezCFphJKZJCpT8mHoDXx5dvzE0VPDRPFC5
	 55VR6ewtNLx3zaaQNeUfPcKjX9HzmqG4b768+yO8xFVLoeYdmqXLkIiygUN4HibeaskOW
	 1HFZ92m++8WdGmh0QiRDQXkWP6Ybbwgksyp8jGVm5CXAoMKIUOCpphQu1kWuuTcAaSPrs
	 NpfpGQ3u02zfFvKyq8G2E/nfLtahzBa8LUEB8+LzoaFu8DErCYu2iQBS5yRRHN4j7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiQ5HJt1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C60606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiQ5HJt1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE6D1F01565;
	Wed, 16 Dec 2026 11:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421668;
	bh=c1zUt8m/YJCP3v9k4A+nR6wkOjYbDPxLHxmVJkO5ykU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HiQ5HJt1PwacVjMDgdvRZfj1zvbm6W0mjb9y/DiVW1abSvfnV+pw55bVwMZj3RyPq
	 zvkCbDwr+cS/1HK7jjP2q/7HG7kqHwBW8vE6xyZ8fk+P2Z3FEIKg+Bc/VAy8Tgofez
	 4+vTHjxi5llDEg6yx6r6+gjdG+CQTzuthRy+jNYSHM9tdfzC2yzQ0ciYqDaxZDurYh
	 5Wa4GXcejwxFr8Pccfvtle6WJP7Jaw81V5CTW6FOJmlKuWKO3J2VokR7xnjdbMFn+q
	 Gnc41x7mnAzJVUiDCjd8oYj/O+U5n2fEE6pw0JZNIlTZ023JrY9ODc4MHMpzIcVUI9
	 hzDG5wtox75ww==
Message-ID: <sashiko-outbox-272924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv2 bpf-next 5/6] selftests/bpf: Add section-relative
 address to bpftool btf dump test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Olsa" <jolsa@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216114153.1076562-6-jolsa@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-6-jolsa@kernel.org>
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
Date: Wed, 16 Dec 2026 11:47:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: mk_loc_btf() fails to build due to missing
  libbpf API
- [Medium] selftests/bpf: test_loc_dump() expects unimplemented bpftool
  format
- [Low] selftests/bpf: mk_loc_btf() uses named LOC_PARAM rejected by
  kernel
--

commit c1ce2f88040212a67814f9cb1a82b1047abd1d59
Author: Jiri Olsa <jolsa@kernel.org>

selftests/bpf: Add section-relative address to bpftool btf dump test

This commit adds a named BTF_KIND_LOC_PARAM representing a section-relative
address to the bpftool BTF location dump selftest and updates the expected
dump output for LOC_PARAM, LOC_PROTO, and LOCSEC.

> diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/=
tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> index 3600e7eff992a..8ba540d18ce13 100644
> --- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> +++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> @@ -202,6 +202,10 @@ static struct btf *mk_legacy_arena_split_btf(void)
> =20
>  static struct btf *mk_loc_btf(void)
>  {
> +	LIBBPF_OPTS(btf_loc_param_opts, data_opts,
> +		.name =3D ".data",
> +		.flags =3D BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
> +	);
>  	struct btf *btf;
> =20
>  	btf =3D btf__new_empty();

[Severity: Medium]
Can bpftool_btf_dump.c compile at this commit without the libbpf API that
defines struct btf_loc_param_opts and btf__add_loc_param_opts()?

In tools/lib/bpf/btf.h and tools/lib/bpf/btf.c, only btf__add_loc_param()
exists, and neither struct btf_loc_param_opts nor btf__add_loc_param_opts()
is declared, implemented, or exported in libbpf.map.  Building BPF selftests
at this commit fails to compile and link, breaking bisectability.

[ ... ]

> @@ -239,6 +244,11 @@ static struct btf *mk_loc_btf(void)
>  			    BTF_LOC_PARAM_SIGNED);
>  	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
>  	btf__add_loc_param_value(btf, -0x20);
> +	/* The address relative to the section, stored in the type name. */
> +	btf__add_loc_param_opts(btf, 8, &data_opts);
> +	btf__add_loc_param_value(btf, 0x40);
> +	btf__add_loc_param_value(btf, 0);
> +
>  	btf__add_loc_proto(btf);

[Severity: Low]
Does encoding a section name in BTF_KIND_LOC_PARAM.name_off match the
current kernel BTF verifier and specification?

btf_loc_param_check_meta() in kernel/bpf/btf.c currently rejects any
BTF_KIND_LOC_PARAM with a non-zero t->name_off with -EINVAL, and
Documentation/bpf/btf.rst mandates name_off =3D=3D 0.  This test encodes a =
BTF
format that the kernel currently rejects.

[ ... ]

> @@ -433,15 +445,17 @@ static void test_loc_dump(const char *btf_path)
>  		"[7] LOC_PARAM '(anon)' size=3D8 flags=3D0x6 vlen=3D2 values=3D'addres=
s 0x123456789abcdef0'\n"
>  		"[8] LOC_PARAM '(anon)' size=3D8 flags=3D0x2 vlen=3D2 values=3D'const =
0xdeadbeeffeedface'\n"
>  		"[9] LOC_PARAM '(anon)' size=3D8 flags=3D0x39 vlen=3D2 values=3D'*(fbr=
eg - 0x20)'\n"
> -		"[10] LOC_PROTO '(anon)' vlen=3D6\n"
> +		"[10] LOC_PARAM '.data' size=3D8 flags=3D0x6 vlen=3D2 values=3D'addres=
s .data+0x40'\n"
> +		"[11] LOC_PROTO '(anon)' vlen=3D7\n"
>  		"\ttype_id=3D4 value=3D'reg1'\n"
>  		"\ttype_id=3D5 value=3D'*(reg2 + 0x10)'\n"
>  		"\ttype_id=3D6 value=3D'fbreg - 0x10'\n"
>  		"\ttype_id=3D7 value=3D'address 0x123456789abcdef0'\n"
>  		"\ttype_id=3D8 value=3D'const 0xdeadbeeffeedface'\n"
>  		"\ttype_id=3D9 value=3D'*(fbreg - 0x20)'\n"
> -		"[11] LOCSEC 'inline.text' vlen=3D1\n"
> -		"\tfunc=3D'foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10]=
, arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 =
[*(fbreg - 0x20)])' func_type_id=3D3 loc_proto_type_id=3D10 offset=3D64\n";
> +		"\ttype_id=3D10 value=3D'address .data+0x40'\n"
> +		"[12] LOCSEC 'inline.text' vlen=3D1\n"
> +		"\tfunc=3D'foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10]=
, arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 =
[*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3D3 loc_proto_t=
ype_id=3D11 offset=3D64\n";

[Severity: Medium]
Will test_loc_dump() pass against the in-tree bpftool?

In tools/bpf/bpftool/btf.c, btf_loc_param_str() does not receive a struct
btf pointer and never resolves t->name_off, so for BTF_LOC_PARAM_ADDR |
BTF_LOC_PARAM_CONST it outputs "address 0x40" instead of
"address .data+0x40".  Without the prerequisite bpftool formatting change,
ASSERT_TEXT_EQ() fails on the LOC_PARAM, LOC_PROTO, and LOCSEC lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216114153.1076=
562-6-jolsa@kernel.org?part=3D1
