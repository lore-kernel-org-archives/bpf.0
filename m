Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458918;
	b=V/5o9hjHSg7Gx+xH+FcMdXMq/hnngbp5o218D4qC5LPZf3h9gy5dZqTA5BI0znQwIkJi
	 i8jeV/m/vlZSjxGG+5jMMLi1TyvNpSv65Yw370ZOHbTJ8bVEvDLcznkUXtDOtSPF6Llm7
	 Z8Y1yLernegA+PfGpRh9s5ZVDwjfVspBNK31vOxQE49s5ICqyGeAoK2EqXn0spg/1Z9K4
	 rH+r6uU+A3m5Rcy2GJHYCpv5dansWEC8IGLsbhLTbAn2TcidYmkk4vyRglQVKDrC1mqkF
	 /GesSaKux59KsZr70wKHK9O686oX0l2VHXAU0PPxUpHPyYL0s9xSyNfQuePkIkfuhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458918;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jHx28uDxuI4YA1olhtaYjZpnWT7Pa6kxZpXSQsd9QBo=;
	b=rPPBZe7Y7/PDOWy4mRrUW/4GeCi4xEGCXFDAbx8LIxAupr/7zNQQW5JpCCL5hu7s758D
	 WlNxocbCN+2LS+3OztYxf4sMgEmQ7A+erriKZvaCCXPljr8p45qUQ7ELglZcOV2ihTt8b
	 p64dFiviEV4OuN4kOwQi/7pHWXKe38W0xOp6hBihFUOe3DtuJBwcTr5giUatVNcqdB3D6
	 nVp/bTN1u3pB5+SsJ53Y38Y7G+qRv00t/8OcLZpTMhCs48bsVLT3M2wMbIzhlkJVuiLLe
	 hJEACPmgTpaR42XUJ1PMv553yaLK3ETc3+Hkmq4Zz7YS1rvpUnwq6pO0NsryUuj5iVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGPiZwie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A2606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGPiZwie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B9F1F00936;
	Wed, 16 Dec 2026 22:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458917;
	bh=jHx28uDxuI4YA1olhtaYjZpnWT7Pa6kxZpXSQsd9QBo=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=VGPiZwielik/quVJxp7TzGZ/WGTaMT6LjglMZQl1ohDVNHKsjTkFQariRgc/C5ZRV
	 kXTwSBNmuXh2UZi6xzCTi8SC5ylJKJrSJtz38vW9uAfmHgFzVRT5x1sIdHWD+lsC/V
	 DWTc62GMDC44LJqVUS+FSSRM9X++DdbDjgh3YGTZHkgxO2MC7euwnwFo8pd+h7cFSx
	 cWqEZa9rG26/b8VaOJLI4JBhEPfkQHMYz0s/OYBd69ZQym7r2R5a910dDB/GLbc0F+
	 sAM/CZS0ZJWn0pEAjr/ozhqA5Kp5HcH1VX7VTlszssWql6Xndtl2ojOG8tlP/CyYj8
	 zgVxx+eb7X/tA==
Message-ID: <66658706-a54e-4b46-9e7e-81c3eb5285f5@kernel.org>
Date: Wed, 16 Dec 2026 22:08:33 +0000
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
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test FUNCs of split BTF in
 dedup
To: Anton Protopopov <a.s.protopopov@gmail.com>, bpf@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Alan Maguire <alan.maguire@oracle.com>
References: <20261216120606.15089-1-a.s.protopopov@gmail.com>
 <20261216120606.15089-2-a.s.protopopov@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261216120606.15089-2-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 12:06 PM, Anton Protopopov wrote:
> Check that btf__dedup() keeps a FUNC of split BTF which is identical
> to a FUNC of base BTF, merges duplicate FUNCs within split BTF, and
> merges into base BTF with merge_base_funcs.
> 
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Acked-by: Alan Maguire <almagui@kernel.org>

if a respin is needed, one small suggestion below, otherwise don't worry.

> ---
>  .../bpf/prog_tests/btf_dedup_split.c          | 77 +++++++++++++++++++
>  1 file changed, 77 insertions(+)
> 
> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> index 5c15a6b7f4fb..5e0feaf46d17 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
> @@ -668,6 +668,81 @@ static void test_split_loc(void)
>  	btf__free(btf1);
>  }
>  
> +static struct btf *btf_new_split_funcs(struct btf *base)
> +{
> +	struct btf *btf;
> +
> +	btf = btf__new_empty_split(base);
> +	if (!ASSERT_OK_PTR(btf, "empty_split_btf"))
> +		return NULL;
> +
> +	if (!ASSERT_EQ(btf__add_func_proto(btf, 1), 4, "split_proto") ||
> +	    !ASSERT_OK(btf__add_func_param(btf, "p1", 1), "split_param") ||
> +	    !ASSERT_EQ(btf__add_func(btf, "foo", BTF_FUNC_STATIC, 4), 5, "split_foo1") ||
> +	    !ASSERT_EQ(btf__add_func(btf, "foo", BTF_FUNC_STATIC, 4), 6, "split_foo2") ||
> +	    !ASSERT_EQ(btf__add_func(btf, "bar", BTF_FUNC_STATIC, 4), 7, "split_bar")) {
> +		btf__free(btf);
> +		return NULL;
> +	}
> +
> +	return btf;
> +}
> +
> +static void test_split_funcs(void)
> +{
> +	LIBBPF_OPTS(btf_dedup_opts, opts, .merge_base_funcs = true);
> +	struct btf *btf1, *btf2 = NULL;
> +	int err;
> +
> +	btf1 = btf__new_empty();
> +	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
> +		return;
> +
> +	if (!ASSERT_EQ(btf__add_int(btf1, "int", 4, BTF_INT_SIGNED), 1, "base_int") ||
> +	    !ASSERT_EQ(btf__add_func_proto(btf1, 1), 2, "base_proto") ||
> +	    !ASSERT_OK(btf__add_func_param(btf1, "p1", 1), "base_param") ||
> +	    !ASSERT_EQ(btf__add_func(btf1, "foo", BTF_FUNC_STATIC, 2), 3, "base_foo"))
> +		goto cleanup;
> +
> +	/* Split BTF keeps its own foo, but only one */
> +	btf2 = btf_new_split_funcs(btf1);
> +	if (!btf2)
> +		goto cleanup;
> +	err = btf__dedup(btf2, NULL);
> +	if (!ASSERT_OK(err, "btf_dedup"))
> +		goto cleanup;
> +
> +	VALIDATE_RAW_BTF(
> +		btf2,
> +		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
> +		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=1\n"
> +		"\t'p1' type_id=1",
> +		"[3] FUNC 'foo' type_id=2 linkage=static",
> +		"[4] FUNC 'foo' type_id=2 linkage=static",
> +		"[5] FUNC 'bar' type_id=2 linkage=static");
> +	btf__free(btf2);
> +
> +	/* With merge_base_funcs foo of split BTF is merged into the one of base */
> +	btf2 = btf_new_split_funcs(btf1);
> +	if (!btf2)
> +		goto cleanup;
> +	err = btf__dedup(btf2, &opts);
> +	if (!ASSERT_OK(err, "btf_dedup_merge_base_funcs"))
> +		goto cleanup;
> +
> +	VALIDATE_RAW_BTF(
> +		btf2,
> +		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
> +		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=1\n"
> +		"\t'p1' type_id=1",
> +		"[3] FUNC 'foo' type_id=2 linkage=static",
> +		"[4] FUNC 'bar' type_id=2 linkage=static");
> +

to make the test a bit smaller, you could always dedup btf2 without recreating it
I guess; you could also then haul the btf_new_split_funcs() code into the test
case directly.

> +cleanup:
> +	btf__free(btf2);
> +	btf__free(btf1);
> +}
> +
>  void test_btf_dedup_split()
>  {
>  	if (test__start_subtest("split_simple"))
> @@ -682,4 +757,6 @@ void test_btf_dedup_split()
>  		test_split_module();
>  	if (test__start_subtest("split_loc"))
>  		test_split_loc();
> +	if (test__start_subtest("split_funcs"))
> +		test_split_funcs();
>  }

