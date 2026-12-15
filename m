Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350615;
	b=NqZK/xWNJsL6gnm90kB0oekUb4cjiEHYMBRigBxZJle9+yoIsKdwvwztC9VqxVMsr3Ej
	 c0r9lynJIWmp8v4wfPw3tdcHc6s5eXPiyMky8XmHgnUPp1bEm7Vt+vJVo/tKQSN8dS2Q8
	 cthWNhfgZBd0iQcNLenkb41T4bKnjeDTBQbXdmd24uv18NOaVchVYlGvaIZ/VJhYFDwPo
	 ZdcwfjesGMOf7TvP7pomfBvV8yLFbCByDW7Vdi+M9tng/WTtJpKbzsyA4rjTxtL+pzE2Z
	 TfkZhrCDGtt36zjz8Gu/KtprpAfY6SNFwOxfObzCUUADmtqU2eFZm0WxgAHvzw0ybYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w/YokHaLZ+rg02lu+C4XKEduSuOGFoWW3vn1hsrBbm8=;
	b=cltjTt2jL+UcqWL6yTEe0JbJHD6bQxlM/MP5ABa/fWyU+1KBxis6wVxpxyu8tsAuDKHR
	 4JH082fNUl9E400uYYi0aS+6NGcgZfgAGmY7tZclNbFhX+d1Ymu/E02iMsvt6cHO8dPTS
	 av4Y/7N9vQxNo9aDOebc9mGi72sfkDP0ePHYuJseuHcRIbalfiAS2b41KoCQiKiz2bxpg
	 oh1c/4HdrbVgSNHFyVFEvQ3rAQpVq/HkLVV61cBgBz5izeg1r9Do337XdocdSjM4jiyk9
	 hBzAB7n6ZOekqRFD1akExpz3efEOtrvJZgS7R5cXvX2Y1NA8mnCiqqkrR2QnPyLfkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuziX6MI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4639A606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuziX6MI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115191F01564;
	Tue, 15 Dec 2026 16:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350615;
	bh=w/YokHaLZ+rg02lu+C4XKEduSuOGFoWW3vn1hsrBbm8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BuziX6MI6S7iNXYNjND6J5UOuq50BFKs9hONrTK5BJ9LFFJd9/mtKHI9f//Rs/fVc
	 Em1N8CQONPXY3ayh606o55hYHrh9UQJS2h3yFs/ZuLlEinHUQjkjAtYYRqsezHjP/N
	 IHdkJlh45ZzoYwBzRFV9lGkPUIdoQ6oNoWTJ+fO2nOursjoHfo0brtYFMaG902yGaF
	 gC/EEeTi/KM1fDGfTSxSHaLPbdAyCB3P95c9l2ZpvJd5HAJH8KJHQx8jx3G+ncnRRm
	 lPQtmXiS31no9hFfgr7wrvoMuWzwbt/d8cAXqmWbpUk/Gk7akvPineA0UkwMZzZlY7
	 GalT2kOCTYOgw==
Message-ID: <sashiko-outbox-271039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 01/10] bpf: Order record data after the
 producer position in overwrite mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <ed002b97e87d97f311cf95971e93db77a5a0465d.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <ed002b97e87d97f311cf95971e93db77a5a0465d.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:03:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: smp_wmb() executed under rb->spinlock in
  __bpf_ringbuf_reserve()
--

commit 2ce70dcb366164f4ca04e740a7c5b5832a361a6e
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Order record data after the producer position in overwrite mode

This commit adds an smp_wmb() after updating rb->producer_pos in
__bpf_ringbuf_reserve() when overwrite mode is enabled, so that record
data written by the caller is ordered after the producer_pos update.

> diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
> index f3c16a464c71b..d03d7e7790b16 100644
> --- a/kernel/bpf/ringbuf.c
> +++ b/kernel/bpf/ringbuf.c
> @@ -533,6 +533,16 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbu=
f *rb, u64 size)
>  	/* pairs with consumer's smp_load_acquire() */
>  	smp_store_release(&rb->producer_pos, new_prod_pos);
> =20
> +	if (unlikely(rb->overwrite_mode)) {
> +		/*
> +		 * The consumer reads a record and then checks producer_pos to
> +		 * see if the record was overwritten in the meantime. Make sure
> +		 * it can't see the record data that our caller is going to write
> +		 * before it sees the producer_pos update above.
> +		 */
> +		smp_wmb();
> +	}
> +
>  	raw_res_spin_unlock_irqrestore(&rb->spinlock, flags);

[Severity: Low]
Can this smp_wmb() be moved after raw_res_spin_unlock_irqrestore()?

Running smp_wmb() under rb->spinlock with IRQs disabled extends lock hold
time and IRQ-disabled latency on arm64, powerpc, and riscv.  Because
res_spin_unlock() already does smp_store_release(), it also emits
back-to-back fences before lock release on powerpc and riscv.

The barrier is only needed to order rb->producer_pos before the caller
writes the record payload after __bpf_ringbuf_reserve() returns.  Moving
it after raw_res_spin_unlock_irqrestore() preserves that ordering while
keeping the barrier out of the contended spinlock critical section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D1
