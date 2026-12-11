Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001090;
	b=Yxq275zO/43gi4XqKiHmt7HYthUqX0w9LDFl9bI7jcV0iFDij69UkYv6IkM5x6rZ1H5z
	 TyTh/sdOvWroft1t2CjXvOd8mTQtoIxyK39yhNhLt29TkG3AbvIGodPqb5wCvwG4kStG7
	 87E3A1b5fA8yCFpGEv7vTer0nt8XohFyauAdsrGzPcrE7SqqqnskxzWThRYPECGNB6DQ/
	 /yas18EkNZZ2toJMt+SYlb42KWqJFBj3LqosT0bwbqapWqTdzE6ygCWPfmxoxmSSlKPb4
	 PZXjQmYsCFZk+i1l4zrEwiizE3lOmr01kV3OJDDK3n/ZfgyoiNFbFK6rOf+oX9BZvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mQznFEfjbIyaorg1Zkf9nNPtSN4sqyRQJ/JQ43AGlR4=;
	b=IIpciHFJKmoId3bd2qZbLRp28eDeWWkf8x24/E51KrZlpghwQAUfPgOrvHuDhm8fnB8U
	 lwBNW+uAPdcxouKdpepQPgeDqY07L9bKM/Ft7PQG69Cgoufgmy1g2PDneny93uLDrPesO
	 aWqgFKG/7qEoPp9huuXpjFFRT/BSTfEFUNdZG/Iox5bfJTlCi00OUTYQI026A9Z879QXV
	 z/eenYG4CwRC97PNA769YCXvQDQ1xlW1KkyJHaACY1iaqLCobLjR/rnR7Sg84AQqUxQLW
	 QP0Jni5uVbAg+ERF7xhkhQOdJhfnF1SQnXweLb8s4r+xbMR8KSAie8APtovQXH8L5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJeJtEK+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD4D606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJeJtEK+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4498F1F01565;
	Fri, 11 Dec 2026 14:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001090;
	bh=mQznFEfjbIyaorg1Zkf9nNPtSN4sqyRQJ/JQ43AGlR4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bJeJtEK+JkbvmVwqwxA53aXHvI/9BKgl7w6U3g7AQB8K0aVbtiDJcV7587/kw/6DB
	 tz+L5nPrGfxK5BsFDEUdLWxi3K1nYfwZgoGXBoLrUBb0o+YB9rqElZsGhboMYMzV8F
	 fhRsPoqitp5FbwDXhcFjucfjy9SjvZbccETyV7y9XYsQE4NQl2djJKOgIEo7EU2+IV
	 0FfZpVklBXFIde8jefTIGZj/rRtdUMxa6YHYEfd9irKe5q3NmRDd0DyRf+curcBHdp
	 ubdKanJEiZ7xht8HDB5tbiaU/pvVp+lswQX9B09ZQ5zzSbXy3aIqu1wSokHULIC9+k
	 sSqLbVHeNVz4w==
Message-ID: <sashiko-outbox-263750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Track unprivileged classic BPF
 programs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <78a0a223ba8f05956d2db8fb56caf52e5298f7ba.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
 <78a0a223ba8f05956d2db8fb56caf52e5298f7ba.1796999810.git.vmalik@redhat.com>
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
Date: Fri, 11 Dec 2026 14:58:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] bpf: write to read-only struct bpf_prog after
  bpf_migrate_filter()
- [Critical] bpf: write to read-only fp->unpriv_cbpf after
  bpf_migrate_filter()
--

commit 009c29f787a196dbd642257ec33234a7c81f48b3
Author: Viktor Malik <vmalik@redhat.com>

bpf: Track unprivileged classic BPF programs

This commit adds an unpriv_cbpf bitfield to struct bpf_prog and sets it in
bpf_prepare_filter() when a classic BPF program is loaded without
CAP_SYS_ADMIN in the initial user namespace.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index b87e99ec74411..ba310b75c6fd5 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -1370,6 +1370,9 @@ static struct bpf_prog *bpf_prepare_filter(struct b=
pf_prog *fp,
>  	if (!fp->jited)
>  		fp =3D bpf_migrate_filter(fp);
> =20
> +	if (!IS_ERR(fp))
> +		fp->unpriv_cbpf =3D !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);

[Severity: Critical]
Can writing fp->unpriv_cbpf here fault on read-only memory?

bpf_migrate_filter() calls bpf_prog_select_runtime() ->
__bpf_prog_select_runtime() -> bpf_prog_lock_ro(), which marks the pages
backing fp read-only via set_memory_ro() when CONFIG_BPF_JIT_ALWAYS_ON is
disabled and !fp->jited.

When a classic BPF load falls back to the interpreter, such as an
unprivileged setsockopt(SOL_SOCKET, SO_ATTACH_FILTER), this assignment
writes into read-only memory and triggers a kernel page fault.

Setting fp->unpriv_cbpf before bpf_jit_compile() and bpf_migrate_filter()
avoids the fault, since bpf_prog_realloc() and bpf_prog_clone_create()
preserve the flag when copying struct bpf_prog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796999810.gi=
t.vmalik@redhat.com?part=3D1
