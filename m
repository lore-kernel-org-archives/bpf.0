Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520515;
	b=IK0WX9Fim52AfWuYU8UGGHyTUal16c1f6Bs1wFdoaO0gXMucNGK1lglF0BiineL/7FT5
	 XX2OgLgbLO75HVVP1RYC6tUG4QfGCv6xiiSymkbFUKupA8PUJax9+LTXS6lS+WqZgdQcZ
	 Z3UvpplDuoLvquRNUamMaYFFjuY6V/tc8eeCuaV3HL6Zd8accoAIrs3OG5nk5N8WhKBqR
	 lr5NwSj2f8ZoZbeI6wYXnTRE8mnveLIFOyTj0FU2YKGHdcI9MGbY+hgnZ5SEXEcqI8g/b
	 sOpsbHra1COWYg4DZliVloeWIIvowxQ2HTwA1Z+LxNTJPR/DcPU+RZk/oduE71Ch1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
	b=2hLV7PuQYT5F1Fer5lD0CtivPeZn4u5fqRLBTA3fq2xVn3Rsvz7xIXv4riLkFHXbkySr
	 VSDcnabBzO2Amz9Li682H0hRVqKqbFU8il95Wm/Qe6RFCUmEDk8MNQH0kp7NNfHhkseyU
	 rxIp3Xme1tYRq9c4nuRP7z39gbZjQSp01kEbn/DtWPL+YW2WiOtd8HF+GwVQUYOFf1uHE
	 nDl/hLnQ8Ya/fxQf+Un/EnJcpfqjz7yn4Rd6zavV1oB9aDKzfOpoQdtNFY5zsqMAtouD4
	 VDwINwZbM8Hm4ADMLUsDrvIJnS2HvXVzmGHQmPw2+4kk+ZG38RqYe4DK8MZjTukawXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyOabHeG;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81F5606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyOabHeG
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2117505a12.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520513; x=1798125313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
        b=zyOabHeGWeERybgcDO7xSeq4VA0kQ4KABSpqVPgZHv/sSYJhkWpB+Lcl6zYXDk1LMF
         EmDQkgRDH5rara9rp6FwH9p75CnnmwHC72U0Dh/amjKcvEHypuqQLHt6tDbWKYkS80dx
         KXau78ZUq9xUqqNQcXuAFG6pI+jqdPiGeh3C5UfuU+/n5pCKo37obap/WyaQsRndEwk6
         /P1kj4wvW/nTXHzOmyIwERpRmZY39zRQPmw78zOro6vBLYf79oOQiF9vXDaQDWIKGDy+
         u5dYa/erqUGsVj8MzsqP0/SqT2U1z0XU4AViDWJW1DEe9xrgLui0WvJ2otoIlZTwhWiP
         Umaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520513; x=1798125313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0puQzez49Zl5Nc5fKEHgGIbCnqbA2z0k4YxmfW228H8=;
        b=vj+Ht4h9oSjAyh0sO+x5yagUarIXLqKemDPAZqD0FH6wpne8LE709l5xmd4+vcne5x
         kc/sqvUSQm1vujL5MOk2iZVdeICh60uXRDG7RWYsMvyYDR9S1EcE1WoyXSrd6VyK1OUy
         SREOI1vvwM0Kr/9GW+UTRP+Bt8yE3xE1mKbef0kbvgvhRTzmk98H89Goi8KTS0E8le2v
         7GwlcxwomUZ4Uz2KSIIAguZjJ2YtD5X8+0bOaN7qb6q+U3J/FBG5Nnq5Mgi+64Xlq1F6
         0A8hdZZSQKKb1WgGdq6w6V6PspAcI9wb6rvXf2AIeOAYcKWFS7v8pmgWryR18kXT74eh
         HEzg==
X-Forwarded-Encrypted: i=1; AL+hErH6miQiAoCsVNeSGwEOIY6XB4+HrcdEhN0IaJ7bFPpS0OdadbRbasxsjFuN1zIJ0K9HYHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBvswUlVnTgeERhuSvQkHgYxks8QhJSw+7vISJQa4L2WPXJXe8
	IrvZVl7I6nTXn6SYlHpAXoZyovwSpUxBIpe5n+gPY9fY/pPBIIty5NZ1
X-Gm-Gg: AZFdTZdfdW1R2i85nWucvLpxhnw7lMaT/F7p/bhPGrw25s84E0XDIzPbP4qNZijXOF5
	TTNiNIS+3mQcfpLGAVXXAQQlbryc9suD+hOEZleYNupd2clblP2Klbd+cte91C68NRH811/Hp+K
	2Xy5iyC09xFJf1jt2sU2wA34Jb7tO50NXWljBn77/3uE3sqkoRWRah+idyZCIRDYuuyzlkt9t7q
	KiiyVjW7L99+IIxkluhKvTr5wuo7o528cvPl7qMEsjhKG1c8f2yWNlc1ioQ+WeY4RLmvTt6i2Ve
	8RANXtWk11cM/PRLs+dzIWbR8MhpgR08fk7+k4yiiuwTZfDx2dC1W9FGiBIa6ZXCH74VCKfA7U3
	ZeTphoCDuO77S0fcuGbfNU9VBQlFt/U89WDIM/AfjN+HMt3JLp3D4C6Q7KIHoTVDg4SdKivzwWA
	HeB8VFCbF/DzqrqOOeZRVFoyV3/QuuutMtrzyoOsqwUbMWMx+7K9AuxHf74oF7+ViTZ856g6cNJ
	xzwc1PZJ423SousXagIJ+MSMZhbhsAxuxj4ArVlphHR71opYeS34v/kNXh9rvMlesIklnsUbNYT
	55LBLTDliNN7lnolTKmzLkJKwyuOEYxfbVSSzCx4XRmvQavbPrOYd0PLi+Se3KlOWdOxloIDJNk
	NBWHllbcWBKme9a4SD5TjHmAmAZ6wVgrXOvsXvgh9HkmNvrs3j2ldKAM=
X-Received: by 2002:a17:907:3cd2:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c5690fbff8fmr272250666b.3.1797520512684;
        Thu, 17 Dec 2026 07:15:12 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm186746966b.14.2026.12.17.07.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:15:12 -0800 (PST)
Message-ID: <47494ee8-e5b7-45d6-b2d5-2226e9477843@gmail.com>
Date: Thu, 17 Dec 2026 15:15:11 +0000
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
Subject: Re: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU
 data with a narrow BPF token
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
 <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
 <sashiko-outbox-275101@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275101@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 11:08 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] libbpf: false positive FEAT_FD_ARRAY_CNT on security_bpf()
>   -EPERM
> - [Low] libbpf: probe_percpu_datasec() fails on narrow token without
>   BTF_LOAD
> --
> 
> commit 3765bcffcdfc61c50e54479e43edf01cbcad1265
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Find fd_array_cnt and per-CPU data with a narrow BPF token
> 
> This commit updates the fd_array_cnt and per-CPU data feature probes in
> libbpf to handle -EPERM from bpf_prog_load() when using a BPF token that
> does not allow BPF_PROG_TYPE_SOCKET_FILTER.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index 0367fe520a74a..f94a493c01c76 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
>> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>>  	prog_opts.fd_array = &map;
>>  	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
>>  	close(map);
>> +	/* the kernel rejects an unknown attribute before it checks the token */
>> +	if (token_fd && ret == -EPERM)
>> +		return 1;
>>  	return probe_fd(ret);
>>  }
> 
> [Severity: Medium]
> Can security_bpf() return -EPERM here before CHECK_ATTR(BPF_PROG_LOAD)
> runs?

This requires a custom LSM BPF program that chooses to returns -EPERM.
I suggest to keep as is for simplicity.

> 
> On kernels before commit 4d3ae294f900 ("bpf: Add fd_array_cnt attribute
> for prog_load"), fd_array_cnt sits in union bpf_attr's tail padding, so
> bpf_check_uarg_tail_zero() passes.  __sys_bpf() then calls security_bpf()
> before bpf_prog_load() runs CHECK_ATTR(BPF_PROG_LOAD).
> 
> If an LSM hook denies BPF_PROG_TYPE_SOCKET_FILTER with -EPERM while
> allowing the object's actual program type, FEAT_FD_ARRAY_CNT is falsely
> cached as supported.  bpf_object__bind_arena() then sets a non-zero
> fd_array_cnt on allowed program loads, causing them to fail with -EINVAL.
> 
> [ ... ]
> 
>> @@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
>>  	return probe_sys_bpf_ext();
>>  }
>>  
>> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU data */
>> +static int probe_percpu_datasec(int token_fd)
>> +{
>> +	static const char strs[] = "\0.percpu";
>> +	__u32 types[] = {
>> +		/* .percpu DATASEC with no variables */
>> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
>> +	};
>> +	LIBBPF_OPTS(bpf_map_create_opts, opts,
>> +		.token_fd = token_fd,
>> +		.map_flags = token_fd ? BPF_F_TOKEN_FD : 0,
>> +		.btf_value_type_id = 1,
>> +	);
>> +	int btf_fd, map;
>> +
>> +	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
>> +				      strs, sizeof(strs), token_fd);
>> +	if (btf_fd < 0)
>> +		return 0;
> 
> [Severity: Low]
> What happens if the narrow BPF token does not delegate BPF_BTF_LOAD?
> 

BTF is hard dependency here, for the sake of simplicity, let's
keep this.

> libbpf__load_raw_btf() fails with -EPERM in bpf_btf_load(), causing
> probe_percpu_datasec() to return 0 and cache FEAT_PERCPU_DATA as missing.
> bpf_object__create_maps() then disables autocreate on .percpu maps, even
> though neither libbpf nor the kernel requires BTF for them.
> 

