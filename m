Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209955;
	b=QXi5NnlXprnlVxRtEQGIwMYrU82YG82cLQ95nlPLYzVG4DcLPo6deNlWNDVJ1QLLsyiJ
	 R/J+T62f69cNtRsNpm1ssH6S833Oly37ItcsXsb8QOZc8ofyypYbPI6dDXMaNnvb1lzkZ
	 LcS11/2lU+2KckOSz/uC/ICmKky+dU5awmonh69F2B5NB/LbQ2QbjnbDp9HSx/hRCInWx
	 Z9APfUppoea7TcX7GXGSF9EDW4EK5A1LR5/gQIZPl+gHxUQbABm6qbMhHiupP6153jVmw
	 SktyaRLqFjitW47fc51t/58sRonJKxieiClvYnAi8ivfLO75mrtlQ2rTpVyNH8b71kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
	b=qUPXZWiS6QuVopJc7ZGD8emoHrUnzPrDO/8SkIcg5W2hGy+LkZ7D2bUdvE1lolHQD4YD
	 IRdxItLy32vtNCLkBCX6b5l6S7RqUSDGc0EUTtZmrAHitsTtruvaMTDiQAOfRsWoXBQYx
	 2anrKlCAVTIvgsrJCOsNARWUjoGnExbxni+bprAUzHleLvN//u2HvsGWyA/o0qBy5pAFK
	 WLc3g4wqzU4RxwMObqqjX7q6t856Kz3htBELFreYt5SviGRNxYrcFrzfq2zTpeaFkvArs
	 EJl6TM+q6dF/S0CuPfy9SzeJi0aHTnrbMrFxAv9L1HyjR+IphunR8RPWjgz4KtsGpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=r5WfMu5j;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7B6606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=r5WfMu5j
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso28602695e9.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209953; x=1798814753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
        b=r5WfMu5jG9AhAj5lCB2ESYPfk6FEqt40Qwn8GE+amOCjtP9g7Gx+iuS38rpt7zpmb+
         bJ9anYPGLN6hW7SN3G9NN0C3yOSEUHmFtxFiFTyujEislujsNLk6JCw6zTyGkfhfbwbr
         KcfaqDztu42C1XQ4LNPXwsh66g1fNZnNCC7Js49Ul7XvzPfwvl70aiEwqEqyHOFMxagC
         gnarSgS37ivBhkmXq11zSRhGkSlk+H2cfomf3qZmQORXJ/PhW2c7+iMcx2vXk6JCNHB0
         KpNLKh9Qgg2bPvIKt6eiB9iuT3gusdrYLjsDhS9KM7b/Esj7CsBmo7iZCuNQf04PHUH0
         6RJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209953; x=1798814753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=20xz+aa/ZxmczdKnQ6QhHpzt6AzNj8LQebSIHbrsOzM=;
        b=QiC/TZQuKQZu1OMqr8OAIOkcbVRlxWEACZJn651W/co80TMTj1uNDdaryXcc5JIZyH
         LL61xZVeC/2DLdZFKmHeO0JMa1GljaMIFhOhz8T4tKrl6ffLPSdERU50E22DY6b0VaFl
         ZL8zPgYyv8txQM/YFaC+wsKwC1mAn74vrFy2zcpGOER3KXQ59GuNsK22WjxH7JO3QI3l
         DVmoTwXyB6DHmFYAFH0L5pvWPE2DCAARaTvFMkPsrGT+BPth2JDF4lEDFrIMsS3JyGHk
         27Bg1lhdZwjT6SJLwQ/DRB7LQXCB8OepEL6l5/QDJdBjqCwoW+oOuoxqjwB6jrj5Q2NK
         1k7g==
X-Gm-Message-State: AB4q+uHfHXHRPbVyzzc0WHfM9rYtUUvZWOGjiUb37BEPZuc1WtXBLSaF
	6Q7LS5z8i5WN1LTAWvKvMdCSDigT+cQEA8zCzTqCDooun5Xw8nwwHKyYAzBADuTvqReY
X-Gm-Gg: AZFdTZcMLJx489/PDF9dGKkfFXRGB6+5oq60Ryg+lMcC8UNyFSYRQCoQjJkGGGjGMtb
	+kuIaUa30atx4PFDB6QjM/DRwQP/whCRJ9PMwhlNG6cNFvPhDZb721TkxRbE0mOWDUdq/hjFYJy
	t/6rySIs0ItEgXEySjjTeUqbJj60hwHp66qrNrF6WYGXPRotKo19U631r3Z7UsaV/btTzFGSyok
	ozkugpvAoLouUyJBTvpK+JnQ933MLoFygW2KjHPWKY9k/vp+EDuyMNQlh99+sJFGIoyz8RryXZ4
	a6hu+9adHE7EmoUXvIh1URkyeEbeiQIfSDUri0m3DzHMNY3do6R/clsu8Gc2V2pl7NRmWMMTDRa
	4MLMHFPYaKi5GUKy7aZEi5ao/pUKV40IK6JYSOW3/FMZUJ9nAKPEJjrFG3rpTT0lDWwCkfYBFlA
	PL/CWLsG62onF2GrNi9qiETnT92geElNZ2Rsbd6zb6Wb+f0X/f4f3LWTetq2CFURiHJm+yNB8am
	lW6fRjyV707/PCvHGeXEASpZtgDvebH9eIMPZjpqmb6NTR6DGNSECoKuIc/hcWZ7DuU92TP+ePs
	Iqt/GpjHxtM5V6W+RQ9NU2T8CpCDzfU7c0fyQTiCYC3zqdmjTNu/MwhR5bCSBl2c2nGanMXMZ1t
	v2Xlk08BxqJMNRRIaOiNUzhzuNum0r/88RiTqXvlAhBeNTEhj23a8dDiNUjUqHp55h/vcGQ/ei0
	PTMuCWxucDED7tGbUzQEZGZKUIv3oVsGwrl+WZDLB0wL254kiVjjYNGYI1l74=
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr207086275e9.23.1798209953117;
        Fri, 25 Dec 2026 06:45:53 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm43109144f8f.44.2026.12.25.06.45.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:52 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: Test sizes and loops that depend on the packet length
Date: Fri, 25 Dec 2026 15:45:50 +0100
Message-ID: <20261225144551.26621-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288279@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-15-sebastian@sebastiandrazsky.com> <sashiko-outbox-288279@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Do no_perfmon_no_const, no_perfmon_const, and mem_sum_no_perfmon below
> need __prepare_priv when CONFIG_NF_CONNTRACK=m?

With the kfuncs in a module the whole file fails, not only these three:
RUN() drops CAP_SYS_ADMIN for all of its subtests. __prepare_priv alone did
not help. In v2 the two kfuncs are __weak, and the file runs with
RUN_TESTS(). I tested that with a kfunc of bpf_testmod in their place, not
with CONFIG_NF_CONNTRACK=m itself.

> Should the __failure_unpriv expectations on mem_sum_no_perfmon and
> no_perfmon_no_const be guarded by #ifdef SPEC_V1?

Yes. v2 has them only with SPEC_V1.

> Should the tests that exceed MAX_PKT_PTR_OFF on LoongArch be listed in
> DENYLIST.loongarch instead of failing unconditionally in test_progs?

They should not fail there, but there is no DENYLIST.loongarch, and a
denylist does not say why. v2 has a tag for them in bpf_misc.h that skips
them on LoongArch.

I have not run them on LoongArch. On x86 with the limit of LoongArch, 28 of
the new subtests failed: 23 in verifier_pkt_loop.c, blocks_then_bytes and
test_another_pointer in verifier_pkt_args.c, and offset_limit,
offset_limit_swapped and far_end in verifier_pkt_len.c. walk, walk_step and
options passed. With v2 nothing fails on that kernel.
