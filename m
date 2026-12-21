Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871364;
	b=WjU1g9Tnxy9Tn9xNJK25K0RNw8WwXFHdzauMP10Os7wXgFOpgwgiX4o8ZvUJp1bnYCw6
	 vGybEdADrNozqjMXSKJf3uRDnM962+btX/PG7Zbi/9FZDMy0hkVvI6VkGmxcwfEPuOTPZ
	 Ju6okHrf335L5eRqR5z12QF5MMJg34mEtptg0yQ91MqkjiUxMi+HVycRPaHVvPQU4KNYT
	 9hBxGzIyFUav495RlPuIhGKJqeb+juM8retntfF8O4O0boc9gQDiCEss+Ebr9BTgEKKft
	 /tYauj7BrKlT2XAeECxhjMgdvQ6BxraIz6Kjb0UjvP3FpLKoH2TiitgnJCRJ6w0dzVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
	b=iN7Jsm0VSWIZYBK55pugA3eY/Ctia/gYaSYHrnsrmM/+OwvWAUh6o6nZQkRTisTwpjG/
	 b7SePf2cODbfkEgD/3JWgxNQQGTE5IpWk8r9uQJQhPuNzY8U+r9vk1zugE9zFLdfvXJ1/
	 9IS4bytBOWhS1lwHDXSr0lkRdE7KteMdNq9s11CijLBy/PNEQC2y04+spBy8CEjw4LHn6
	 mP48rnX/RkGum92aVZGYrRooa6q4SPbE9kbDPM775K8StSQqVgc6+45N5KcLK0lfrv64o
	 2T/Q0l5sWuocT5kQW/AB3fic94ZAJIFr/zQALY7i1TcA83xCgFOuFHt08AFbqvrC4Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=TTG3ZO3Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4176D606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4176D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=TTG3ZO3Z
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3247280eec.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 08:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871363; cv=none;
        d=google.com; s=arc-20260327;
        b=cl/aRdbJdivYGZQ92G/Fm3RweY0CaoHOKB6LdQhlfZza06ISfUmYlPanTAEmQL4iis
         wUsdw3PBkqju1hdYs0pM0+/z2xr6yL0CbY9+oa0hN3QmoXlL3wbBJhiMA/VY804Wooz6
         6AGdkcOQpvI5uCCazl7/d7cUYxZrJwRVWBj2JmZe/DKejlWwQReuAlyEtvupczsP/VAZ
         UEP6yOyCtKei7+YNHvLIHlHnBtG0jwD/QPRAC4evmZ/uqLtLsojBkCtFH5ZUW7YnTXYv
         jNpRnDPY+SHXOre5pOl/5aBwdz2qP0D/roYszUdxhDlsFNynGXRFwbC9+omqAqYyMWlt
         Rz6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        fh=RqFHBkzqJaEIsmcZXyZ0yqGR7UELte6HulMPaBH92rY=;
        b=f7npIV+B2HxlMvBSckAGnOSf1uwffMjQpRqeNLWo4t7NZSExvRDbmvM7amhg+49ewy
         iFisxYkiZYpNOIGuouK9uvwcsRiuffqPyjFqt099J9uO9+rXv+8rGyoIamUhBAVPnPwR
         Vm2Id8EwcVJEXO31cSuS9+wwGZy61kNHwbRQ45E3O5uGLr/SseYRL6EBMdgRgyzTCbDd
         IhFOGdLynNIQdlEMJhE/yZpBvveXJ+urvLeJkl6dwqKXS0/zxfxQbXdjrlmZvTUd9iye
         d6b/doO7eFKAZ8NeteDOhzwmvOa+kuQvSLESqNTU6C7sPrddwQ7rLARnYvl1bB+kU2hW
         kcdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797871363; x=1798476163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        b=TTG3ZO3ZqU+hns1RKHr9mCx7Rw3zyJE55qItv87D3pFnqOV8oJSeqdYZOPYx9Sa8ub
         M2o/yQeZ1YbA4PIKM6E23V/d2Ct1fG26BbWNK0y+pjtrDsJR6ObOMdjhcGrF1ZEJkEsy
         vREtphCa4ELjizHiEyMilSsxKirTViSN6rxZwvfZyE+Occ4ztD8HBYb/gL05sdI2X67R
         LVaG5kgnMKsd4XBE8gp6s6EWI6dsb3AB0utvxxsxOWu09WLS6+fUPkne5m6LTkF2dXvS
         Dfuk58qIRUEQiPgyZd5O/JtKs+BIGxHhefqy7UfdPLj+jX1DQDE7u4RlCzYQ1WwJnKfS
         cTNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871363; x=1798476163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        b=omHj8tBr5h4WN9koJVOA74+2EKpslfD2veBq+f20PNOPI3hs/7BpeLjbrkCyWqtvEH
         Du5wai8nTv8FTXOLd7H5ym+rRA+XqTEao9Ifnf5kzeMU9ez7GtUfO2wVSzf14DFX1qwW
         bwwe8cRitDzXRzJ8jYCcBN/7hfNUPDkp/9p56JqH1VGS0aKVPGxP+A+mumj4aya83Bqh
         7uRhJk1EpyHmutTHlfd+oPQ1Elmy539aNwLRFi/+p28/ppLdADS2HEnvBNyBjg9fXKdt
         k3VtzAnEMWI3pPlK8VJLsURxBmtwe6HInGhzBMNY/rTrX8n3XvVMiEiBcExZgZX1e7hv
         UU/Q==
X-Forwarded-Encrypted: i=1; AL+hErHnsxWxNV7kBy51RqmlHWT0EW+DB5HJYRH7NBLt6U8QKD3/Kqv+N2nfxPYTXZU86BE72uU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYWRxJFfOhiNnei+Du8ULIXMuVXudyhS83MjN4SG6MldIGNKZY
	AfpmZW8MFUR2ZdCuJh9mopFZhooxkdKcgEMASjyfnWDxGdp3SRqqQx04waCsKtraujinOkSZL6l
	h8QRNE3oq6QXEiMzpqQ6OMG23rJ3Jjp14PNV+fR3K5w==
X-Gm-Gg: AZFdTZdI52i/FW90mVFWDTqDKO0DKPahzSY5M8z4hYrPHcEp8+v8UYdob8prbfOyeWJ
	/MPjHy15GgwKN6TkPoDmqAUu/NPUSxaUMHfAxRUGenOfb50PEydV/sM5Wv0H8S8tColCX1vfi1U
	y+7N+gD+AYXU9P7cKlMzwDVgYLddkVqRbtN3uYxg2gwR1CyV6ttMKBX+m9kvRt/L47ffYzWC+/3
	hFLowe/774clPWJvYlRu8XVegj9mdHyUy63ZK5NXix3CUjhUUrsdYjCObFbiXB/05GcrGGm7rVK
	nWS19N1sfocnZUb3Gma+gkbcMxBYt5R8os92sqoBCqOLlQqmYGSYWX6q/Yf1z/m4odgwZTpcemF
	ghrmpvgOOET/HZsaLV+Yssmwe/R4KJK9uRs7HhVkb1U1l7zvkpFcRPn8CACbqQnHQsp8IJlYc3H
	VtLqEhYlqjFjKK61mY50L5LR+daT7+JyI0k5S4DWDZXT21NSexeCIZI3yyA8tjUlD4yASNCy1S9
	Xb7N6ztLAtxTkxZdPCddLBUKLyQZLXcI+AecFiMwEQBTcag08ifnXuYRwu+0KJYt8E3PZXsIsQC
	AfYYGbmYUqVYPQ1Ju4VxR7zKB31kCGSFfL/rNyg/8+ey5Ypb6K7+7tVzITcbKAnjSGKN3z1BfUi
	WjReUzQk6IkVLZQ5nCfK8e2zVkOZ/Hofo+KaJOtvpig==
X-Received: by 2002:a05:7301:e04:b0:386:b5ce:4627 with SMTP id
 5a478bee46e88-38a9a4d2628mr11352628eec.30.1797871363152; Mon, 21 Dec 2026
 08:42:43 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com>
 <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com> <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
 <DNOUCWVHB52M.320X6PB6RACIG@gmail.com> <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
 <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
In-Reply-To: <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
From: Langston Barrett <langston@galois.com>
Date: Mon, 21 Dec 2026 10:42:30 -0600
X-Gm-Features: Aa3M54ppoB9yU5PJAXKG-BizWmoUxxTp_2aPyDC4qZNvT3G7WJD7vpyO-VECKAQ
Message-ID: <CAJgWQAo7CJkrMSDajSuYu1M5rmH7DPU1o9VaiGK6L4LA6cdOqA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Helge Deller <deller@gmx.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, linux-parisc@vger.kernel.org, 
	Langston Barrett <langston.barrett@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

On Fri, Dec 18, 2026 at 10:56=E2=80=AFPM Alexei Starovoitov wrote:
> Applied patch 1. Thanks.

Thank you for your suggested fix, and for the review!

> I bet you did zero testing on powerpc and just send AI slop as-is.

I understand the concern, especially since I clearly used a lot of AI,
as I disclosed in my emails. You're right that I have no parisc machine
to test on. My v7 cover letter described how I tested patch #2 using
QEMU, including that I was unable to test 32-bit:

> - parisc64, QEMU C3700: I could not develop a reproducer, since parisc
>   has no KASAN and the overwritten bytes, in the frame marker of the
>   JIT's caller, had no visible effect. Instead, a test-only check in
>   bpf_test_run() fills the slots below the stack pointer with known
>   values and checks them after the program runs. Without patch 2, a
>   target that uses all of MAX_BPF_STACK and loops with may_goto
>   overwrites them, both run directly and tail-called; with it, they are
>   intact.
> - parisc32: built only, since on QEMU B160L BPF_PROG_LOAD crashes in
>   bpf_check() with or without the series. Both parisc JITs build
>   cleanly with W=3D1.

This may be inadequate, and I would not be offended if the maintainers
decide not to accept patch #2.

I provided patch #2 in response to a bpf-ci review; perhaps it would
have been best to just mention the parisc bug in the commit message. My
main goal was to report the bug fixed in patch #1 in as actionable and
constructive a way as I could.

Helge has asked me to resubmit the parisc patch separately, so I'll do
that as a v8.

- Langston
