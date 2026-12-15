Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365180;
	b=br+S0ahHVdV/S0sm1xpC0bVWYt3ngWibfsEyVrChHKEEs51HxRsswPuQAO6ff4IEbPVc
	 fT/+3rP07YmjAMwNSQ6uep4oGXGSm5gfeJeuGeyxctVDfQgzoU17jA+5MnIT8Dim70Iog
	 1thAU0+LvTfMIDUwzIPCa3NQidUA2t2B6cNbukykP/M2ARveSXFn9BXf4hJKdfNS967iy
	 9H149sC3MC5BZuucqn7G+8DmcrgY6tClXEl18CW4XhKXSsk+pSwTaAeUb9Au91tbfpP35
	 jm6j9WwGKJW/b+JGm3TtuoPrlh856RUpGVgr/n1nsOGVv8EVe6EB71Hz32xTZluaLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
	b=S4DN/oUTjpHVhBz+D3v2TitoxvZHUFIgQ4H6PQET2FbH/46saBllEwLEEgqqoKqZvqEQ
	 O9LtJGZynKJEgxiSY5iXMd3Owma8zguQc1ttOBC3giqN4Iilp9vPg3wFCgD4e5O2LNUJo
	 p/Njm8bM3WLiX9Ea3Dpx3AeMaVaGDBsYfbQGIX/wxUr6Q3Q4ncymGCkor++WhiGbtB5XZ
	 KN3EGNolG1Qt0o6QPWTDVENrHi1pyRLD6XdY78JHS+HoiVzkMCkxAInkOqDiRiDqWoh7n
	 V0PjjtWudgtU7uk8ECMQ1ddnIZr6RCAPdBWcEoaU1sLaOS857r/6GwGU/nHzIzOAofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReXKEKZC;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66870606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 20:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReXKEKZC
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so783944f8f.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 12:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365179; x=1797969979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
        b=ReXKEKZC5KBDPtutzCGc94cmsPhhwxbxXgpAzy7xxFSB1Z5lYlE27AZLf1SGAOVmBP
         GpRG2GuGfcbSPzr6t/pc7jr5r0ioMOLZKSV1C5fc2bto5CuQV8W1vrRcGD8wNtbIJX6Z
         s7f0fP+iN705+n05AfJy3ZXw5Zgsl42VJ+cHpDwN0D1PSza/JJE2rJXVpi+XN/FBk++d
         GvvYs9/xxDMS4ShrheRXJOe/HkEgB4AIsiA+o7cppbHn4KzokSMS1kIW2RKCDuQPfGX5
         uY7onZmPC0KGnUegPYjGFgqnONHshNqSVFdtV49Gi5jL+hKUkFSOQAcL//z7nJLMn3GX
         Akvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365179; x=1797969979;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
        b=PTNzxhm/lzl58B3HpoyXb63nBrnmiJQaJPJPRsEUuTgLC1R9MjIBa9qhVF3eUSOIs5
         0DBVI4CdqbpoMBToXnNBcI24MXNM92/cVMPRDCGyEgrC0TOufuY0lD6beb3CipyqSvYy
         6kfHGrhKlorvybLkdpSgB0Bta+5FQbU+HkBC2O9v7cTR921vkrPoujmex2j5ejfxtoKz
         SdkKTWtrFV4DGYss//mZeaKyQ/BvRoO0xjc3QNz6sl2+6IkXjUYYSyWOujlaYo17RBSw
         ca4nEpqB/0rIlVd12uZqXH/tvPVi2WzWXJks3zr/4iPNu0T3i1UHFa7hYoqBSKQ2TeXq
         wFAg==
X-Forwarded-Encrypted: i=1; AL+hErHJq5MZqI57L2U8QHDctlL5dTMmpRXfXU1QfI9jtoLnwIqtpDcoGzXHRWZycuJT4x/p3kQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS2vKyvhXByKq+gkHVY5OoN3RcKvz289GzWqy4xyP8b6pxcUtQ
	LwHYhmRzNarARoc8kY5Eew6z8R6zY6OiDT4BB8tiH2LqqJPjf0fA1jUa
X-Gm-Gg: AZFdTZdfsv27vH6GgGB7CmokJ2p04TCJMRTohTh3BCVusHo3kerK+PB/D4im0Oh4Xts
	QSS7lh99L/ypZpw/mVzVZDru6ZlC2Q9sLKlln8wZBv/POTmrUu3aBpVWXz3A3z8+QZ8OWoofnOw
	0OxjUEG+46D/ABP6GZA7Hd0AXZs7RT3DxD4YRRVKysdLIPeVEizis3MGAXXdgZy7vp5aXpj5Ryk
	KtB7lRPIQS13BqYBPo/JyISqzNTOEintkBn1E1pLa3Su/gs+WMupDj/mZvzGp7E50MbAS1rlehr
	3USYiGxmurgraBFsXi4j81H1Xgcez+yXcA+dKzUWiZoVEQDOzQMzmhFKQjaAz4a02SSn+JHP3gV
	BtVDr3QlLizC5WdoEtq8e0c+9/DWcU2t0jDiSWPPdYcMMYC/+Wdq7GF7TCeBHEK5bJILeqG8x/h
	JxMpT1vvrLObX4qUv03G7AzbWpPtxl2zxZS+NvFJYFS+vy+mi4t5RCViL1cju+5QoWZxwNkWXIZ
	AhuMH3agsno9Bug9IrIkiNsq6C4Ir0JbRthCTdo8R0Axrf43QB9s1ByYg8RNDhV+7eudLi4S2A3
	tMUTW+N9IPL2CYuIpt7iWtIggkR3yD4BqyA6qY+aKoMWVZ14tBKK875B/5D262Yv75o=
X-Received: by 2002:a5d:6f0b:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4ea5d282ccbmr606470f8f.26.1797365178627;
        Tue, 15 Dec 2026 12:06:18 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm716208f8f.0.2026.12.15.12.06.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:06:18 -0800 (PST)
Message-ID: <d266dcae-7827-418b-bc51-cf14ca0ccd91@gmail.com>
Date: Tue, 15 Dec 2026 20:06:17 +0000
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
Subject: Re: [PATCH bpf-next] libbpf: Fix double munmap() of vmlinux BTF on a
 parse error
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
 <sashiko-outbox-271409@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271409@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 7:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: btf_new() clearing raw_data breaks pre-7.1 stable
>   backports
> --
> 
> commit bf9f13ab8b272ae5f72576d15b20eeedbb41b898
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Fix double munmap() of vmlinux BTF on a parse error
> 
> This commit clears btf->raw_data and btf->raw_data_is_mmap on error in
> btf_new() so btf__free() skips munmap() and leaves unmapping to the
> caller.
> 
>> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
>> index 189d0496db3b1..bd0c69eb0a500 100644
>> --- a/tools/lib/bpf/btf.c
>> +++ b/tools/lib/bpf/btf.c
>> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
>>  
>>  done:
>>  	if (err) {
>> +		/* the caller unmaps mmap()-ed data on error */
>> +		if (is_mmap) {
>> +			btf->raw_data = NULL;
>> +			btf->raw_data_is_mmap = false;
>> +		}
>>  		btf__free(btf);
>>  		return ERR_PTR(err);
>>  	}
> 
> [Severity: Medium]
> Will clearing btf->raw_data here break stable backports?
> 
> With Fixes: 3c0421c93ce4 ("libbpf: Use mmap to parse vmlinux BTF from
> sysfs"), this patch will be backported to kernels prior to commit
> 087f3964f4b3 ("libbpf: Support layout section handling in BTF"), such as
> v6.18.y, where it applies and compiles cleanly.

I'll remove fixes tag in v2.

> 
> On those trees, btf_is_modifiable() checks (void *)btf->hdr !=
> btf->raw_data.  Setting btf->raw_data to NULL while btf->hdr still
> points to the mmap()-ed buffer makes btf__free() call free(btf->hdr)
> and free(btf->types_data) on mmap()-ed memory on any parse error.
> 
> Having btf_new() take ownership of the mapping unconditionally (calling
> munmap() if calloc() fails) and dropping the munmap() on error in
> btf_parse_raw_mmap() would work safely on both mainline and older stable
> trees.
> 

