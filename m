Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284426;
	b=xqll8XlXAyyenileEfGoEI0lZdUZsNRgyGI1K0Td3tu7UJEkNecEbh4cbSTZT6+9uA9V
	 WY+7GSWF6tXWCMMfssCKhF9m0/qrII9Caf+WT0A6pYEzAHtfkzj581rE2z0s5uSw/N6fg
	 pvvWBzcdEusQ0gLRsXzP2zTwbJAt9P17namb3GI7mCPQiZYy66RYAL9n8w39R8zCp8Xh6
	 QjpDCDLzLX7cLMP18rZE9ehSRqnIbyyFJ6FWeFllXDJ8IVmnSmAEivTiLxUbvDOLu4TOZ
	 rytW1XkKyN4Cwb3nZHtzVQaEKTjQLyaTSthd+oJ/rQdZTlsm0C4NMrzoaoF2tDogIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=faFvpxSd40zr+tzonOpnGw23ToJnxgRJcSWEVcvfI28=;
	b=IypLacOcLx/OjIstQmvtWXODK5lUTySO9qtzf4Em5iJLiwN6kg8qKEyGRfaNtTaJB3MO
	 pL/2WdbBiyCi9+QDsNiB2pthI8DyyP63/eEb/ib8QDN1WwI+Nqa/faSKpVFy2AIsyxAwR
	 ijYfoLE8nYPv6a/EfrJqtvJHZxz8YYNHZRyr5lZZk4qfe2aJWrLDB3B7YTC6/VhIl/zH/
	 PnCxC2LLQTFgPaP4mxiG6ePUxrHjrrsxRhswSKUQjSoc6wte0a7D3rInCcMqwcXpYcAaC
	 gOi7lvA8zO4/KctYd0YP/NR9V87tD3sZoAWin5KrpGDV9kRX3KQMIKw7DsSLXWSC5xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJM9tX+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A04606A688
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJM9tX+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E884C1F01564;
	Mon, 14 Dec 2026 21:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284426;
	bh=faFvpxSd40zr+tzonOpnGw23ToJnxgRJcSWEVcvfI28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QJM9tX+aCV9U5lZPpI0UHOogRdXniKCJNXhHnY06ydnSljvmUJqOq7hxKlykHzMwl
	 o+opgBdVBNyiDBeRXx8YNME9u7nebGu9jEfKRD/Accdoox9R8N9j+00NTsgzmgq8Rj
	 Bq6ot7dgT3xvsW1AzqtK53nPW62VwvSCDvDEVyUKWBvYRJ9rC7QR/vxCWIOB0jTbRp
	 NzLsz5gEF4P7kc1IxhR/gNM9h6AzkxDwmTcFkRa9dO2bsitasU6P2jIzW41P9eC7EB
	 4UoMmTiGZBvnEvojHsYFim/jknmeRhsZFbnlZe1pdC0PO7tUN6iPWDjzQjLSEWzm5S
	 VyXcGtyqlu55w==
Message-ID: <sashiko-outbox-269502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/6] bpftool: Show section of section-relative
 address location
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Olsa" <jolsa@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261214213350.856157-5-jolsa@kernel.org>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-5-jolsa@kernel.org>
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
Date: Mon, 14 Dec 2026 21:40:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpftool: double sign in btf_loc_param_str() for negative section
  address
--

commit 34dc4ffa7211f97a9606ecc613941f59d7f16078
Author: Jiri Olsa <jolsa@kernel.org>

bpftool: Show section of section-relative address location

This commit updates btf_loc_param_str() to include the section name
stored in t->name_off when formatting section-relative BTF_KIND_LOC_PARAM
addresses.

> diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> index 71e8043c1ffc5..5104875831295 100644
> --- a/tools/bpf/bpftool/btf.c
> +++ b/tools/bpf/bpftool/btf.c

[ ... ]

> @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type =
*t, char *str, size_t sz)
>  	if (num[0])
>  		op =3D regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
> =20
> -	snprintf(str, sz, "%s%s%s%s%s%s",
> +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
>  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
>  		 prefix,
> +		 sec,
> +		 sec[0] ? "+" : "",
>  		 regs,
>  		 op,
>  		 num,

[Severity: Low]
Can this print a double sign such as "address .data+-0x10" for a negative
section-relative address?

When a BTF_KIND_LOC_PARAM has BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR |
BTF_LOC_PARAM_SIGNED (which btf_loc_param_check_meta() allows with a
section name) and a negative offset, op is set to "-" while
sec[0] ? "+" : "" still emits "+".

Folding the section "+" into op when !negative would avoid the double
sign.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214213350.8561=
57-1-jolsa@kernel.org?part=3D4
