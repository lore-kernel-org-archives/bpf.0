Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507440;
	b=vFY7+p75RlADK9y0DezSKxLITnFaKATZnhbvDTjVJeM3oMdbjqXAtHa7uiWRVAz10NS0
	 h4s6jmaTvOzcZ4i6ZjRSS2yg4ZvEfjF5CcfSfeADzzrxBbG8Oh8XebKVg7K77WWUQ4STO
	 rMwLwodgWQRv8IN5ZaouqkV/lOcPk+LdyO+6uCR9NFWYX2T+uJQI6yfgvZ7C+TZP9bPyk
	 NOMqfweFlOMbMLwfPBFs6d0x6yppje1b68HyjAl26Edf3JqFhzF2oYo5EiN5/a6SGFkHx
	 FC5+vgzJj25CDSt2jZ7eGNREAbiOqNHf7ty0xvgJSWTb0ex+gxsdwGMeXpe0f/MeNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507440;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ysyzz8qDkUvRjEw+/7A10kRlB/LAlUkTh8ItGtCN9o=;
	b=wD6ClQS6MRkc8GjdFIO07TBBG1O5WoHksDNVwt14G7kC05rPtBPslqi3ajWxHHh6a1pl
	 o5Ytg+XfnUBOz2ntb0W2Csaof10E+s6lZG8TNCC/ryV9mvzFjnv+2M+DLZda2zRyiaEa2
	 3So6bPO/1/sivoQKkqbDnMC2Ix6mXgPBvG9/ARTG70ML1Xb3zb65Apm2ZOUM9DTKv4Wd2
	 lnRog/gIlNWSYAu+WpWjiqgJ04Je4XKtee7RHUp7/C7ez1XPCzeYPwTG4RGTZM1IlEe98
	 bKyo8vXndXl2mDpvIZkMnSP8JemTBDZ7eLZWrFkM8Y4Hdj352bv/d78ZuPqptFG4Gng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lkd5Ti0T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C556606A32E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lkd5Ti0T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9FB1F0156E;
	Thu, 17 Dec 2026 11:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507439;
	bh=2ysyzz8qDkUvRjEw+/7A10kRlB/LAlUkTh8ItGtCN9o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Lkd5Ti0TQRkrCQflX3EMqhNkQkcpbfG+tkFr8vv0zW8n9wzlJAj/HdunbpIbDuoZt
	 tfpjHQevduMl8N4gujHRj5i8PIJ/FbG5bEj74xJ5SsBOizfSeE9h8OwEv2wV0qTFhO
	 TxRW/vCMvRmZki3HSCTjcgREE8A6H6C0TwZlGs2eg9cTHFnc8o/IgnaVWqpa8YZuZm
	 qsXE18TGhI4s615cs+CwJ/b0g1r7R0dz4yTe2oT64gEiwqw8Wbmyu1KBxOzqtrj87S
	 v4oruwIU2OvyE0sjRE9odbtGuKVztgHmh1G+ksOxbGsOinX8QZEaOKUUCQIqvSOlZ/
	 UxkfZAKKY5PaA==
Message-ID: <b425938c-d09b-4305-9b11-7466ca959e7a@kernel.org>
Date: Thu, 17 Dec 2026 11:37:15 +0000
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
Subject: Re: [PATCH bpf-next] libbpf: Make flags a parameter of
 btf__add_loc_param_opts
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261217093539.1178532-1-jolsa@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261217093539.1178532-1-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:35 AM, Jiri Olsa wrote:
> The location flags are not optional, BTF_KIND_LOC_PARAM makes no sense
> without them. Move them from struct btf_loc_param_opts to the function
> parameter, same as in btf__add_loc_param.
> 
> Suggested-by: Alan Maguire <almagui@kernel.org>
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>

Acked-by: Alan Maguire <almagui@kernel.org>

Thanks!

> ---
> Follow up for https://lore.kernel.org/bpf/179747820615.2093285.10030094818721959076.git-patchwork-notify@kernel.org/T/#t
> 
>  tools/lib/bpf/btf.c                             | 14 +++++---------
>  tools/lib/bpf/btf.h                             |  6 ++----
>  .../selftests/bpf/prog_tests/bpftool_btf_dump.c | 17 ++++++-----------
>  3 files changed, 13 insertions(+), 24 deletions(-)
> 
> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index b94d9ef8853e..3d6526237c9b 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -3414,12 +3414,12 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
>  }
>  
>  /*
> - * Append new BTF_KIND_LOC_PARAM with specified size.  Values are added via
> - * btf__add_loc_param_value().
> + * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
> + * added via btf__add_loc_param_value().
>   *
>   * - *byte_sz* - size of the type, in bytes (1 through 16);
> + * - *flags* - combination of enum btf_loc_param_flags values;
>   * - *opts* - optional settings:
> - *   - *flags* - combination of enum btf_loc_param_flags values;
>   *   - *name* - name of the ELF section the address is relative to, allowed
>   *     only for BTF_LOC_PARAM_ADDR location, can be NULL or empty;
>   *
> @@ -3427,14 +3427,13 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
>   *   -  >0, type ID of newly added BTF type;
>   *   - <0, on error.
>   */
> -int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
> +int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz, __u32 flags,
>  			    const struct btf_loc_param_opts *opts)
>  {
>  	struct btf_loc_param *p;
>  	struct btf_type *t;
>  	int sz, err, name_off = 0;
>  	const char *name;
> -	__u32 flags;
>  
>  	if (!OPTS_VALID(opts, btf_loc_param_opts))
>  		return libbpf_err(-EINVAL);
> @@ -3443,7 +3442,6 @@ int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
>  		return libbpf_err(-EINVAL);
>  
>  	name = OPTS_GET(opts, name, NULL);
> -	flags = OPTS_GET(opts, flags, 0);
>  
>  	/* only the address can have a name */
>  	if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
> @@ -3487,9 +3485,7 @@ int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
>   */
>  int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
>  {
> -	LIBBPF_OPTS(btf_loc_param_opts, opts, .flags = flags);
> -
> -	return btf__add_loc_param_opts(btf, byte_sz, &opts);
> +	return btf__add_loc_param_opts(btf, byte_sz, flags, NULL);
>  }
>  
>  /*
> diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
> index dae47b16cf5d..cc1556c10f18 100644
> --- a/tools/lib/bpf/btf.h
> +++ b/tools/lib/bpf/btf.h
> @@ -281,13 +281,11 @@ struct btf_loc_param_opts {
>  	size_t sz;
>  	/* name of the ELF section the BTF_LOC_PARAM_ADDR address is relative to */
>  	const char *name;
> -	/* combination of enum btf_loc_param_flags values */
> -	__u32 flags;
>  	size_t:0;
>  };
> -#define btf_loc_param_opts__last_field flags
> +#define btf_loc_param_opts__last_field name
>  
> -LIBBPF_API int btf__add_loc_param_opts(struct btf *btf, __u32 size,
> +LIBBPF_API int btf__add_loc_param_opts(struct btf *btf, __u32 size, __u32 flags,
>  				       const struct btf_loc_param_opts *opts);
>  
>  LIBBPF_API int btf__add_loc_param_value(struct btf *btf, __u32 value);
> diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> index 1325862df644..a24874c8a168 100644
> --- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> +++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> @@ -202,15 +202,8 @@ static struct btf *mk_legacy_arena_split_btf(void)
>  
>  static struct btf *mk_loc_btf(void)
>  {
> -	LIBBPF_OPTS(btf_loc_param_opts, data_opts,
> -		.name = ".data",
> -		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
> -	);
> -	LIBBPF_OPTS(btf_loc_param_opts, bss_opts,
> -		.name = ".bss",
> -		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
> -			 BTF_LOC_PARAM_DEREF,
> -	);
> +	LIBBPF_OPTS(btf_loc_param_opts, data_opts, .name = ".data");
> +	LIBBPF_OPTS(btf_loc_param_opts, bss_opts, .name = ".bss");
>  	struct btf *btf;
>  
>  	btf = btf__new_empty();
> @@ -252,11 +245,13 @@ static struct btf *mk_loc_btf(void)
>  	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
>  	btf__add_loc_param_value(btf, -0x20);
>  	/* The address relative to the section, stored in the type name. */
> -	btf__add_loc_param_opts(btf, 8, &data_opts);
> +	btf__add_loc_param_opts(btf, 8, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
> +				&data_opts);
>  	btf__add_loc_param_value(btf, 0x40);
>  	btf__add_loc_param_value(btf, 0);
>  	/* The value stored at the address. */
> -	btf__add_loc_param_opts(btf, 4, &bss_opts);
> +	btf__add_loc_param_opts(btf, 4, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
> +				BTF_LOC_PARAM_DEREF, &bss_opts);
>  	btf__add_loc_param_value(btf, 0x20);
>  	btf__add_loc_param_value(btf, 0);
>  	btf__add_loc_param(btf, 8, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |

