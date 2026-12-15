Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354561;
	b=VbsCZIVa4pgmH+JLplPnGa5VZBdbXBZs9O5spBSgiWLJlpc6mnQvJrppc86Sh4PAbBSI
	 v80GnN0066OTiVT9CusrqXL+3C9y4aR336HprvJGtWlJUX9kqRWsvU5VoSwxYDQhR8rhx
	 t8t7rsby2p2jycjraUdtbmFt81/gFAOzLl499zHZw0/P3UlKIVz0PsCnq2OKhj36HEMj3
	 sdwy25pPRdRM/hoDOCfjIljTs8zNGidX3kZEWZbCXNXR6Uyeg61/Og2GuxVnN4lj7PYIr
	 nVnTONVZjuxNpoICyYvdCIpYPZg0ysKN/osFc30m8G2Fj4JwakhsS7yHI0vCpCOEoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354561;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+M1dSIhur2f0OaHOwfkY4AWI0q41OQYIlyC15iy0pww=;
	b=A3YOO4kTQWa+g0VGbZqXv6MYfXUIPhEfmG8Nw/hFBEtf70/wnXCmlc06SQa9fdkoQGdf
	 ICqfOLBSENypiEHPPxJ4pP0hWcnm1/kLJgzXsVrzQtbCRM6aks9uB9A2bN8fxM3LeAYOu
	 ohRVkBp0wYMSIi8Pm3MdyTOxvod86FXIVnVgoBXUA7S8oGnGcPgK7deARNa88YV5E+DXU
	 8BinwOZxeXZqb57eppBU57gAXkzraUcdtYal0uy+72Yc47ErCph8qosGS6wriTt1Ibh87
	 KjSq0w+JIN7YNluKstPPAy7/ZHiJI1zOfof5PkCwRlrwuItwJqhKJlhoeaKP9nuakZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLVBUVAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F8E606A326
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLVBUVAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05C121F00936;
	Tue, 15 Dec 2026 17:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354561;
	bh=+M1dSIhur2f0OaHOwfkY4AWI0q41OQYIlyC15iy0pww=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PLVBUVAYd6u5Y58K3zVPXSs9xYtd5zNYtvO7REpG0X8RXJTg7i/NHuzQ6kNUlPPMo
	 F4nIfvG9i9gIVUoh1Mbb1eUmF9QaMN2W54df7DvrekCmbH8TcRrDcC8bxZ+uDh/G1V
	 GoCxMjlurPJvzpoqL7VjTKXoA+qW69tQFI7Q59IJdCEgE2prUE4KxtLySPne1pgETP
	 wiGCFG0Bii40L8bnuIC0tLSDteVHK6t4sDH2tp5RKegetBhSpFdFpx1qxsYjGuu4hB
	 BF57OGUJF9rIKJK6DoisXuwP44CHgK9bKmjU7HKJg3MAZnMzwikt8f0bMXF9OBr4rs
	 u4/92SDlXi+9g==
Message-ID: <3a1466e4-5096-4ca1-bef9-c263d84cc441@kernel.org>
Date: Tue, 15 Dec 2026 17:09:17 +0000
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
Subject: Re: [PATCH bpf-next 4/6] bpftool: Show section of section-relative
 address location
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-5-jolsa@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261214213350.856157-5-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:33 PM, Jiri Olsa wrote:
> The BTF_KIND_LOC_PARAM address can now have a name, which is the ELF
> section the address is relative to. Display the section together with
> the offset when printing the location, so it's visible also in the
> LOC_PROTO and LOCSEC output:
> 
>   [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x0'
>   [20] LOC_PARAM '.bss' size=8 flags=0x6 vlen=2 values='address .bss+0x20'
>   [21] LOC_PARAM '.rodata' size=8 flags=0x6 vlen=2 values='address .rodata+0x0'
>   [22] LOC_PROTO '(anon)' vlen=3
>           type_id=19 value='address .data+0x0'
>           type_id=20 value='address .bss+0x20'
>           type_id=21 value='address .rodata+0x0'
> 
> The address without the section is displayed as before.
> 
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>

Acked-by: Alan Maguire <almagui@kernel.org>

> ---
>  tools/bpf/bpftool/btf.c | 23 +++++++++++++++--------
>  1 file changed, 15 insertions(+), 8 deletions(-)
> 
> diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> index 71e8043c1ffc..510487583129 100644
> --- a/tools/bpf/bpftool/btf.c
> +++ b/tools/bpf/bpftool/btf.c
> @@ -148,9 +148,10 @@ static void btf_loc_param_raw_str(const struct btf_loc_param *p, __u32 vlen,
>  		snprintf(str + off, sz - off, "]");
>  }
>  
> -static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
> +static void btf_loc_param_str(const struct btf *btf, const struct btf_type *t,
> +			      char *str, size_t sz)
>  {
> -	const char *op = "", *prefix = "";
> +	const char *op = "", *prefix = "", *sec = "";
>  	const struct btf_loc_param *p;
>  	__u32 i = 0, vlen;
>  	__u64 value;
> @@ -234,10 +235,14 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
>  						(1ULL << bits) - value;
>  			}
>  		}
> -		if (p->flags & BTF_LOC_PARAM_ADDR)
> +		if (p->flags & BTF_LOC_PARAM_ADDR) {
>  			prefix = "address ";
> -		else if (p->flags & BTF_LOC_PARAM_CONST)
> +			/* The name is the section the address is relative to. */
> +			if (t->name_off)
> +				sec = btf_str(btf, t->name_off);
> +		} else if (p->flags & BTF_LOC_PARAM_CONST) {
>  			prefix = "const ";
> +		}
>  		snprintf(num, sizeof(num), "0x%llx",
>  			 (unsigned long long)value);
>  	}
> @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
>  	if (num[0])
>  		op = regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
>  
> -	snprintf(str, sz, "%s%s%s%s%s%s",
> +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
>  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
>  		 prefix,
> +		 sec,
> +		 sec[0] ? "+" : "",
>  		 regs,
>  		 op,
>  		 num,
> @@ -333,7 +340,7 @@ static void btf_locsec_func_str(const struct btf *btf,
>  			break;
>  		} else if (loc_params[i]) {
>  			param_loc = btf__type_by_id(btf, loc_params[i]);
> -			btf_loc_param_str(param_loc, param_str, sizeof(param_str));
> +			btf_loc_param_str(btf, param_loc, param_str, sizeof(param_str));
>  		} else {
>  			snprintf(param_str, sizeof(param_str), "<unavailable>");
>  		}
> @@ -656,7 +663,7 @@ static int dump_btf_type(const struct btf *btf, __u32 id,
>  		__u32 vlen = btf_vlen(t);
>  		char param_str[256] = {};
>  
> -		btf_loc_param_str(t, param_str, sizeof(param_str));
> +		btf_loc_param_str(btf, t, param_str, sizeof(param_str));
>  
>  		if (json_output) {
>  			jsonw_uint_field(w, "size", t->size);
> @@ -687,7 +694,7 @@ static int dump_btf_type(const struct btf *btf, __u32 id,
>  
>  			if (*params) {
>  				p = btf__type_by_id(btf, *params);
> -				btf_loc_param_str(p, param_str, sizeof(param_str));
> +				btf_loc_param_str(btf, p, param_str, sizeof(param_str));
>  			} else {
>  				snprintf(param_str, sizeof(param_str), "<unavailable>");
>  			}

