Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845860;
	b=dAFzT7wQ8Zy+e1obWcfJB9XGZ7nr4OYQzXfrnzL9cTaj5wosLUnNIXGndXGb8YX7gjQB
	 ZkhF7LQzL+njq7Gy7iDoqiFgchLqqZXgjVXbbhp8RGJfBy6+hnqUB1Ems3EB7siZw9XC2
	 AH8LPEEGAK+Uk/OqBMigWQU9dhnv9N30Fj70MVk6nT2iFZmqOZcRA1bFWbbJ9V6BTAvoi
	 Apow+f/vnsbamPDloQIPLRdQpqez7ZZEYCwClMtSRli/hdqTKv7L5heAI6N4EezxHsmq/
	 CSeWDfz0b4n5TpClXA3BreVSdaT0g6rJ6GiS3H9GjMHiuXhBe9kDnO60OC4zlxAaSag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
	b=jiI9I9jwIWa65x8cUeF6QV13laktIbQWyIzd1k44rpa6p6pwCxRFvMDO0lsrqVvo17+6
	 JeMYNyImMGA0kVuatZqrNGRPSVRQwJ/ZySX5HV3QM4BmAUbEIgHpwK9f8GsMWz7z76vom
	 txFsQkssyapgoqfpl4VcQHgKLAEFvXNx1dEHkY30k6cDyP4xQ80XGDpyU5Uw92gX251au
	 00J77IWYp/vP4hsOVir7/o1v6M8wTy3di2rF9ym5vcCJShRzeOEsZpXc/Stg+icUR8Gqh
	 V8P6xGobBkSg43+zfxqoBD5taaFUaWRtM/3Ur484I/qkIq9jiOaRYrqFGQAV+WF1cCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5038C606A684
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 23:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5038C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd7794a8faso4988352137.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 15:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845859; cv=none;
        d=google.com; s=arc-20260327;
        b=nVuq1L83qgQKpwOMzPgfyz08ocK9xUIr7Al+1Qp61nw6hpAvdOwpSDdo1kjsrr3cpK
         0J3anRuZBzJv+RhYvqmkwq21IHQY62fOdhpZj/AqPypwD1eH89rNgErBapGCS3TONaKr
         85kw2JB1Zwg5fkONfZFzouabFgiUcRn2s4NXuUAa66TldL5WGjyQECDw2e3GNN28KKC0
         ach10a/8wUOz+0s8tGGfiHGTvCoXkGYdFn7ZmSePR1CUlPrRVFSYnpf09abLXoaCFBZp
         4qH+SlBHRO7oNu6IrIvzOgRdprE8cGKOWTi/v2aqvZyBqfFx7omhQstkvk94+l/rVpLd
         izgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        fh=kJCN4pDR3iEM9zlVBY1JwWgDSk9UYFbuhhnT33gMm5g=;
        b=Pwi4F61LVCUn4C3BIHL7jYtNHbFiWMnaxFysK4+FJWLpqOt1ttyCCr+PSkvNaa0l+p
         Lb+96u6qTKMNjvXJ0bSp7IvCYCRoIfPwE8O92UpXwVBGQV4UTIH0Xt4zdfh/ojthKpIG
         8kg8U+WKngnaN13oZEtfe/wkT7Khyoe+DpsvvS/tOm5p0077o8xwUYc3MkKIE4RykwcW
         Ee2dkazd+hauYgMlOMbKhXtMAoWVFaCZmASFBcGOsEPyu/v9tbSKcnM5V/oelyOHf/ZI
         3rp0xkgLQSay85U0oZ4oODrXxpSFMQc2Nxwvga8sE0qhAiwvr8AUGtU9ilCUncjOpwTf
         F+0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845859; x=1799450659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=mSdtSGDDlBBxmj/B+SUjKi/d+h8gx9lrgUnMNLfpJ1mT0W+xoHhT+N+9KfeZ6gU/qC
         AVwbA/MQnw66b5F7seZLGkWw6fO0b12pKHhYwrqqM98UL5c6L+N8u2oIrxYKfs2VmVUb
         01q17WyQrJU3svy+I09Lpbturq7D7KIWlWFSdYXEmLBCtHqPu2sbQDaG0frNXCDXexmY
         vLte4OP3FM2T6wENkd3j3C5wRh/G3MIrnIh6GMLLygypXoxoSKcdax+2nfzXg7XLbN/k
         Y570KHcqsFKj5qtz+D/uF2PLx9D5Fk28ZT8flEp9PVKImPLPUVBOhcSKyMB+SX24dSwr
         pPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845859; x=1799450659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=paywYPTNBBd1Id+grrzjoQxq4e/MCeeKSJtBbaCR4pM9QrH/Eee8QmX6DSoWQAPe5h
         TORASsw15hdMjdopZ7iK7sLwPaYIAZkguj33kkdwXATOu7YMXzvbS86qCxaqsPPsvckg
         tgnCzo+ghn58DOlUZI8iP4p5ozpnhmtB8zCvYFEuw9RhHJdhlEj6MqOsKYvbU62WSIWx
         l1/BjYm2wb7rxkRseng/pxb7AoVY3t1nQnX0u0x9EXA3cCSB8ko1Ivz5vMeDlNawPJXV
         4+qQtRwZ5Fb7sd+kTcKRry+3AJWV28rNiHInwlIrHWcI5H1V00iCqapTui9jFLH5Gocy
         ujUQ==
X-Forwarded-Encrypted: i=1; AL+hErHvwAnLCcbRxVi8r8cVGfJiSlZrHD/CJYPD5aFwz6lSKS8OGzNUH0bFrus2DYSz+ea1eps=@vger.kernel.org
X-Gm-Message-State: AB4q+uF87XX9U2RIlC9OUHtuVUFAeMt9MtifUJJxFjohH2l0rzMQmsCR
	+TiPEwbDT4dMu74HYJCL4le/Vf2jAqp/QQ/BFOAG+HbJcsn5g2+/Twt/1xH58XZiGrb91mlho/P
	mAIJCia3UnxCyQl3mwB8Ggxt1C2KpBcCX1ON7YIDyaQ==
X-Gm-Gg: AZFdTZd1b8qHM6n5RrZM6CAon+32Ao40d2/UZ19pS11Ffp+cI7zSkfNLzvjkBcejVSb
	2bm7RQYspAVlxYYruWunl/JmetbES2hZHtUUnTzo9ZmfcJfCFTxrtJuHDAibmfFcWKacvcN7Inr
	02kVFfWMm+AXDpmZNaAS/xMRFh6KtTp2StUrbasGS3lQaAIvKbhZnGrNJpThI+vAnol7GBKwF21
	ZSwOGQhZ307HDGnFASCDgeRJce9GtHkU2V0q12ND6ac/qxaORwAxg/4Biuhzd65p8t/to6Lbeay
	X2QiDJv8VBYsSWWMfrG0vATmczm75EX6zYHwq36fuyqactH1Pe99Lp9YQHCE6Q6ozmlnXX+2p2M
	4Oni0MobFlqrors3btOhJfVYQ4dIlNmBsG1Q4qI6L+r5EJu3w7zE+JEmBSA==
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id
 ada2fe7eead31-7ddc00a2151mr10096968137.22.1798845859292; Fri, 01 Jan 2027
 15:24:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-3-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-3-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:24:08 +0100
X-Gm-Features: Aa3M54qSURpscF3i7beJxnJ8463NK5FQh8DCUe6S339xWd03uYyv84xjhFAkVSg
Message-ID: <CAM1=_QSKAkreUVYDoERq=BfWo=AbZjFeEenu6yt+hKnu42OMCA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail
 call index
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> The index of a tail call is a u32: the interpreter and most other JITs
> ignore the high word of R3. The mips64 JIT compares the whole register wi=
th
> max_entries, so a tail call with a valid index and a non-zero high word
> falls through instead of reaching the target. An out-of-bounds access is
> not possible.
>
> Zero extend the index first. R3 is clobbered by the call anyway.

Please clarify the statement that R3 is clobbered by the call.

> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mips64=
el
> (malta) with BPF_JIT_ALWAYS_ON=3Dn: with index 1 and a high word of 1 or
> 0xffffffff, the JIT did not reach the target before, and does after.

Please add a selftest for this if there is not one already. It should
verify that a tail call succeeds when the index has a valid low 32-bit
value but nonzero upper 32 bits.
