Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798230005;
	b=nUYNUZdFsmFPO1FSQBTUr3Y4R7m8umS2zhoxBxHqGpy+LVvMPtxKBVdElW2jsyIkMRTU
	 hkEb9GGuKabNs8JMnpSwJ574j8aiRYdNTg9Kv3qctxqgPEaXQ6dNi72/PPaIFpHFFRNnT
	 j8CP1+0E4rZoM8dZhGSh6WnVSVH0TcYrNBy1EJldf3I5ufKiel2gFHKPk7LLdP3JzIOnf
	 9jYl0rfdZbHiw55LQMHNsHC23LwbHBy3z+rwlD7bUrzD1FLAvMVoA94DSaZ4Ai/GmZ041
	 hLPhXPLUBj1NyqSwzAMtSbLobmMRKefT3H8/+hFbjd8G18Owu8/ymMxyA2QbZKvl92w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9ZhqWQGoUDc3ObMUocC5wdmh5Ob7zbSIVI/PiQjxrcs=;
	b=H4+3elKhAAFrNZaCpGmF2GRZnKxEQPFQj7ET9Og8bAWfkL462K2v1vLlRGo4MOYXmh/D
	 r6p0zcGWTtQp6PEDybdMm1AUQMkviE1LulG6hvyeggPj8bJ2lpo/GEGL4CxjLvL1xFMy8
	 HhY2U2drQoZNGBlgB1JJcE7PiwexJoX8JU+C6iKPmQzSjt3IEdWe0IUgGETLNGwSJJkpk
	 pH2UsttA22hJoGmMtyFZhYKF+i2d+6HQkCGSoJZeqJvgGwaf2+Yw7LqwkXnQDjWGzANmY
	 Cygk3UdBWeplV9LJOY2BJEVhUURy9+IhkV55R06V0mVSmXdBGd4FkxtXrzcYi5uRGWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTlt5jmi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F75606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 20:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTlt5jmi
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4effe6c23fbso963698f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 12:20:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798230003; cv=none;
        d=google.com; s=arc-20260327;
        b=NeJpyHE7gGCA7imwCe9g+V1QCIQ6YxvFSffrPqehcwSz5TsgK6bVGZH5AG1yru3ZY2
         tuReWQnjWorErXyffqDYLwsK9253Ja5RG7u4BVn1hB3DaPicpsH+KdvbyNnZ1CGaOo2Y
         DRf13PDDYr9Z6zB3ovens91o9JT6SofPVZg9ahWkMeaymo4udV4RiqiWGfiDygeYQFGl
         6MLT0ZioexIVc0H+LtVQwP0xkK6LFVkQPRnPOaaHP2GbVzDpZ+pDgI1unZWY5BQOlevZ
         EMoeONMQbmzSq9Zppp8PQ+ZOii+Aq427kcB9hn+Mp1W46481EPY//jYlA5WH47iJdrAg
         DbwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9ZhqWQGoUDc3ObMUocC5wdmh5Ob7zbSIVI/PiQjxrcs=;
        fh=ek8qO9I17VdAdczI1yMfAYBYOHR+ZWKBwsxydxK/2jY=;
        b=sA/LC42qm1tP5qByqgQ9JIDGLZ79HgyMNZNIqrymSZtTvaWFK3tiLK/bbEo01RWFa0
         rgNUcgC3p7oTBFnSG3UbscyJX2oiS7G8e4AhjDdiQfTl99OZpm/3LSQWNswSpLx3KLSM
         CNUsBIfeMIcleVxsgZBWijWCRoXTZs33jsbaueXQF4qFkNXDKNoPdW4mu182LIvwxEbe
         lHEj34GmyMtSRID4QwyeTACVn4KNJ4gKQVIG08eP9xYL13Cj/AZLbiSsq54+vlCCH5Yn
         eFjP5P85kZAe+lt4n/ptFr2nfxADHNYuCukZ6gxasOP4m5FgDgzcIW1+f2FGmJZPhFub
         xQDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230003; x=1798834803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZhqWQGoUDc3ObMUocC5wdmh5Ob7zbSIVI/PiQjxrcs=;
        b=QTlt5jmiLL9IkmfUVyzJpnuj3Uw1zj3vvGtK7bWRmoKGs9tqIWitrkRyGDe4rS/XGX
         ppNAN8iz7iWjOwWME25ErP1/4e9NI8mGS9Xwq9r94qEdC8Jnz9yMXD0yjxmT/gqbO4Ms
         RTDgZxdgP16JKjSoKInADOgbwEOzzKt5CbqdWiq6vBhXZnA4h3KrsB/L68kF9zSpnHfj
         Ci4vX8wzgT10uxVT2r26tBh8HN3zWjFJbzos+oAJrXAiGbQMX38ZSQyTsgml4VnXa7ey
         487u1UPRuiLXo0FCpPxQFl0JsIIsLo/pr+llFn45cyFi8dnDUkG9XRCGgdRcY05qgwmj
         ne+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230003; x=1798834803;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ZhqWQGoUDc3ObMUocC5wdmh5Ob7zbSIVI/PiQjxrcs=;
        b=g2gFpkD8rVkPRUt3ThoSBLMjmRXjtaQ3DfrUtTgR69qDIeAcx2dRdKhH/w7Va2eFXw
         Iym/jfcLTNO8Sl7AtwaV3m+YnCLPCWbMp/8vndV/vKXjeXUzxs5BKTlz22evysgEsTaT
         6p2YzHY4xljgG4cd4QZXVZiwcxy3jwyrcDwmE6mHb5/njC0TpEjv+73PZhkBTvoBZnEW
         DcFqo3sHwndYM5LDuPEWx9vDsce9I1twtVQeIJ0u2IHP+nvtC38dbhhzFIYEIBvaOkBd
         yJ5E2g0X2u4ZxPk2NgRfnVU1rGFYcSNPZ0CdpxDhMwrhW5kwPmRW7M+edt+m8+PVZKvz
         bOLA==
X-Gm-Message-State: AB4q+uFeSJyy5ozCxWIXG1eGVIJ/ApkFbaWqS2gJaAprK7Vuc7Ql1LMm
	7b/X054SJfTiW0Y/h4ZhTsoHPRhQqjzFKLCJZZDHLODQ6yXGxKR4M4I6Bp+um0QojazhVBY5XZw
	6rkX1d2RDP4tIu98tenVQMZ1Y+Ds+H7s=
X-Gm-Gg: AZFdTZf7v5oJjfMT+uDBYCdzQHbDUDu7Yo18cDoc91/JpWw2xj/zY1dNXN1yxjGEPOo
	u5iQlAwKXN7uIGP7uLeLHAkVvqLsYW5P7y3WpanAsYVbNhiTjMVDFQ+fjRhTFKAkLTgQWvpKy2J
	pEdmAkABr+XpCCeb4R9TYsdtwRqwq2y3nCUuSuG62ckJQP1zuxC3W3E6bOEyJVJ4Z1oSOGFPfm0
	ORq9RDixLUzjMXInH3Hr36CfL8KvlVXxy8+lEfqas0sdT9BbVOtmOiZVGFTG1POQBivLptLfHRz
	RRze4euOPwLsU4uZ7lAo259teYdF3Mp1dMiAb6iuThr/B9rff5wdKS6xIOYqLEljGMiXpLlO9WU
	6xn6zHUwVVjDQU0ofiBc6cx0ZxE4I1HhHc+F6KMJBfhkBMlqy5qQwF5qOZmCmwyAgimG3EtyINq
	VdOs0ZAx2rKMg2aL1zgS6rd0XwXcyY+0OP3aK+OZOW5XZM+fHq8BAKJkWHoo6DOG0sffHKIbP3o
	CA3laoom2bQ1fay9o5Voob7gWJPvEOedHg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bdcf8911aamr199821955e9.8.1798230003072; Fri, 25 Dec 2026
 12:20:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797349889.git.memxor@gmail.com> <517d56c28eba37916fea1b80c01e5eeae4318d31.1797349889.git.memxor@gmail.com>
 <179738367697.23203.330608205858893528.b4-review@b4>
In-Reply-To: <179738367697.23203.330608205858893528.b4-review@b4>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Fri, 25 Dec 2026 21:19:27 +0100
X-Gm-Features: Aa3M54pTfbJ0-KEF-oCVnEKpbna9D7cztByLs61wXVPhg_V5fk2qa2w24BYoNRE
Message-ID: <CAP01T76UxRWJp+5VYAHgRBKAJwULUAV6VDpLpp3YBaGTAUdJcg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 10/10] selftests/bpf: Add tests for the ring
 buffer record API
To: Tamir Duberstein <tamird@kernel.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
	Xu Kuohai <xukuohai@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 02:14, Tamir Duberstein <tamird@kernel.org> wrote:
>
> On Tue, 15 Dec 2026 16:52:18 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> > +     while (!err && !READ_ONCE(ctx->stop)) {
>
> READ_ONCE/WRITE_ONCE here are volatile accesses, so this is still a
> data race between pthreads. Please use __atomic_load_n and
> __atomic_store_n with __ATOMIC_RELAXED.
>

For all of the cases where you pointed out use of __atomic variants,
I'm going to let it be for now. I think Andrii has a preference
against them, so I will let him decide, it should be trivial to
convert independently. That said, for all practical purposes,
READ_ONCE()/WRITE_ONCE() should be equivalent to relaxed atomic reads,
so I don't think there will be a problem in practice.
