Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501065;
	b=YL6wsdXLnMD5tG0HIY8OzO4zpkbzUdvUP1stKOkpef7ZDL0UaTkO+4m0YWs1JytlR2z4
	 tuIBlrOg+mUPx2lN/bZ7/SlGsrnulvqCeVJFNeiCYDZ5SklBxs40BquVPIAjbj8wtWJmL
	 hmWuVmEF71Ctr2+xOlE1roTfTAu/NaAl9vKDx8aFsgoz6XZcdWsssPvQr54YUnFax2RqY
	 KPPW39kp6kC60h7wFUXNm8BKq8Fke0VVDw/cuvD+39NKXJA/jQUJHo6uesXGYnejcYtwz
	 emC8YBnadkE6howxwBqlrZA3rLDVCU8mMRVJZ5fv8epXg5cAVVTQ2EFxsY2c+wQV3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
	b=fijDcXV8DqBLoLiPQRouXCBaUtFcl7NFZz2Naub7bYsj/sgya5+DCKeIxtIdpGw+LQOa
	 zmq3wYbvnexycA9oQTBmzsDLGVA/gaRi3VX+v4oIREnrw5GmTLO1rHmBb+nNqiKlO5nV1
	 1I/gpBAX1syFbxNrgh6rqYcw/TSgwfIRwmGg3vN8ukNkXeeNqn88jvFWUOPPJ1BfEgipH
	 AkeFF7n+s059mxgkEutm8P6pfVLfv3aXuSOp1A2IJMWYrhSPS/cBsRkP4PNbJJBe4VdFY
	 baTYkuRYwkS0v+ON9wgSatoSS4vx9/z5myoiF3tuwOnpCituYz94IQ/r/fob8HI4v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8wOuEso;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3B0606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8wOuEso
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so4026695e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501063; x=1798105863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
        b=d8wOuEsoAcTiW8Q0sg8bB2UPE2bYJjRhxLHFdYhPxnCp7NmO5y+9fFtChBErXu5+pV
         Z8IQuZZwe0ZmTtyHJSbL4gpWH3pQPrxUrskmbz/yGQFPNOGQidnRejcTLvnZG66H67SD
         hB2tcKW/JSSbPQtvJ/yJYmqAdC10Gov85AAUzAFChaYiGZKvHNSolo+O6mgSbQT65e8j
         qfn1zFmCcAiMyB1MQnQOST0LzIYCiS/zl2EjXejOfHk+xoiTxXH2/dV4oodtYCLlSDdS
         BW2NZiXYDcq2BgnDW2uDTvCxiE6aNyTEmxb8qi53KlD8iAmOwEBn4sarBCH+FVu9grHH
         iObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501063; x=1798105863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
        b=IwZLZDeiyiVa1GyYN5/L7INSXIP2yASQL7O0Q8LlbpJXtA3zRYsQBbj/NTXAggJ+v6
         E0PEeZQ2qI3Q4BidDXoVJnjd7PyogiJb1Iizgp08W+D3sUUA4UsAM198gaQCIadK49X6
         b4ivWVMLkc2Iu/9UCAavYDpoJbX9rx2/m9MjmFx3YRQtiTdXEXKfyrWop1qB3XNOq3dv
         nM0vuJvimaTl6Ygrn3drHVdzjpX7j2abhFnWqjG3GVaOkyKtAQ88oIwgmwPHhydBghJn
         lOBa4ZzNTIkTDfsMd6HYNDYLjfkf7smvSEkPiGKxGs1kCFcqX98nSVw/OV0zc0b2lgQo
         6m1A==
X-Forwarded-Encrypted: i=1; AL+hErEAA6nlytVV8LPk8vUsW9Zmao4ngy0W6JvHfC9W9Rp3oCHDMt5kpbT1YN78TQC+UcWbZSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/81prHLTxhxfXMQd1B2Erd+NfKsTiicFJX0xs2NYSgCr9qtyO
	K9CYRsHb2Rhbtq6h35m7yPW8BxllJ085Mb+aqdY1ZlooSSYW12rE0Qtb
X-Gm-Gg: AZFdTZdHTc9x1bsUxy30U3JDwZ6OB7f9R+HD/rqk0Xxc1pQA9kP3CGWNT9JY3+YBvFl
	K1EGRkyc1cdXPnlZBx/+DGjY1YZvc3JKwSRoLO8CDL/1z6itTm6lkXRL+3JDaz4IUj3GGxF01y5
	0kqloYSiqfFFUVzlf52v9ZIbTqfUy9PhohAyG5R0uPBQEInsosalOItb87F5H0lns9XRJULER5R
	jr0QyxyNVa6BBtnCn//+WhW07mqyYqS6WS/VVXTqPS0BEGo0NUfkx3ktnXwE4PrvRvypFkV+7JS
	enT2nz5QJFjYgkIJ8GRM8F7RpY0MULfRI7dahPr4IdOMBnpB9hWwppE2A2ECxAWdbG9CK/6EHqR
	l82QvkXRLFikB6HPGj005RrknNJ9F8grjHt5bK0Iz6oq+BUZ3GVI2ORXZvzp/YKAxFY6WqQ9qm/
	GFoPnJzYyhMbDxxTloo1/WIwQ3+vAYwjvQnkr6tMDdZ+1ivgV99DwCG9JiO/G0Qoj09bz3+Nwoa
	zem2IcGQr/YWMeNfPNOTz1Dp0WKUOU0Gi4bwOJoy316HqDahQJ0QbkHYRC1j5G5HyGnCqCGsVNy
	HjB88dFVfdI5auz4zMx6wNBtAJ1sZZpBCYrVHPX0WVX8UKOMPaBbf7QsQxHN0l3bagVghNZC0TK
	75aJ0A2jOuopg4m51zaVN1DvsVNE3P4xljx9cDNQDWn8eBOK9aIEZK2o=
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd9e0be438mr21499565e9.14.1797501063363;
        Thu, 17 Dec 2026 01:51:03 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm236912585e9.15.2026.12.17.01.51.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:51:02 -0800 (PST)
Message-ID: <febfdfb0-f2be-4eb7-986c-a2d2ca448a4e@gmail.com>
Date: Thu, 17 Dec 2026 09:51:01 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 2/4] libbpf: Do not probe features that are
 older than BPF tokens
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-2-fdee7a31c2ae@meta.com>
 <sashiko-outbox-273019@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-273019@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] libbpf: FEAT_MEMCG_ACCOUNT omitted from pre_token and token
>   rlimit bypass
> --
> 
> commit 8abeda2e283c17e9a3d693fedc1efac408a07a7e
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Do not probe features that are older than BPF tokens
> 
> This commit marks pre-v6.9 program-loading feature probes with a new
> pre_token flag so libbpf skips probing them when a BPF token is used,
> and bypasses the global FEAT_PROG_NAME probe in bpf_map_create() and
> bpf_prog_load() when BPF_F_TOKEN_FD is set.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index adb5d2e7fdfa2..658676dd75b0f 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
>> @@ -735,12 +735,18 @@ static struct kern_feature_cache feature_cache;
>>  static struct kern_feature_desc {
>>  	const char *desc;
>>  	feature_probe_fn probe;
>> +	/* Older than BPF tokens (v6.9): a kernel with a token has the feature */
>> +	bool pre_token;
>> +	/* With a token, a pre_token feature also needs a map of this type */
>> +	enum bpf_map_type map_type;
>>  } feature_probes[__FEAT_CNT] = {
> 
> [Severity: Low]
> Should FEAT_MEMCG_ACCOUNT also set .pre_token = true, and should
> bump_rlimit_memlock() be skipped when BPF_F_TOKEN_FD is set?

yes

> 
> probe_memcg_account() probes v5.11 memcg-based accounting by loading a
> BPF_PROG_TYPE_SOCKET_FILTER program, making FEAT_MEMCG_ACCOUNT the only
> pre-v6.9 program-loading probe omitted from .pre_token.
> 
> In addition, bpf_map_create(), bpf_prog_load(), and bpf_btf_load() still
> call bump_rlimit_memlock() unconditionally before checking BPF_F_TOKEN_FD,
> which queries feat_supported(NULL, FEAT_MEMCG_ACCOUNT) against the global
> tokenless cache.
> 
> In an unprivileged process with unprivileged_bpf_disabled set, the first
> token-based call fails that probe with -EPERM, caches FEAT_MISSING, sets
> memlock_bumped so later libbpf_set_memlock_rlim() calls return -EBUSY,
> and issues a spurious setrlimit(RLIMIT_MEMLOCK, RLIM_INFINITY) syscall.
> 

