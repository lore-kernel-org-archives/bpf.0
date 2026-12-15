Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355108;
	b=be1w6a3Bla2O+pCOYWkWfTfYDyEnkKP4KAfdVqGKRAWyhCCIx/N1UxOTZl4CpsxYJ0zF
	 tVsxH40Oylb4N5jFWqpEY3o6TDO3W6xnLqK5IxwEpp+EhNaHABeb++uPI7Ku5bVewJKD2
	 3Bt1FOVmpqC5bPAUaQSrAJrsnm6Sc4wpDAcpsdoeo0u/A470GecF+z2z9iqbo8d3zx1tc
	 vhv064SMQXNT+SvUXLl8A5MDZzkm+3f+f8gv/DjKX9z/W1QObj3H+vNZVJYlotUVlsD9s
	 USO4d2qc7a0iVE8+4cdiu3T3akA+wp3Vdsis2xYnAKVePlEY5SSLI0DxpVfb7PivgPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
	b=mCd1yDPPCdysM67/gRgv+H3xDEEr/s62dJKSCvIztyk4A3+QDTXtn45tsOg1n2dnNI6a
	 t48tnbZehX1VFbbTxiLlZcpsNnNt9u0ZKnEQZfCC6t6O4uTLPb0j/sldEaaAZWHab5rc2
	 Wqo+cFuxn6dq/MDVyWIdIsRFqfislrgCkcgwqFO8t+UJBmzlIEzhg13ZVV+3RGIh9B9da
	 TCmCcRDtUn2IXdyiBYfVcM+zzOolXEpyo+OgAb7b9tBQCZnRXaj4EZ0yP93OplY7qDP1J
	 zMiIOFaJi8IAgFdsQesnLowPZRDmzw+mGhEL48+P3wJGztxgVQhok4G7GROvv5ZG5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkVICOAG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59670606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkVICOAG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso764146f8f.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355107; x=1797959907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
        b=TkVICOAGTO+gmk8tkFRr7eDCUshtO909EdlY4bV+VcljdbfUjW8o+4n45noi5X9v1P
         XdEblTNa5gOpHF/WyvDZ7GACbHcC3sEBCm978UEvCbLPdUNWCbjiM/yMiGW13NDQhJEy
         zK7Q017TumwwwmeGAIeZoNT+NFnNt7O+d8l/OgCNTZ3aW4MhiM8Ev6tJ/6IT/CKx51xN
         T7hAlep9t6aEtGDBxot4p+zR+wv2Dn5Di4RWcksgEB0VWcZflO48aCJg+2J1PJIaVAqv
         JZpYHXhTfpFgBVYwg363Jm6nP+EU6p/1rWuBZuyI8XBhirvrRRdAy2eVUdU1kC2MfJ7Z
         UmSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355107; x=1797959907;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvoBDGrlKEammA12OnBbvv+ypcT4cdOA/LHqKOsXeJE=;
        b=Z44uU5zAVZ1gPSGl0a5I6PTnAmJZoHM7Pg11FIBepJ1/kvExbvSI4cV9t0wYK1RdPg
         9XZX0fvbJfmo8KAiKEI90NmQuy2KZIrOlkocSFfmvO7hi2moeM5wjTinkdRa8hkKFhLh
         7axt8KwqwTslDUBwFBI9o/uMITGdhe5wjU2ID27bt1aQTWqV2EdLK7WeOKgegxtKgopq
         a0Uo4Ka4+4MPZhgVwbmC54NXxorBfv05stw6XZ4wdONgoybBvapslyQtqiuU0y3vXVFI
         8nrBN0ji7ME2OEdhnqc2nVUKgGnr3dAQo6bwZmcdEYFCxxz6TeVSR1LHhcHutkBwvdLq
         F1yg==
X-Forwarded-Encrypted: i=1; AL+hErEbb6RlnjbpdirRmc6no7n2lZi6K4iXG8CIUkJiImkj9WImcf+Ll6WXzjRKLwjdaPwfukk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG3DVaflQtjBYHlTmswqTbnkdDjItWeQ3YDjlyWrQ0lY4SRJ9v
	jDHe6YBswhQpXgYQyTFoaECyvWXJgsR0LYYWzVsvfwLRjuWdzudv/4Inu4mHgxmw5u8=
X-Gm-Gg: AZFdTZdaqrtQsH7UhN8nxuJ4v8cQ2rA+RGI/NP49lG62ZmAmWhGcsS32dUcmRa2zBm/
	2WunFK8EK+sU9DaWCijuUYfCIPevO80Fd6ulE6fGxizoCgN+/2wdcTgQMzY2mktW6WMSBR2ErWk
	yXQZdYfLwDoQaIGmXioFwi5hvjpYeXAGW5hBUmMytqEN8XyrODnq1pHRBxz2OyKNhKM+tI1qyrh
	764LXeI6vm9MyIGBnOHgENdUX7Cf9zCIbmcFhgUsK1sk8QdN98yC0HbpRBre//zP3P7aUp1dsIE
	20ClXGD1ckfmtCDkMU7q0CSC8SetnLxFGmoyZSQlawMIC9ICBo8pX/DSIm5khER6eWD4xCNS+M5
	XdMQ0HpdLiC9wppj2BnUE4Tms/Q/ZnZig3BmNNQ8YowgZpWaPsv61TiQn17EVWi1Yr/rpBrE/wh
	K6wWuRmXqulGDpctf9eu+8aRWS9NIJ1Xa1ImJb5YSYh7tbvdIQWnM5qaoaTzOcDKWoNpVFhRplp
	X4eOb+pnfF8EhMhiVMT5ObnAsVL6f/DzeF8eaMIuDcpK880eulORz2GMR6VZ0Z7foapEHwlF6JA
	hdGtzEQ8Py3Nsj4gux6uzDY6ZArzTNmEberkxdgtP7fRnZmliTJEgy0c2v6IyZLf+EA=
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr190742275e9.18.1797355106583;
        Tue, 15 Dec 2026 09:18:26 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm127661105e9.15.2026.12.15.09.18.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:18:26 -0800 (PST)
Message-ID: <0342db30-e6a9-4012-ac97-8587a04bb768@gmail.com>
Date: Tue, 15 Dec 2026 17:18:21 +0000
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
Subject: Re: [PATCH bpf-next 1/4] bpf: Add per-CPU data, fd_array and arena
 features to enum bpf_features
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
 <20261215-token_narrow-v1-1-be792d64622b@meta.com>
 <sashiko-outbox-271112@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271112@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/26 4:50 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: BPF_FEAT_PERCPU_DATA unconditionally advertised in enum
>   bpf_features
> --
> 
> commit e99b95a94230c2dcf898f499c5d8b4ed2d27fc99
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: Add per-CPU data, fd_array and arena features to enum bpf_features
> 
> This commit adds four entries to enum bpf_features in kernel/bpf/verifier.c
> so that libbpf can detect per-CPU global data, fd_array_cnt, exclusive map
> checks in fd_array, and full-range arena offsets via kernel BTF instead of
> probing with a SOCKET_FILTER program.
> 
>> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
>> index 7ed3721194b23..8dad1c45e80ec 100644
>> --- a/kernel/bpf/verifier.c
>> +++ b/kernel/bpf/verifier.c
>> @@ -56,8 +56,12 @@ static const struct bpf_verifier_ops * const bpf_verifier_ops[] = {
>>  };
>>  
>>  enum bpf_features {
>> -	BPF_FEAT_RDONLY_CAST_TO_VOID = 0,
>> -	BPF_FEAT_STREAMS	     = 1,
>> +	BPF_FEAT_RDONLY_CAST_TO_VOID	= 0,
>> +	BPF_FEAT_STREAMS		= 1,
>> +	BPF_FEAT_PERCPU_DATA		= 2,
> 
> [Severity: Medium]
> Should BPF_FEAT_PERCPU_DATA be advertised unconditionally in
> enum bpf_features?
> 
> bpf_check() emits enum bpf_features into vmlinux BTF unconditionally, so
> BPF_FEAT_PERCPU_DATA is advertised even when per-CPU global data is not
> supported.  percpu_array_map_direct_value_addr() returns -EOPNOTSUPP on
> architectures without per-CPU JIT support or when CONFIG_BPF_JIT=n.
> 
> Even on supported architectures, bpf_do_misc_fixups() sets
> prog->jit_required = true, so bpf_fixup_call_args() rejects the program
> with -EINVAL when CONFIG_BPF_JIT_ALWAYS_ON=n and net.core.bpf_jit_enable=0
> at runtime, which a static BTF enum value cannot reflect.
> 
> As a result, libbpf (in bpf_object__create_maps()) and BPF CO-RE programs
> checking BPF_FEAT_PERCPU_DATA will falsely treat per-CPU global data as
> supported, autocreating .percpu maps and failing on load with -EOPNOTSUPP
> or -EINVAL instead of falling back cleanly.
> 

Good point, but I think it's fine to advertise unconditionally,
otherwise we are bringing to much complexity into libbpf to
probe this feature reliably.

