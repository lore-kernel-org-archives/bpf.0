Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173172;
	b=2O29xsbWDtAGti0SjfyFhZW1LEyQCIKPgZjIAm8U4qiuOAWKYqT9KH+1VoB5Tx+3c/6n
	 hxv4zUmWuqqAw/ODc7gTE1cSAxdGjmWO2wY4K03hg6+BzCMFp/x97aUumypTLEpN7Blj2
	 BO5ntIYHRL4/Pde+DJbjyeZXsj6CgGT/DEoXcPGWLaj384epzIrIeINSwouP93n7ile+j
	 Wk9lQeG9QUDYGiikIBqnfW1z6xjU94PkrDYENABk/g2056jmG5qCIdnPyjVtUqwz6z5+X
	 aM3wde3qwlaB5B+AtsUxWl/lpeFxWNBFBnYeLJupI8HiaNVloCFHwMppNytscyMweBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CmRXmtJJKHVbvLLvZcI7tW0WtMWSWIfYLfngRwSBhg=;
	b=uMWG+5NcujcleTfZXreJk19Pnq7/r3dzih8aQTayc/sSH5OWn33bGR68mwc4PiTUnIIy
	 TcGzwiHh48l/p9eNXXobYGZmRKLx1hJOjR5V9mQ5J7DZOfAGjS/2xqpxS5skb/28pz5iO
	 UInyoWDACqX5VXKMYAVO6sNXBRN2Kx1MraevKe3UylelzzsmlnAU8gqqxAWnLbQClighG
	 NAAxDD2RLlDhD8Dy9CLwZWi4wg2IV4gW8v6WgmnPAwohWW2elHQTx4Di56usvX5EkXgDY
	 LLTygip4DmZlkgDbusQ6dPGu7Q7vND87RbuohqcfJKd4RaHAMAfq2OE5HVMqzVdX5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwlyJCh+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85135606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwlyJCh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10BF1F00936;
	Sun, 13 Dec 2026 14:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173172;
	bh=1CmRXmtJJKHVbvLLvZcI7tW0WtMWSWIfYLfngRwSBhg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DwlyJCh+6yeEqJjgewF+mixKYvoN1DHeY53GR4pp3nYa7T/U9vT+/XAYu+QUH5VsD
	 IqoHQ8g9P1ZzCb31RAz39bo4dhZaSU9f39F5G3E43eaG5OlPjiTWl2OAlsD9FCFusY
	 I5Qpdb/S4+NcW5uiy+ibkq8K5a5Vq/fgteP2uVpBS85ZIW1pKzCoMxxGJHE3iMQphU
	 Gb16HOwvhd8riz2bM/Zr04fOMtzd/7z3YcQB0IMH0UWwAJBiXwTjjL4dEhaDR63bc+
	 A28WVFCu3dB57UdhNdeEzYtMtrAelTQD3mkW26kX9Ncb1K+7uCF1lYxlE2hRW/7yae
	 E/61jX2Bahf2A==
Message-ID: <sashiko-outbox-266870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] bpf: Free LPM trie nodes in a single traversal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Kvasnytskyi" <roman@kvasnytskyi.net>, bpf@vger.kernel.org
In-Reply-To: <20261213144023.2317395-1-roman@kvasnytskyi.net>
References: <20261213144023.2317395-1-roman@kvasnytskyi.net>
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
Date: Sun, 13 Dec 2026 14:46:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: non-conforming multi-line comment style in trie_free()
--

commit 0f3b945d86c9fd43adf33b7546cd7b1eaf34a7f9
Author: Roman Kvasnytskyi <roman@kvasnytskyi.net>

bpf: Free LPM trie nodes in a single traversal

This commit changes trie_free() to free LPM trie nodes in a single O(n)
traversal by reusing child[0] on two-child nodes to link pending right
subtrees into a stack.

Link: https://lore.kernel.org/bpf/20250616095532.47020-1-matt@readmodwrite.=
com/
Link: https://lore.kernel.org/bpf/CAADnVQJp-AtrRj_XESbE5TUj6_dGNDwpRWwu2vEH=
v1HGOb4Fdw@mail.gmail.com/
Link: https://lore.kernel.org/bpf/CAGis_TXJH9cXNe=3DmveV0cCGiebXy5uJNd7ibCb=
aPcOsbjDt+kw@mail.gmail.com/

> diff --git a/kernel/bpf/lpm_trie.c b/kernel/bpf/lpm_trie.c
> index 72084ac79abe2..3c72d4c5b656e 100644
> --- a/kernel/bpf/lpm_trie.c
> +++ b/kernel/bpf/lpm_trie.c
> @@ -620,42 +620,35 @@ static struct bpf_map *trie_alloc(union bpf_attr *a=
ttr)
>  static void trie_free(struct bpf_map *map)
>  {
>  	struct lpm_trie *trie =3D container_of(map, struct lpm_trie, map);
> -	struct lpm_trie_node __rcu **slot;
> -	struct lpm_trie_node *node;
> +	struct lpm_trie_node *node, *left, *right, *pending =3D NULL;
> =20
> -	/* Always start at the root and walk down to a node that has no
> -	 * children. Then free that node, nullify its reference in the parent
> -	 * and start over.
> +	/* Only nodes with two children need to be revisited. Once we
> +	 * descend into the left subtree, reuse child[0] to link nodes
> +	 * whose right subtrees are still pending. No readers remain
> +	 * at this point.
>  	 */

[Severity: Low]
BPF code uses the standard kernel multi-line comment style with the
opening /* on its own line rather than starting text on the same line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213144023.2317=
395-1-roman@kvasnytskyi.net?part=3D1
