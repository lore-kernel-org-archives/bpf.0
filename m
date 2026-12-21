Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895850;
	b=J4T9oY0N0CU9j6jlVN9LWm+9iCWtkFuGNLCR4YXgFCTKmHKiIdYee/U8uGdgIV79ixfX
	 I7ahom9BEcFZ8bAuRCCibmEKJd8KRnkKqNrOpfwyFEESEc0xgS4o6Vq0aAPStCrGMoNZt
	 3M/8fSlH7pGAQTwhGRpaBk4W6jzlL/dUR8J/BwMIR5ObwGX/JBuvM08pwEJeIUexnaoAX
	 vS8LeeAJlpUqm7pI9gM+sWKYN5+54pE8gtqhg8on8m/gjZIHw872/ijQ8ZCApIh9ghSZg
	 7CpM2pXpylBC6AyeDFzmiT7qpvjPomx+xm4ydWEliSPoSzf5S2BkAHPnLYO5xgRCH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=evWwu+FXsiiUrZS5EataoJzHv15Aubu5PEzODb37TU0=;
	b=5GklnWqxccnMDJIHWOBmIA/ZbMcYYUDvZl6u8Zdht9xjjRYGJnYu8pCgGQuqhr3P7xCJ
	 iGy3PSiQSaLD9BbepTSGEW2UwCpaqxmPbWzAvVxwGNEmFphTKISZvxsNqUaKHOAKH8Kf4
	 K/4CdOg/HuMhjkCCdcvUPueIJQVi1BU/xqCWg0b8Eg8u7gZnnymjcwePFg1FqQxi9XNwO
	 B0Zzsoe96NBrpFY+8Y4kj9wdXzyfpruipqCgrMYUGIKPsIAZIVMOOpdniKOlYD5g4aTL7
	 e4SN4XojBfjhBnqvDyKdPvhdwJjRTQMeEDPNM7gg7YKjZgSTF/LkaIAD5mnsSO5D9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnZZ1Brz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650D5606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnZZ1Brz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8211F000D9;
	Mon, 21 Dec 2026 23:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895850;
	bh=evWwu+FXsiiUrZS5EataoJzHv15Aubu5PEzODb37TU0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UnZZ1BrzcDxID9A+hD5+nwnEDr5Ltex7VI/wSO0Rc5U7P59lKNPq6NtuddmLQlY4h
	 /7R/Iwz1PqLMj8xLX/fV69R7hNnICkxf+GlxTxQjxrv7hIZSkwbTgxlze6OHtM0TXN
	 93hbBfbkn7IwX0Cj8QiVgwUwpssVKHDjJ+b5X4Z+lW4+REy3a1AqO2vYVpSBKJNbFC
	 9tlnKEeyI+l0AvZuTWo4Gqo18e/DbrSMo1PCrqvqffkbuYdMrE3VxITnwwMJe38igO
	 CYsQbaDFTrTlmKVUl+7kXuo4cg+ronKiqN51YOxDc22kx4ouM4KZgu91+lcs/17H26
	 1l1dyFDfcA/6w==
Message-ID: <sashiko-outbox-283487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 5/6] bpf: Give the union of spilled scalars to
 a stack read at a variable offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-6-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-6-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:30:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: multi-line comment above mark_stack_read_union() violates
  BPF style
- [Low] bpf: mark_stack_read_union() mishandles from_unproven and
  grew_once metadata
--

commit 6d20da53f076ca85e112eeeb93ce931011bf12a4
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Give the union of spilled scalars to a stack read at a variable offset

This commit adds mark_stack_read_union() and calls it from
check_stack_read_var_off() so that an 8-byte variable-offset stack read
whose possible offsets all target 8-byte spilled scalars produces the
union of those scalars instead of an unknown value.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index bdc4fc45ce31b..8281db139f3b5 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -4276,6 +4276,51 @@ static void mark_reg_stack_read(struct bpf_verifie=
r_env *env,
>  	}
>  }
> =20
> +/* An 8-byte read at a variable offset where every offset the pointer may
> + * have is the start of a slot that holds an 8-byte spilled scalar reads
> + * one of those scalars: give the register their union.
> + * Example: every v[k] of a u64 v[8] on the stack holds a number below 6=
4,
> + * so v[y & 7] does too.
> + */

[Severity: Low]
BPF code uses the modern kernel multi-line comment style where the opening
/* goes on its own line and the comment text starts on the next line.

[ ... ]

> +		if (found) {
> +			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
> +		} else {
> +			acc =3D *scalar_of(&ss->spilled_ptr);
> +			found =3D true;
> +		}
> +	}
> +	if (!found)
> +		return false;
> +	bpf_mark_reg_unknown(dst);
> +	*scalar_of(dst) =3D acc;
> +	reg_bounds_sync(dst);
> +	return true;
> +}

[Severity: Low]
Does this drop from_unproven from unioned slots after the first and copy
grew_once from the first slot?

scalar_union() only merges the numeric fields and leaves from_unproven and
grew_once untouched.  Because mark_from_unproven() skips BPF_LDX when the
base pointer is proven, dropping from_unproven on later slots causes
downstream errors on dst to bypass bpf_note_reads_from_unproven().

Copying grew_once from the first visited slot instead of clearing it can
also trigger premature widening of dst at a later loop-header
join_range().  Combining ss->spilled_ptr.from_unproven with |=3D across all
slots and clearing acc.grew_once before writing dst would handle both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D5
