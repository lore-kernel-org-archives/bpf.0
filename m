Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202005;
	b=VN+7l0N6Wq26IbeJjptPTA89Jzxjo4VDs/3/BO2BfnDdMRY9vQGRiHJj8sVivvSB9QY8
	 utnKceDuRwCrfBOgT9WNrzLyRr7INmUB4G3NUFr2JlZZ211V175LXl7aogocHMAb/LqLX
	 dJ9wAsVG6hFmAYiKBj/0Inkedn4EaQ5SqyNXAEsb6hKF6fgKWPqot6fV8l/G3b5Ktdk9E
	 yj1gDwvwINeiwheEmfHu9suPVeOBK9jqSH5VohY0FIJig0l9hWMJzkhydZm0NFBG+Jm4b
	 RjzRPUbRZxwqvPT843xLCnCXnJcNrpbpn0zjV4tsWxHIE3prsR1yPo9w2iUnX436LfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5wAPfvYW8upSnBhCtvvnQhhCF14oTxm5gM8lGs//l1Q=;
	b=npkCEso0AgdBkTS8x/2CQu8qjQFsI+1uUM1Y01QCbURj2QnIcKhT6KQTeCs01FXHmUwT
	 DWYuyeVusle4DxLB+ltID4IW8qNShchgKd7oym7FGdzFKSn1LjNZCu/Ljr3M20+lYdebw
	 YcYTYkvW+eT8VJbNgxx7D30pEijI2Bq47aXaCZD8me/XZapeufK0MFOKrfz0oMrX+epdE
	 l7xMxnnphnWkpbgsEmyamz9dLO9Ej1o8G71rDfaoQqP4mhgptDfOVWixG/BTSO1U7zCUO
	 zFbuuyBmOH98VTbM93zjwnapFalF/pisZd6Pxy8wC5xGDZivesa5jPekgqAyJrdo7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qwpq8mdI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFBD606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qwpq8mdI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA6E1F00936;
	Sun, 13 Dec 2026 22:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202005;
	bh=5wAPfvYW8upSnBhCtvvnQhhCF14oTxm5gM8lGs//l1Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qwpq8mdIwVfjFmsqD/lFiaO4JFmpoaIPTJ4Wr8rmpZ6+hRiCi0IbhoUpjutmcjQNA
	 M6hOgpMkkU7wMLbNG4arBfp6B7Em1v635XC58PZHt10jYiuLJYc+VRZugBeSPyDVDs
	 //8vtA44M2csdCJqxqalP+xUlPP3Z9hcT7E2eCQVLaZRyM5jU8Q1I5WAJ6psY2jzxx
	 pxJRFwU6OO2HERHS+OUX0pIYkfdSIzsNAeB2Pcs0pSi260WNzWosBRtayv17VP2eEx
	 O1ek8WtgI9JUA6fflPrE5BNrkn5uQ8h7mjECpGcqOLIZomqlTrP+UhyPs9G1qo9Z85
	 im+zjU8E1dVug==
Message-ID: <sashiko-outbox-267372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 06/22] resolve_btfids: Untag functions that
 must not fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-7-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-7-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:46:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: resolve_btfids merge_state() masks concrete flags with
  FLAGS_UNKNOWN
--

commit ff646c4438af4ad17af835e56f631e24d324fd36
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Untag functions that must not fail

This commit extends resolve_btfids to detect trap instructions and retry
loops reached directly from an error-dependent branch, and untags those
callees so bpf_fmodret_retval tags are not attached to functions whose
callers cannot handle failure.

> diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_b=
tfids/text_retval.c
> index 9ac2ff1f453be..2235a6a3834e0 100644
> --- a/tools/bpf/resolve_btfids/text_retval.c
> +++ b/tools/bpf/resolve_btfids/text_retval.c

[ ... ]

> @@ -20,16 +21,19 @@ struct walk_ctx {
>  	struct text_retval_use *use;
>  	struct path_state *visited;	/* the union of the paths to each instructi=
on */
>  	u32 arg_regs;
> +	u32 call_idx;
>  };
> =20
>  /* Merge S into VISITED. Return true if that changed it and S still depe=
nds on the error */
>  static bool merge_state(struct path_state *visited, const struct path_st=
ate *s)
>  {
> -	bool changed =3D s->retval_regs & ~visited->retval_regs || s->flags & ~=
visited->flags;
> +	bool changed =3D s->retval_regs & ~visited->retval_regs || s->flags & ~=
visited->flags ||
> +		       s->err_branch > visited->err_branch;
> =20
>  	visited->retval_regs |=3D s->retval_regs;
>  	visited->flags |=3D s->flags;
> -	return changed && (s->retval_regs || s->flags !=3D FLAGS_UNKNOWN);
> +	visited->err_branch |=3D s->err_branch;
> +	return changed && (s->retval_regs || s->flags !=3D FLAGS_UNKNOWN || s->=
err_branch);
>  }

[Severity: Medium]
Can bitwise-ORing FLAGS_UNKNOWN (0xff) into visited->flags mask later paths
that arrive with concrete comparison flags?

eval_cmp() returns strict subsets of 0xff (such as TEXT_LT_ABOVE), and
walk_path() needs those narrower flags to set s.err_branch and w->use->used.
Once any path reaches a shared conditional branch with FLAGS_UNKNOWN,
visited->flags becomes 0xff, so s->flags & ~visited->flags evaluates to 0.

merge_state() then drops a subsequent concrete-flags path with the same
retval_regs and err_branch.  For example, if a compiler tail-merges a jump
to a warning or bug block (such as "if (cond ? other : err) WARN_ON(1);")
and walk_path() visits "other" first, the path testing err is skipped.

That leaves trap_or_retry false and keeps the bpf_fmodret_retval tag on a
callee whose caller cannot handle failure.

The same subset masking happens when TEXT_LT_BELOW | TEXT_GT_ABOVE is
visited before TEXT_GT_ABOVE.  Updating visited->flags before the liveness
check also lets a dead path with FLAGS_UNKNOWN poison visited->flags and
block a later live path that only carries concrete flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D6
