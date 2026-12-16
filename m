Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435081;
	b=t+wDmoWpBv0f8lkf9dbZo6VNrZDcCdcuzBFb18y1tblFV+KEvMPh+jv5BJObyELWXuPM
	 kL4VnUC2+GAAHNa40yZkzsWMR2O0/+rsFL+i2Z1uD8WBVgf0JGLWKXGx6eRi55kd0Jrde
	 AMWQVc/j0MuUYTg7/8bE8W/WRwNpDO7x84Z2fYkj+0ZUntyX14Y8LalWwPlOAqUSAjkS6
	 benxaix/w+930MMTaSFRKDkT4m91b6wW45v3waTD6FG+4nyQEWTJ9KDBLabRErUFNC5NV
	 j6TY5LR41oNBVND212oOUdL9YVl/3XA71pQDzcUL3/Zpt2SeVCxJ4G8/uRiF8XHNTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435081;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4OIT62Rb+EIqPOV48k+vDVAvmi/Dj3GBwStLKCzPIvo=;
	b=G18yNW7wdcaOmILbvBd2pY+RGEr0poK9dZz5hqUKg6rwL15t8vs4xARPEJ/g+RiTomEo
	 ZDxykeZaNWIkHoHJHux86bVTpjNngiB4h5darupmgDJbswPmGIkAxYH4sMlwCgZo5ktLD
	 vcfxuX9UPrGz1waNOoOjkqVff30zDlXl6s2H1TpIqHneqlLvGCimB+70FDGaSLigRsH5k
	 d/AIuDODCwtBrD5gWpT33zYukxIA3fspovhI7f7vnlrjG7jU8WeP8yFlapgT5vmQLHP0s
	 1x2dHVzBo422z3tVcBfS+5cnwPkGMuhex+pV/x0AJsJAnVb1SGj03amLBq3IzAxgq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGVIOBxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0595606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGVIOBxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3F01F01565;
	Wed, 16 Dec 2026 15:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435081;
	bh=4OIT62Rb+EIqPOV48k+vDVAvmi/Dj3GBwStLKCzPIvo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kGVIOBxd3QEIukuDFjYGHFY8204Q35AGhSg1e+Dnw2n6xR/y8YiUx/ykvJDk+yR2a
	 WQI7X+naRF0X+fUfyQzYH63b/G7FoS3KDmwGZdB6Jft2fg5c5MwqyXN2tCiZYSANkv
	 7TpVJRHTm2BACpBGAmwy6pH4TiVVoayOtN8FB1K8Kz1LXlgVywzNDfSAkPobSITLkq
	 Wsxm4f4uCqmy2WzNmy0P5FEcUjofR1/Fv8+e4+Mw1hBYAcygHE6eZCjE+4ldmI60yq
	 uzj6wyO/Uje6j5grRE/PvVFJrA6yK+bZ3EBGV7cClTl4UMNN7Tdi9k7QkbSZ6V4lDP
	 ygi8e7of5hD5A==
Message-ID: <90a700b1-ee00-4957-a9d6-1d844ac10d44@kernel.org>
Date: Wed, 16 Dec 2026 15:31:17 +0000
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
Subject: Re: [PATCHv2 bpf-next 6/6] selftests/bpf: Add dereferenced address to
 bpftool btf dump test
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-7-jolsa@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261216114153.1076562-7-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 11:41 AM, Jiri Olsa wrote:
> Add dereferenced address locations to the bpftool btf dump test and
> check they are displayed as dereference of the address:
> 
>   [11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'
>   [12] LOC_PARAM '(anon)' size=8 flags=0x16 vlen=2 values='*(address 0x1000)'
> 
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>

Acked-by: Alan Maguire <almagui@kernel.org>

> ---
>  .../bpf/prog_tests/bpftool_btf_dump.c         | 33 ++++++++++++++++---
>  1 file changed, 28 insertions(+), 5 deletions(-)
> 
> diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> index 8ba540d18ce1..1325862df644 100644
> --- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> +++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> @@ -206,6 +206,11 @@ static struct btf *mk_loc_btf(void)
>  		.name = ".data",
>  		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
>  	);
> +	LIBBPF_OPTS(btf_loc_param_opts, bss_opts,
> +		.name = ".bss",
> +		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
> +			 BTF_LOC_PARAM_DEREF,
> +	);
>  	struct btf *btf;
>  
>  	btf = btf__new_empty();
> @@ -221,6 +226,8 @@ static struct btf *mk_loc_btf(void)
>  	btf__add_func_param(btf, "arg5", 1);
>  	btf__add_func_param(btf, "arg6", 1);
>  	btf__add_func_param(btf, "arg7", 1);
> +	btf__add_func_param(btf, "arg8", 1);
> +	btf__add_func_param(btf, "arg9", 1);
>  	btf__add_func(btf, "foo", BTF_FUNC_STATIC, 2);
>  
>  	btf__add_loc_param(btf, 4, BTF_LOC_PARAM_REG);
> @@ -248,6 +255,14 @@ static struct btf *mk_loc_btf(void)
>  	btf__add_loc_param_opts(btf, 8, &data_opts);
>  	btf__add_loc_param_value(btf, 0x40);
>  	btf__add_loc_param_value(btf, 0);
> +	/* The value stored at the address. */
> +	btf__add_loc_param_opts(btf, 4, &bss_opts);
> +	btf__add_loc_param_value(btf, 0x20);
> +	btf__add_loc_param_value(btf, 0);
> +	btf__add_loc_param(btf, 8, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
> +			   BTF_LOC_PARAM_DEREF);
> +	btf__add_loc_param_value(btf, 0x1000);
> +	btf__add_loc_param_value(btf, 0);
>  
>  	btf__add_loc_proto(btf);
>  	btf__add_loc_proto_param(btf, 4);
> @@ -257,8 +272,10 @@ static struct btf *mk_loc_btf(void)
>  	btf__add_loc_proto_param(btf, 8);
>  	btf__add_loc_proto_param(btf, 9);
>  	btf__add_loc_proto_param(btf, 10);
> +	btf__add_loc_proto_param(btf, 11);
> +	btf__add_loc_proto_param(btf, 12);
>  	btf__add_locsec(btf, "inline.text");
> -	btf__add_locsec_loc(btf, 3, 11, 64);
> +	btf__add_locsec_loc(btf, 3, 13, 64);
>  
>  	return btf;
>  }
> @@ -430,7 +447,7 @@ static void test_loc_dump(const char *btf_path)
>  {
>  	const char expected[] =
>  		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED\n"
> -		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=7\n"
> +		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=9\n"
>  		"\t'arg1' type_id=1\n"
>  		"\t'arg2' type_id=1\n"
>  		"\t'arg3' type_id=1\n"
> @@ -438,6 +455,8 @@ static void test_loc_dump(const char *btf_path)
>  		"\t'arg5' type_id=1\n"
>  		"\t'arg6' type_id=1\n"
>  		"\t'arg7' type_id=1\n"
> +		"\t'arg8' type_id=1\n"
> +		"\t'arg9' type_id=1\n"
>  		"[3] FUNC 'foo' type_id=2 linkage=static\n"
>  		"[4] LOC_PARAM '(anon)' size=4 flags=0x8 vlen=1 values='reg1'\n"
>  		"[5] LOC_PARAM '(anon)' size=8 flags=0x38 vlen=2 values='*(reg2 + 0x10)'\n"
> @@ -446,7 +465,9 @@ static void test_loc_dump(const char *btf_path)
>  		"[8] LOC_PARAM '(anon)' size=8 flags=0x2 vlen=2 values='const 0xdeadbeeffeedface'\n"
>  		"[9] LOC_PARAM '(anon)' size=8 flags=0x39 vlen=2 values='*(fbreg - 0x20)'\n"
>  		"[10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'\n"
> -		"[11] LOC_PROTO '(anon)' vlen=7\n"
> +		"[11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'\n"
> +		"[12] LOC_PARAM '(anon)' size=8 flags=0x16 vlen=2 values='*(address 0x1000)'\n"
> +		"[13] LOC_PROTO '(anon)' vlen=9\n"
>  		"\ttype_id=4 value='reg1'\n"
>  		"\ttype_id=5 value='*(reg2 + 0x10)'\n"
>  		"\ttype_id=6 value='fbreg - 0x10'\n"
> @@ -454,8 +475,10 @@ static void test_loc_dump(const char *btf_path)
>  		"\ttype_id=8 value='const 0xdeadbeeffeedface'\n"
>  		"\ttype_id=9 value='*(fbreg - 0x20)'\n"
>  		"\ttype_id=10 value='address .data+0x40'\n"
> -		"[12] LOCSEC 'inline.text' vlen=1\n"
> -		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3 loc_proto_type_id=11 offset=64\n";
> +		"\ttype_id=11 value='*(address .bss+0x20)'\n"
> +		"\ttype_id=12 value='*(address 0x1000)'\n"
> +		"[14] LOCSEC 'inline.text' vlen=1\n"
> +		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40], arg8 [*(address .bss+0x20)], arg9 [*(address 0x1000)])' func_type_id=3 loc_proto_type_id=13 offset=64\n";
>  	char *dump;
>  
>  	dump = dump_raw(btf_path);

