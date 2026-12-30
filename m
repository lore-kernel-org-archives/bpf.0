Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598291;
	b=1jLScgCh385WMu3cPutqLB1bz9jSCeH4P/fvE8Umu29032Dq9I/j59uu8VnB4zISJSWk
	 F4YvVkmGqMB/6swgig0F1upRYD88ZFpfSpHUtefNjNRRjTlyMLWjWaqMmo3LVPZA0dVUB
	 /02OE3LG1w1K4AiFAo+2+RpmifHlQrgywRHfukKkYD7gCqxRZBXXvT4CmIGwjNCGGwFz6
	 6UEM04f4NFv42DWGHGof2BlL18M7890gqo7ia/ztX5v2v5OMttW18TUf6NyIMhkCl1AMw
	 LSZ2bA/pdWiy7+QBcJhHmUITbUNFLI8dBatUcbiqGIAatQKS3aUOioNXL6zx2XwfOUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jwJGHFwklos4XnyHVa+LQSYE/fw/0KtclUKaMAOnudE=;
	b=wryR3GpFRh8IGQuigaW6RzUdvUUPwDtgibU/GLMiPRKdCLkPMTZWjfzRP3plz2rB++9i
	 RLXX3zTH0W4otn4Iq2L/9heDLJcEp7cLXfiLfOaVhzdv/p84lumEMIjFYKpIRMk4ptp7+
	 Rnb98Uu2R3w1TLcSy3hSVWMmD+zw4fUuutbXWE+8CEMJKWwkqfd1mukOK1AzgZcMKzeFQ
	 jS6UwzH4KFKyVM2AxQwD6qp2o6Pra/3tSMAlLrvSScE4GBfUgsjexwzwRny69IcbR5ONe
	 wDQ7jlMuu0jRfd6BfCCFXixUVlMVee84Iyrbx2/kgY+Do9VC0LTw0g5Ka50qo+kBfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D213vaO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564FD606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 02:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D213vaO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D2C1F000D9;
	Wed, 30 Dec 2026 02:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598290;
	bh=jwJGHFwklos4XnyHVa+LQSYE/fw/0KtclUKaMAOnudE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D213vaO9d/puPX18ZwvDlsZ+4zDGFlm8v5eYGqk+fOpzE3j5VPhpDY6uy7yh00oc3
	 AqAdYkIpo0P93LttAGcmAOC+a27QI51hcZoGs5PQw5REmWmg8mtyRqaHd2TKwPxkIH
	 uO7OqxF6WcfGtsmZYrhIHslOU7IpWadZrzeyQ3a6r/U60N5Gfk5c34xRhilNutJlOI
	 /jXqcjkLvP9ObbAGc9D1CfSCzBWhbrwlnMvjp5NuCpwmuVRAFDPBuBI957tZ9HIfu7
	 FqgL5Gh4gX5O0D5EpuGPcfjZ3UXMU274DWQJI4NJzgw7So3CLOXejndg+zDYi+t5kT
	 1E8acENVo7x0w==
Message-ID: <sashiko-outbox-292259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, sockmap: reject max_entries > 1UL << 31 in
 sock_hash_alloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <tencent_30333C1DDA680BE1E991FB9F2E4005929006@qq.com>
References: <tencent_30333C1DDA680BE1E991FB9F2E4005929006@qq.com>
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
Date: Wed, 30 Dec 2026 02:38:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: sock_hash_alloc() multi-line comment violates BPF comment
  style
--

commit bf8867f0d10503313d0cbd86defc55aa5d7593c0
Author: Jingyi Sun <1045704958@qq.com>

bpf, sockmap: reject max_entries > 1UL << 31 in sock_hash_alloc()

This commit adds an upfront check in sock_hash_alloc() to reject max_entries
values greater than 1UL << 31 before calling roundup_pow_of_two(), and
removes the subsequent buckets_num =3D=3D 0 check.

> diff --git a/net/core/sock_map.c b/net/core/sock_map.c
> index ac62174e8e01e..b68449e464bcc 100644
> --- a/net/core/sock_map.c
> +++ b/net/core/sock_map.c
> @@ -1123,6 +1123,11 @@ static struct bpf_map *sock_hash_alloc(union bpf_a=
ttr *attr)
>  		return ERR_PTR(-EINVAL);
>  	if (attr->key_size > MAX_BPF_STACK)
>  		return ERR_PTR(-E2BIG);
> +	/* Hash table size must be power of 2; roundup_pow_of_two()
> +	 * can overflow into UB on 32-bit arches.
> +	 */

[Severity: Low]
BPF subsystem code (including net/core/sock_map.c) uses the standard
multi-line comment style where the opening /* sits on its own line and
the comment text starts on the next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_30333C1DDA6=
80BE1E991FB9F2E4005929006@qq.com?part=3D1
