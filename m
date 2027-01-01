Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845895;
	b=fmKSkOe0/nHjh3AMpgV5cJH6MTW5fDXPp8OLZ0tliBBRni+ifnjAhhf2LkoGmVKLDR+p
	 sIRjP9XWnbCuDgT5qYmiBwJ7c7igSKYkMjATWkEOeTuXbfBKwLTgZum2PGpqSGyW/JNBN
	 8LPIPODHfMOyQmzLui6Ji64ITSm8fp/jo1EEoVFKt/MhcpTTzh58PGcSYBRMJQpeMfErg
	 kGHO7/3hkLz/HBQFPgfG2PiluvQFNTrFR5GwSi0WSLoM2LL9Pw2fvHk8vHAnHcgQ5iV2B
	 y3VhxOAUqDOCuubKfuAYRJ/7pKhYvhTm3uNiaVDbpQzURDq3oDpAvsf9jgzhfve1p6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
	b=AChUBM8WQbtfh33X9vZlJOTKNm/Vp2YdQSn3g+doe2h2TixeNj7Ac0ZT/RA4/vSdFLsx
	 gneeO2UanzhtdiO8dX5tvN31hvqrWaBjx5X8RPFPNaZPc50IuMu8Xx0YSz4M2s5UWmOkw
	 T9tkkl7zzh1OqHe5B3ki+nZtm/xsazW3rXztTcrjFwD113v4jeu0loKrkSzEEkUnU2osu
	 ebZduqCmubDXInGDhhn310QdfWO+58rcVcd8s3QGUVqkH3KUrB1Qva9zXTJybXbBC3FJs
	 suKyoCYaTvbEkqir2ujbCmxQ8Ir6PCtNw4uOgGreHmb0d7LYGbMhX+OsggkS12A7KFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=aL1pwxBX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFAD606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 23:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=aL1pwxBX
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04b691931so3027870e0c.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 15:24:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845894; cv=none;
        d=google.com; s=arc-20260327;
        b=oadLvvKai0ffLGAT0TKrws1mocCIyJMBNqwUZCIvaHAl/Ldh4w+p8GQKaiuyGtUv4j
         cKN2dDWq5w8ae9XxWJZW7a/ZAv8emstugDgP9G4u1n45kuhGzWkCK8iPyhEIf8urfmMv
         pup+Qu1Ho6oniF/Zg7b+qYSuLFOBecBL89T1Mx/IHsBDwkZf8xbRRyPRmoTO03tsgODX
         ukfoFi6hATs+jAbgn6S2d4MWDzKAF1lnM2NIcKP3AjHI6yHzlHGsmfrcJ+gLv12/qbMf
         QloBuBaDbP2qDt8Jgg5InbIU5PflIA611DEEC7gLFoJ/V0PtV2eocxSFCfDKJcuGcOaa
         CfuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        fh=OHbGeJYb5kk5KeH3vdZc+IWS6IE0CaOKJ3NGNIKKyiM=;
        b=eqAeNlOp3XV2FblBWKYW4luUc74XDK4DOX5zytJ/UNCENCNiYcszsMXVBMJaCcpgNo
         PrmX5zk+Iz9OGrg8cLvx7flcIGLGYWalaLl/eXcGK1zeRqE/5BtwtiKxlZIJy1IgzxJV
         1+hpvXb3oDaR22OEX14TNjGWewf/h6lob/lF6B7BLzhfH5VFpod2xRMSRExH2nJC8EAJ
         DljpWUQvwvT1cu1gnHt4aUNJJAqELD4CdOe8FrYUhJeoffg4nShg5ToBfNnocdi9sk1c
         ZbvXKrVFNO2yAS4ZNCI1vEnQpTF/CEYLUjNErCIXyB1NZrO5gzMFUmlbMnzffCHldn4C
         wvlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845894; x=1799450694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        b=aL1pwxBXRvIqUrH62ge94jhO2WKDBV9vfJim7ZgfWygNAzxUMh4wSCcUdhUDnLilc2
         9lYI+DLuS6cuNUJR8FbfZFShTnAZaC5KbYeBD2s6rjL+IpZd78Khv/hf2ccCsd2LugTj
         FVULBgH4NjktT07xBipZ6Wws6maZ0IvklJeheramGUj37lsPbdfkzeKVjbf1VvQvcWSY
         48XX5HAmSl1fPaVXomGY2l4xxN2zjJu4NH6jlp4RJnPg77e3h2moJK98MZqMIGEFespW
         FqRlEch9C/2MxIA2k6gsBwucN4SjR90JH/gqLM9Pm4Ozs7frzwQEhMv+s8st6bB/SgQ9
         qYjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845894; x=1799450694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        b=kMtKYaAhVm8bvp3GxnXwG5Pg1H5fiDirZsWB9MM1vO0vDrYcburCuxJWRneSN6ZOQa
         DdSgHj2aFypV7ctZM8puxQjWZSrK8ikGPHrcLpDxfn0Rf3D6DSavYmzdRp5++ZYouw9p
         78V2Ii2/s+mQrmRAuJKYlju0I/zLxBpwUjZR6Ve/RptBRUMz3XUrrsD7YnyqJLTrZYTP
         VprIClomPVVvqgcj72XQNRrtUiqYxbqwRshrYr8dWWfJOQIzRd0PwVb5Wq1VUQHNoBsz
         MdIIsASlRj3pfz/j1rhN7lAyv3c+ZPRTHOMmKVsBKRD05TtE2rbHYrOz7ZrozGJVHBNh
         Bqew==
X-Forwarded-Encrypted: i=1; AL+hErEsPENfcKQSQ/hrRIGzm9rT+mUMLPFapcoA9FMEprNHnzHbneqZCsZv+ZAqp6cIsHeYxOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVlkk2g51w35z56b8L7T3oOszoNUyiKut6Hp8tRAN3qt2MyB3o
	PKFqMICFjIJL6rBs+s2zsKH/T07kyVlRLb6RZb1trlXfYiXPV7qCN8fMiLQ6hNIlYRvTWle2QVe
	1irVXtFHSQ6bh+R/ksR4NvDu8FpHjCXPC37SJYDuvOBI2Xm7qTGId/W8=
X-Gm-Gg: AZFdTZf6KrvjBRA9pTsDldaNYAHpvtyF36JkXJG2QRUjNoUIeE+qrJKkwhoP/MtJlq7
	yxXf/q40kBex4zcByv5IH6BUIAItGZykiEoAMe/ep3v58ZSOqf0LTJATPt+JrNkPh8nQHPnouxg
	NSlAjtgdvvXK8/sYydsTYk/pNtym1aK1qKaYjcxb0ZB+0DdLqxmzfkQ6D+b+xqaJEMshF7e1l0a
	6WjZ//f74xjCi+p+Nd3m0Ahyxl5yqz7L3QW8s26CX/6pJMP7pgLTpa2Eg/R2bkNPr8V3OVDNauU
	UWdPyVsCcKJvcG2xLW3RnMQMuKmlEV2qD4p6Xa1yulgZjXrPxLT4I52YQZdVOOk9apVzYh4ddFA
	yxZtPht7JXSjKAuA6MvYd7sM2ca3GmjV//TU5J4rUZH6kF6b+mRU6zIritQ==
X-Received: by 2002:a05:6102:2c01:b0:7db:7fc3:2510 with SMTP id
 ada2fe7eead31-7ddbfe66d31mr9102557137.2.1798845894409; Fri, 01 Jan 2027
 15:24:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:24:43 +0100
X-Gm-Features: Aa3M54r0wpdhibci266dfwU1PlojY4nrYwZR1QNtkpwd5Bolpz4Rkb-QerIb_Jo
Message-ID: <CAM1=_QT05tSP4YGx53RORmyBCQhrw6KiRDadcE5CehT3O9E1NQ@mail.gmail.com>
Subject: Re: [PATCH bpf 0/2] bpf, mips: Fix two JIT miscompilations
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:37=E2=80=AFPM Utku Erol <utkuerol71@gmail.com> w=
rote:
>
> Two independent fixes for the MIPS BPF JITs, found by differential testin=
g
> of the JIT against the interpreter under QEMU:
>
>  - Patch 1 (MIPS32): 64-bit shifts by register overwrite the shift count
>    when dst and src are the same register.
>  - Patch 2 (MIPS64): the tail call index is compared as 64 bits although =
it
>    is a u32, so a valid index with a non-zero high word is not taken. No
>    out-of-bounds access is possible.

Thanks for the series. I have a few comments on both patches, mainly
regarding the commit messages and missing regression tests. Please see
inline.

In particular, I'd like to see selftests covering the
register-aliasing issue in patch 1 and the missing zero extension
issue in patch 2.

I'll review the updated series once these have been addressed.

Thanks,
Johan
