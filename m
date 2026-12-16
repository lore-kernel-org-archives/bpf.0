Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458600;
	b=RqiDSHxVWmP3w2f8ALIekacX9NOZi/OLM03deU+6PQrye84v1yzAM6S43S64ux9eNdSM
	 hnbRB+Ek95KTDvzMeWCt/2trukliGj9EJSY3OAXW4BFXMWvw5IFAanX/oi07+eIl005bE
	 0Rbd4UzPv3rojFuTWxEwdB7QZtYvIuqbF4l8QY2sJlnXwipQPo0Loz/9uZmoy0hhqg4Gb
	 4czmWJ1cB21DU44qg121lqWWvqBOCWfsDbar6U8vBUW/XRlR5Q8Z+ckXti+jKH7h42wv5
	 YTXodsT4WFxHn/7yDymLMgOtSEc2QYNmXAXp4mVJIpVNXvZIRUCms4TOAb8QUfyYJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458600;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KgzyORqlc51KM4TeyKsE+dKAI1H98yQyVyHx7DvVAbI=;
	b=rqxaelBtzJ0WQm9uUnQhOeTEXhvsxe/dvRPqqSsfn/wFcvqBwUHpsGbOcO/AvmjJ7rSm
	 DJQql0PC2HWB8YY/StdXRX+DPAj2uqmrU/MHhLny4XqMqSRYGt2GHG2BjfltpH5uW7nMM
	 annEg9JKQpWe5RvccMRzQg9DPrAmM5h69QzaN0dW3yNPgyQz92PJNniPasutFGXaJJYKv
	 JwTMHTmY1YbTLZTSA0nGOyEaxmeFuTyypPz+mrbpm++0jbCVv/QTai3BKKsj7bFfoKA+4
	 Wg9/lMeDNdM/ADyuTCMHEbVjvRJva34muX3PW6KI/qlSiIHNNZjhTHZ2nbCRGL9ZJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GqBBbt+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86FF606A326
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqBBbt+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9E81F00936;
	Wed, 16 Dec 2026 22:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458600;
	bh=KgzyORqlc51KM4TeyKsE+dKAI1H98yQyVyHx7DvVAbI=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=GqBBbt+/NNwgpjluizwbYWmEYZym7VTZ9NwRZqCgNFPlVIwt9naSQbUr1/Cd97BPz
	 vinmCjIazWQIGzXm/1JsywTfuMlP34ecY8enJOYcFt1xuvaSwOCOTLQDF9K+G4mGe+
	 /vNRvqt3hgHX8eBRDdqpbGn25sHKDIUDMeQACXKihqR81eSPYckXbti6vJ2+1w4bKR
	 vRq3JdaHEgZSQ2U1MQiDty+ofqHycbjUPAKos1VfHryaIQvq5/5mwGSAS1lZrAFGkk
	 5yw8XgzpPiru3stQF1lMgIwrU/ncCaMPjmIc8hRN4OF/57ClI6WxbTb4rBOVItXNj+
	 3z1yMdLRCbBVQ==
Message-ID: <c4d9f403-36a3-4946-abe0-efc86f741d98@kernel.org>
Date: Wed, 16 Dec 2026 22:03:15 +0000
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
Subject: Re: [PATCH bpf-next 1/2] libbpf: Do not merge FUNCs of split BTF into
 base BTF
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
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261216120606.15089-1-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 12:06 PM, Anton Protopopov wrote:
> btf__dedup() merges a FUNC of split BTF into a FUNC of base BTF with
> the same name and prototype. In the BTF of a module such a FUNC
> describes a function of the module and not the one of vmlinux. The
> fmod_ret scan of resolve_btfids walks only the types of the module and
> never tags it, so the function is never modifiable. Keep the FUNCs of
> split BTF. FUNCs within split BTF are still deduplicated. The new
> option merge_base_funcs restores the old behaviour.
> 
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Acked-by: Alan Maguire <almagui@kernel.org>

Changes look good; great idea to avoid merging by default!
> ---
>  tools/lib/bpf/btf.c | 10 +++++++++-
>  tools/lib/bpf/btf.h |  8 +++++++-
>  2 files changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b..54d575ca9bfe 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -4309,6 +4309,8 @@ struct btf_dedup {
>  	 * BTF is considered to be immutable.
>  	 */
>  	bool hypot_adjust_canon;
> +	/* Merge FUNCs of split BTF into identical FUNCs of base BTF */
> +	bool merge_base_funcs;
>  	/* Various option modifying behavior of algorithm */
>  	struct btf_dedup_opts opts;
>  	/* temporary strings deduplication state */
> @@ -4401,6 +4403,7 @@ static struct btf_dedup *btf_dedup_new(struct btf *btf, const struct btf_dedup_o
>  
>  	d->btf = btf;
>  	d->btf_ext = OPTS_GET(opts, btf_ext, NULL);
> +	d->merge_base_funcs = OPTS_GET(opts, merge_base_funcs, false);
>  
>  	d->dedup_table = hashmap__new(hash_fn, btf_dedup_equal_fn, NULL);
>  	if (IS_ERR(d->dedup_table)) {
> @@ -4939,12 +4942,17 @@ static int btf_dedup_prep(struct btf_dedup *d)
>  		case BTF_KIND_LOCSEC:
>  			/* VAR DATASEC and LOCSEC are never hash/deduplicated */
>  			continue;
> +		case BTF_KIND_FUNC:
> +			/* A FUNC of split BTF can't resolve to one which isn't hashed */
> +			if (!d->merge_base_funcs)
> +				continue;
> +			h = btf_hash_common(t);
> +			break;
>  		case BTF_KIND_CONST:
>  		case BTF_KIND_VOLATILE:
>  		case BTF_KIND_RESTRICT:
>  		case BTF_KIND_PTR:
>  		case BTF_KIND_FWD:
> -		case BTF_KIND_FUNC:
>  		case BTF_KIND_FLOAT:
>  		case BTF_KIND_TYPE_TAG:
>  			h = btf_hash_common(t);
> diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
> index d74c92056f0f..fd8284ac2ee0 100644
> --- a/tools/lib/bpf/btf.h
> +++ b/tools/lib/bpf/btf.h
> @@ -294,9 +294,15 @@ struct btf_dedup_opts {
>  	struct btf_ext *btf_ext;
>  	/* force hash collisions (used for testing) */
>  	bool force_collisions;
> +	/*
> +	 * merge FUNCs of split BTF into identical FUNCs of base BTF; by
> +	 * default split BTF keeps its own FUNCs, as they describe other
> +	 * functions than those of base BTF
> +	 */
> +	bool merge_base_funcs;
>  	size_t :0;
>  };
> -#define btf_dedup_opts__last_field force_collisions
> +#define btf_dedup_opts__last_field merge_base_funcs
>  
>  LIBBPF_API int btf__dedup(struct btf *btf, const struct btf_dedup_opts *opts);
>  

