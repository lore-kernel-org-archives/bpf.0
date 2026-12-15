Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355412;
	b=BLdRkvT5zs0t8bg8mNwx8t8FFo6sSPj+eZLzh72kkrWob2OZVAgFUZCIrKin/Iwj65d2
	 rqeyQawQx+lrsjueMtlVekwyfTMrylf3k4Azh4ZJCsAVrtJJrgpZAdVvw6Q2V6XUR6LtM
	 hnDHakkzGK6/We7x/VK6aJ+nAk3RpHtQtUqH//WKMUeGqadoQPaHsE4E4h7h/zBYTogsm
	 3pOWbqxJBL4Oa5p8LRhQ5AKNVTucddEnt08zs0XaW7L/660APbQ6LaRJshhWflLS9LIW5
	 NjEoGlCzKFuAoQPNkEhQTQVlRULa55VCKRcYv1YKxns15jRdYz3B1HoMEKBSW3M2/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
	b=IcVKRKH53zwBIHJWT8ksOZawDK6nUVdWRa3HwQY+ORCv7jTWvjRt0Nel9NOxSMlBCF3X
	 EFTTVv87WN8CK2WMOEy3coEofP+KpkDDqgKvIs0rT4QtupihnzvpwW4kjeZKyJZi/Z72a
	 aJzK6JV+xHYoQeTxEdvlMD5tzJo4K+moU2Y6+o2UgYOq7CFKeW74ciuQxNT6P4vdHRFR0
	 4E0QTlOWNdh8+pznD4W0R8fUTHzzlSQjBBIVZ+GVsWRz8VtkbEUfvYky/8QnCt0stc2Ck
	 3bkuO56a8fUYajoRlgFotfHNU7woyE7lByLZ9SA8cGh0dDc3kcgkTfuSt5oZmqzxkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj2cjvvz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DE5606A32E
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DE5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj2cjvvz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so663313f8f.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355410; x=1797960210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
        b=Aj2cjvvzEZ+Lh2RwRDragNU/dQx4LypuiYjNyVDaAxb7UyxpG+F+IrU9D/WNZDoY8M
         KQ/ZIbwETzE1r9tu1ABKS5/BERMjr1n08ZMZnhM8LXwmGmmiU6f32j5NK+a3n+mAWX2Z
         TdbpMSJcTJp0h/amBY1MSzICL2SNLyBNpd95sh9gi5jw3qWCnVhSlRVc/i/MazTucPVL
         tZcDrIbpbnIAM6TZP/KGEv7DBBF45vKxeLHLp+6bAIvwItz/nzxR2ONW6vFm6lvuGTkR
         m5I0yRZpRbdtf59yLMdVoU+dBAzIP44kIoPVMNUOYCE4DI9utguMZY3VHs3GsRuhnda5
         7+9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355410; x=1797960210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsGpXHE5F4jhEC6w3hbA56XCR2y6e7YHfuuJAJmhAAQ=;
        b=hUcSB6Aw+tnwFBkqrmav6ccu+VElgkhG9lecbCMAMVjkQ6bjZVM3pmTAtwPmkwTYqv
         0I0EE0kRV/QPnyBY+1TQM63iVcAmQFiSY8bmQDAhqBEnSPgg6TRsMw6LZ4EwJqYRApCY
         a56K+tTIoN2nlGw2dspxZXXz7+OooXp5ayjXTu6pAmxFywJ61M0SMuQ+GNkjlyNhBY0A
         CJHfkT0NwBljX6Iw5HQwzFIprBOQhnhzTj2QtSfKJgFBUc9Qkley7EpcFUuIgXDApBIp
         6ngEc/kXX6XJu0UgyeYtuqxjmLkDlebivDB4ADDDX6WESYFY48H6GYOdPSOi8nhJBfAh
         mR4A==
X-Forwarded-Encrypted: i=1; AL+hErEsr2AWhGbFI/56UKXHXvJsauhFgxcYuu5jDE7M5I0WeyZ0VVGVd6Q++rIchCErux5NCuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaqI6R/wpjY6HPpCo6xyLbT02R3xgjtVYsihpzoDaChb9eXHuP
	ZwKWC7tZZ2yWC2cmyFJ/oWqYTSMbcu1zyGx2J5b89ITzBZNzLuiu3i/x
X-Gm-Gg: AZFdTZf1er0qXVe8bXC1/cLelzI2IDc/ttLPXiAGfW/nFM9gDBRfD5NLcpndzkrl9qy
	NaVYH9SajxXAVyuksRwRM80jvXVK0CO4PB1fp4AwqSnSDL87iru7qwMyH0Ok0bDNMBNiKk8jbBk
	J1uaWag05UPTARvGra0/Zh8ZbE5AKkiIFVHdQ/n0VwPG+OZPeiBSVagFEXl0+lmIpwSGVORowBE
	LkNzhi8kFBHNGfpTPxHjpkgOjRRykbiEtq6JIPjenoo6wmnyG27shNMuoP9HOyg4eIxINsH3lDV
	c/MiggwVN2eykwk6Ho25K+2p8N58t8Gc+bibhv6UUZJgxoBZeiqAeV7NmBVCsCWcle3/oUIn5n1
	f0jPBGFv1LZavJEUvXZag1G3iraHO8WBqjwF23pvODuEb8rDPeSFyXOC8fyAdOl3FJLZVdwtl6L
	pfbCMgQlIMFNPA0QThkmxOL+NFXDqT4IrnQsHF60Y64C6RKF4SJQkYevr4MnUOdHDSE0VCWM0Ie
	aiKwp/fqwG2kGvwCSKcYH+bWRzyzEFpy+NSTfEH3uRqiQuZIahwVhbfSQJYT8yEBCHU4v1hMQ2I
	FNp61isRvaqSOxdq7UrIYEoEMBkHk+D7/Ne+HSCto90feACwtxH/7IkwF67QBrds9p8=
X-Received: by 2002:a05:6000:4914:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4e923bf86bamr5676609f8f.23.1797355410343;
        Tue, 15 Dec 2026 09:23:30 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm4524350f8f.46.2026.12.15.09.23.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:23:29 -0800 (PST)
Message-ID: <a03636a2-ee3e-45dd-8542-6dfb14c84cc5@gmail.com>
Date: Tue, 15 Dec 2026 17:23:29 +0000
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
Subject: Re: [PATCH bpf-next 2/4] libbpf: Do not probe features that are older
 than BPF tokens
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-2-be792d64622b@meta.com>
 <sashiko-outbox-271125@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271125@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 4:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] libbpf: FEAT_PROG_BIND_MAP skips ARRAY map check and binds
>   placeholder fd
> - [Low] libbpf: bpf_map_create() and bpf_prog_load() check token_fd
>   instead of flag
> --
> 
> commit fd41b8c50f1fc21663f40963984ffaac0f9d55ea
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Do not probe features that are older than BPF tokens
> 
> This commit skips probing kernel features older than BPF tokens when a
> token is present, checking map type support when needed, and allows
> bpf_map_create() and bpf_prog_load() to pass names when using a token.
> 
>> diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
>> index 363e997b327a5..0091514e608ae 100644
>> --- a/tools/lib/bpf/bpf.c
>> +++ b/tools/lib/bpf/bpf.c
>> @@ -277,7 +277,7 @@ int bpf_map_create(enum bpf_map_type map_type,
>>  		return libbpf_err(-EINVAL);
>>  
>>  	attr.map_type = map_type;
>> -	if (map_name && feat_supported(NULL, FEAT_PROG_NAME))
>> +	if (map_name && (OPTS_GET(opts, token_fd, 0) || feat_supported(NULL, FEAT_PROG_NAME)))
>>  		libbpf_strlcpy(attr.map_name, map_name, sizeof(attr.map_name));
>>  	attr.key_size = key_size;
>>  	attr.value_size = value_size;
>> @@ -365,7 +365,7 @@ int bpf_prog_load(enum bpf_prog_type prog_type,
>>  	attr.kern_version = OPTS_GET(opts, kern_version, 0);
>>  	attr.prog_token_fd = OPTS_GET(opts, token_fd, 0);
>>  
>> -	if (prog_name && feat_supported(NULL, FEAT_PROG_NAME))
>> +	if (prog_name && (attr.prog_token_fd || feat_supported(NULL, FEAT_PROG_NAME)))
>>  		libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
>>  	attr.license = ptr_to_u64(license);
> 
> [Severity: Low]
> Should these checks test BPF_F_TOKEN_FD in map_flags and prog_flags instead
> of a non-zero token_fd?
> 
> The kernel checks BPF_F_TOKEN_FD in map_create() and bpf_prog_alloc_attr()
> so that fd 0 is a valid token descriptor.  If an unprivileged caller passes
> a token on fd 0, this falls back to the tokenless global FEAT_PROG_NAME
> probe, caches FEAT_PROG_NAME as missing, and silently drops the name.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index adb5d2e7fdfa2..639c2c2ef79da 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
> 
> [ ... ]
> 
>> @@ -760,12 +766,15 @@ static struct kern_feature_desc {
>>  	[FEAT_EXP_ATTACH_TYPE] = {
>>  		"BPF_PROG_LOAD expected_attach_type attribute",
>>  		probe_kern_exp_attach_type,
>> +		.pre_token = true,
>>  	},
>>  	[FEAT_PROBE_READ_KERN] = {
>>  		"bpf_probe_read_kernel() helper", probe_kern_probe_read_kernel,
>> +		.pre_token = true,
>>  	},
>>  	[FEAT_PROG_BIND_MAP] = {
>>  		"BPF_PROG_BIND_MAP support", probe_prog_bind_map,
>> +		.pre_token = true,
>>  	},
> 
> [Severity: Low]
> Does FEAT_PROG_BIND_MAP also need .map_type = BPF_MAP_TYPE_ARRAY?
> 
> When loading an object with a .rodata section under a token that denies
> BPF_MAP_TYPE_ARRAY, bpf_object__create_maps() skips creating the .rodata
> map because FEAT_GLOBAL_DATA fails, leaving map->fd as a placeholder memfd
> while obj->has_rodata stays true.
> 
> Previously, probe_prog_bind_map() also failed under that token.  Now
> kernel_supports(obj, FEAT_PROG_BIND_MAP) returns true, so
> bpf_object__bind_rodata() calls bpf_prog_bind_map() on the placeholder
> memfd for every loaded program, failing with -EINVAL and logging warnings.
> 
> Setting .map_type = BPF_MAP_TYPE_ARRAY here (and skipping !map->autocreate
> maps in bpf_object__bind_rodata()) would avoid binding uncreated maps.
> 

Sounds good, I'll address in the next version.
