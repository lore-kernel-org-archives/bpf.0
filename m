Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753821;
	b=FjyrhNn5LbUKnX5Yx/Cj7MBiyCixZnnWGuzkxyS0GEEjyJQU9BW/jFs9jJy7X8DErFpp
	 adWdu5IOH7+FVzpPsyaePfD68H1VgGGMDy/byh4HtPuJwiXRuP1HmNb6bDQ8oDtab2W0Y
	 BW7PGVhUU5svK759rXXCzJPdMTYQb+HrnC2NG+TCnEbDoAZTQaFaJXvedLkmBdkGRVY48
	 mDpTwIBCJNOfjea2nMNTWrmi6UPRMaR4F3Zc9ZKdQeup6ziwfuYV28aWcSckDVu7HmwH8
	 Au7Ce217xnVLIL0cUivzBIfnGmA30+53xuxghtFsk6STJvfbNbp4KARXVJ3LMJPDYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9SuCmw2QBVHa3Bkztz/LVmglKiiSLkrTq94FpUCNYfY=;
	b=lLBXBSrQ9mQ92DROSAOm5b+man4dBxwWtiKjcg35w5eyTETVWK1oIQdZDjHAwkQ83VyN
	 p0nrWvNDOGDCNMS4EAdCkStcIC0s3uj7lMhumpDlzO2lm2vLDYSXjqfS32uJ3SFxiAudP
	 fj9bCLuGZTa5fm0YgpzmEK5xSXmm1Cc9o3L/ew3bWTiPNFgwBCMdYK82v5CrpmksBQWV1
	 QgaJ3IqOLb6tkbWa6Si2bCho4KaHQga11p6zlGk/nfBxJRS89KOQTty/s2GM+FCXOXT2y
	 au75EMaloBiDo2oA6jrw7C5sg+2SbmR7jTeQXjyfmqw71qSeBwMDOBexo5esejN4Glw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvkp4Su2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155D7606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvkp4Su2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6AD1F0092B;
	Tue,  8 Dec 2026 18:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753820;
	bh=9SuCmw2QBVHa3Bkztz/LVmglKiiSLkrTq94FpUCNYfY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wvkp4Su2dkA4pKcRwGaarQdZS6b+fNfAa4qrRDQ1oIf2j8g/y4m7cV2blpPwAN1lt
	 2BRFgjJUbDg3jrIK2b5qW+3pJYagf2ZKF+XwZmmLiq88Mh9Bgno7/RgHpM9dO4xMTO
	 k0MbVTJHkTsrRZUdUZto5WAD2FCJ++gzkqhmjH7M7Bt02fvjJwUFomRMwsOh6rRZsZ
	 r0eMdcgXUZLBnsh/DNND93jVxPTzvFLPY3gve+EOv6uw76Yjr/dI0eW4+2ADWeiWq3
	 AoQfRyhSVHOy/xHe1Apsb/V+WEPtnlyqeMi+12D5eT7Q0H6XSltGWXXpnDtN0xkJUa
	 EpUl0VeTivT6g==
Message-ID: <sashiko-outbox-257241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v7 2/6] libbpf: Add bpf_get_next_id_opts()
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-2-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
 <20261208-bpf-relax-get-next-id-v7-2-92919eb64f08@toke.dk>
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
Date: Tue, 08 Dec 2026 18:17:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: bpf_get_next_id_opts() breaks bpf.h 1:1 wrapper and
  arg-order rules
--

commit afacb8056559c8ae124c343cfdf20a3c7932278b
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Add bpf_get_next_id_opts() function

This commit exports bpf_get_next_id_opts() as a generic syscall wrapper
accepting an enum bpf_cmd and struct bpf_get_fd_by_id_opts to pass a
token_fd and open_flags when iterating BPF object IDs, and converts the
existing bpf_*_get_next_id() helpers to call it.

> diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
> index afad5f491b051..dcda58ea9cb24 100644
> --- a/tools/lib/bpf/bpf.h
> +++ b/tools/lib/bpf/bpf.h
> @@ -561,6 +561,9 @@ LIBBPF_API int bpf_link_get_fd_by_id_opts(__u32 id,
>  				const struct bpf_get_fd_by_id_opts *opts);
>  LIBBPF_API int bpf_obj_get_info_by_fd(int bpf_fd, void *info, __u32 *inf=
o_len);
> =20
> +LIBBPF_API int bpf_get_next_id_opts(__u32 start_id, __u32 *next_id, enum=
 bpf_cmd cmd,
> +				    const struct bpf_get_fd_by_id_opts *opts);
> +

[Severity: Low]
Should this expose per-object bpf_{prog,map,btf,link}_get_next_id_opts()
wrappers instead of a generic bpf_get_next_id_opts() taking enum bpf_cmd?

Documentation/bpf/libbpf/libbpf_naming_convention.rst specifies that
syscall wrappers in bpf.h map one-to-one to sys_bpf commands, matching
the sibling bpf_{prog,map,btf,link}_get_next_id() and
bpf_{prog,map,btf,link}_get_fd_by_id_opts() families.

No other public libbpf function takes a raw enum bpf_cmd and validates it
with a runtime switch, and exporting it in libbpf.map locks in the ABI
permanently.

If a generic wrapper is intended, its naming also differs from other
*_opts() functions in bpf.h, which all pair with a same-named non-opts
function while opts-only APIs like bpf_token_create() omit _opts.

In addition, the input enum bpf_cmd cmd is placed after the output
pointer next_id, and the declaration is separated from the existing
bpf_{prog,map,btf,link}_get_next_id() declarations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v7-0-92919eb64f08@toke.dk?part=3D2
