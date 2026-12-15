Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356639;
	b=DeDIww8P0UF37GPsVV1I9en+KgTDEC8IVPsAhLK2DDOTXP9LqD86RLZd2A8nM3YOXQHZ
	 9kJ8/S4lgwCoGA7JjJsdyEN90AkB8JzZBaZXp5ZH+NU8SUyh5zEKPIb6TZVz3dWLYroPM
	 q0nYEzAB3hwVLGVzRqnAXkXdbDPxV63rjT1/4RsizYtQ5Lhv1xael5tTR2iPdzhB9jiKZ
	 RaBHF7PGyJ4P3VkvM9XriyHgEiMK1Nj1wX3LkMqw7mzRbzl8ErIYynRElA3w8v9FgKTRS
	 D6awuoC12JiKZle1fHAlhRpbqvn60jw784jxj+qjepugKzkiGg0+E9icr7CW5S5tHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
	b=N5VjOiF+R7zgMuWJ2E+FXzCGVrETAdoKvJGnvuGffDwHl9hl09Q7Jha5k8axFITMNrPV
	 0SJVToqvZXrm8OBV5ReI9LUQtXxGv0hkPs0QwkM/caegPQaiQoUlo+kmk96hqcULg2AFG
	 6lmSnEKs0os0ye5P2NWMwr+tqc1y/ACS72dP3z+fdpAEzpKQUjh7HgVGnzu+4koA7ycol
	 z3xtIcVxVCrJAsPNsJoOepwMbm7f34/qArTNzEk0OK1goSwkNwWUpGXQ/i8JjuUT7Cc6N
	 fwd+9ZvZzH390hB92BbA3MJ6Yf7KfBR70Rx7tOqhlqVeCuRnxDWjrz93xYWfGHirQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGaIjTgH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6046A606A681
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6046A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGaIjTgH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10207765e9.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356638; x=1797961438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
        b=fGaIjTgHea5gZDZLqV7jL1yQyS0sbRJp5LrJzyiJrwzsqk7FHkxj3XchrIYh8Edw5Y
         sBqSI4WEDxiJn4bPf+yL+ss9VoVzM8yIncwP1H+qHJOHiTtpft4AGdB0/9RQ8d6hAqRf
         FRmLL5PLIAINmYPwgdhv2awepoB9yCvmKY04XzeQPxqiG7l5l5utS0L6ov0Iqnt0yETm
         kYsMq6SIX8EihM8V3kWx54+fttZsJiUVD3f/7NsrCNXiW5/5zztLWHh91U3tsWFCWb7O
         2ZH0lMd8OCjoJO88MUChgkfoc3sMBCtmHi3Z+vN9lD/yXYqlLlDe/nCt0JIJprthUuwZ
         Z+dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356638; x=1797961438;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYXiCRutA0+v27e2++8coK5TS1M561gT0bbJJ1ntQHE=;
        b=vDIkxusrVQ6LYC1CjPsiqLC9V/aK80f3Mozk0ZFL47oUnFeayyZWUGvtsXj8HOmTeO
         aIq0L9zolBfepvabndFY9aJKuA2H/3bfCvUSWlQhBUP2sDQPyt0mWrIQ6upOEsa3zTFM
         cekxpzE2JDOKSlgrecaMhYN9Ycmhdj9Ohkjbol09wfm283XC06GwaplaU8qFVPtbFjmn
         Vjbt/V3xp8Zr24LiYz3Vy1ApRsDu8qCv3NbxoITNIzgfYziJSpIMPD86B4roOGAfS5xG
         uOeQs1Au8hEzlzaB1DSeIUzFyxpF8TOTs+s1k9ekC+/sfW9vfwbhjARqQzucFQ4zu3A9
         SJ9g==
X-Forwarded-Encrypted: i=1; AL+hErFaThTxgLu4cejkJXc0TruwGL1ljTdkH+Vcozq6yti5KJru2GINX0yaWAaU1IbgpkEhO8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy1vwH2UHDkHFdyeLyRNRSwd5YAS8dW3hgTmRPiJyRV84kCl58
	B5TEhjmS0Ba9Noy9CBcqdJkHIDgCRqAUFWo3a+iErY13SKbfnAyWGTHD
X-Gm-Gg: AZFdTZdGESyIBjsamsPGIJX7yGkY6bA2gNNG7AnmONX5Wh3z9R1v4KC7Y3LE38ta2QS
	ntvU5nvN/+WUGQcoiS/4hfeCc9kKs619yDBgwUA0+LbPaTgRMRaAegZWwy7PPEeFS0Pe+/D85Hq
	eJx1p2U8oPCi892AQnnTI7RqC8vpqKtigsScACTycCFYKlNvJ83/pF2goFJJObtjzZi12JwWP39
	WQWDYSzm825NRCJHbhPXsAujsnOGX14xSmasar54P5S6xHqEmlIkX93jYeg3FACfRLMaUT0uTfh
	oyO+OtLLTYMzfX1cHD8qrl7fPiYI/xOkyy1Z13tWgfMF6VlTOsBhhDpKAKwhnDDkvhzjlFYUOVs
	+4PCqQv1D6j4zkk8yXso2M2BJAwt3leXcrZaNZow2tcsP8dIWLt7S2p1kDVBugTqlipPPpkQ0Pb
	AirzqDpsvlwzPp+/dkgy0BFnY/UQ95pPVxcXTAAVZWW35ungiehu2ekAOy40wI/lPkJ2vrUQrRo
	IXAks/K4GcNmhyKN6m7W5nPY6OoJQxUw/jamhQ1bUtuQrOwZ/SbNwsPbklLOivoqDIGBfXGYU11
	HIXS/DKeOiRbCAMtBIxLTYCpVhIknDAxhdZAFnvb1SX8MLFTmVsXXu4S+EG3E5ysyXSOc0COyz5
	nlWRjGlufoqJ9
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr211904275e9.1.1797356637567;
        Tue, 15 Dec 2026 09:43:57 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm2263295e9.1.2026.12.15.09.43.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:43:56 -0800 (PST)
Message-ID: <c7d021f7-e450-4fcf-b313-8c639cb17639@gmail.com>
Date: Tue, 15 Dec 2026 17:43:54 +0000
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
Subject: Re: [PATCH bpf-next 3/4] libbpf: Check enum bpf_features when a
 feature probe fails with -EPERM
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-3-be792d64622b@meta.com>
 <sashiko-outbox-271124@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271124@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:54 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] libbpf: probe_kern_percpu_data() warns on EPERM and re-probes
>   PERCPU_ARRAY
> - [Low] libbpf: concurrent feat_in_kern_enum() calls can clobber cached
>   features
> --
> 
> commit 9e61d6a92ba62afaf0d0a8df1c56c1a3a4e2c0d8
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Check enum bpf_features when a feature probe fails with -EPERM
> 
> This patch falls back to checking enum bpf_features in vmlinux BTF when
> post-token feature probes fail with -EPERM under a BPF token, caching the
> BTF lookup results in a process-wide array.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index 639c2c2ef79da..a0a36dd3847e1 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
> 
> [ ... ]
> 
>> @@ -829,15 +842,71 @@ static struct kern_feature_desc {
>>  	},
>>  	[FEAT_PERCPU_DATA] = {
>>  		"kernel supports percpu data", probe_kern_percpu_data,
>> +		.kern_enum = "BPF_FEAT_PERCPU_DATA", .map_type = BPF_MAP_TYPE_PERCPU_ARRAY,
>>  	},
> 
> [Severity: Low]
> Does probe_kern_percpu_data() still warn on -EPERM and cause
> feat_probe_token() to re-probe BPF_MAP_TYPE_PERCPU_ARRAY?
> 
> Unlike probe_kern_fd_array_cnt() and probe_ldimm64_full_range_off(),
> probe_kern_percpu_data() does not guard pr_warn() against -EPERM when map
> creation fails:
> 
> tools/lib/bpf/features.c:probe_kern_percpu_data() {
> 	...
> 	if (map < 0) {
> 		pr_warn("Error in %s(): %s. Couldn't create simple percpu_array map.\n",
> 			__func__, errstr(map));
> 		return map;
> 	}
> 	...
> }
> 
> Because it returns -EPERM for both map creation and bpf_prog_load(),
> feat_probe_token() cannot tell which one the token denied.  When
> PERCPU_ARRAY is denied, it still loads vmlinux BTF and calls
> probe_token_map(), repeating the syscall and causing extra warnings.
> 
> Conversely, when PERCPU_ARRAY is allowed and only SOCKET_FILTER is
> denied, probe_token_map() creates and closes a second PERCPU_ARRAY map
> even though probe_kern_percpu_data() already verified it.
> 
> [ ... ]
> 
>> +/* Check if the kernel lists a feature in enum bpf_features of its BTF */
>> +static bool feat_in_kern_enum(enum kern_feature_id feat_id)
>> +{
>> +	static enum kern_feature_result res[__FEAT_CNT];
>> +	const struct btf_type *t;
>> +	struct btf *btf;
>> +	bool found;
>> +	int i;
>> +
>> +	if (READ_ONCE(res[feat_id]) != FEAT_UNKNOWN)
>> +		return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
>> +
>> +	btf = btf__load_vmlinux_btf();
>> +	t = btf_find_feat_enum(btf);
>> +	for (i = 0; i < __FEAT_CNT; i++) {
>> +		found = btf_enum_has(btf, t, feature_probes[i].kern_enum);
>> +		WRITE_ONCE(res[i], found ? FEAT_SUPPORTED : FEAT_MISSING);
>> +	}
>> +	btf__free(btf);
>> +	return READ_ONCE(res[feat_id]) == FEAT_SUPPORTED;
>> +}
> 
> [Severity: Low]
> Can concurrent callers of feat_in_kern_enum() clobber the cached results
> in res[]?
> 
> Each bpf_object has its own obj->feat_cache without a global lock, so two
> threads loading separate objects with BPF tokens can enter
> feat_in_kern_enum() together before res[] is populated:
> 
> Thread 1                            Thread 2
> feat_in_kern_enum()                 feat_in_kern_enum()
>   READ_ONCE(res[id]) == FEAT_UNKNOWN
>                                       READ_ONCE(res[id]) == FEAT_UNKNOWN
>   btf = btf__load_vmlinux_btf()
>   WRITE_ONCE(res[i], FEAT_SUPPORTED)
>                                       btf = btf__load_vmlinux_btf() -> NULL
>                                       WRITE_ONCE(res[i], FEAT_MISSING)
>                                         <-- clobbers cached results
>   READ_ONCE(res[id]) -> FEAT_MISSING
> 
> Because feat_in_kern_enum() does not bail out when btf__load_vmlinux_btf()
> fails (for example on transient ENOMEM or EMFILE), Thread 2 unconditionally
> overwrites every entry with FEAT_MISSING, permanently breaking later
> feature checks in the process.
> 
> Concurrent first-time callers can also load vmlinux BTF more than once and
> create a data race on res[] with non-atomic READ_ONCE()/WRITE_ONCE()
> accesses.  Serializing the one-time initialization and avoiding caching on
> a NULL BTF load would prevent both issues.

Going to fix these in v2 as well.

> 

