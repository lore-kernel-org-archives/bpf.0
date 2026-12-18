Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587644;
	b=Xhi1pS0B0ydh1KsULJn0d2j5taS5UL28Og4XsuuDGjeh0D0/EBevE1bYU3rzcFn8SWp6
	 LcADFwp0mVhrwH5XJ5crRAAfaWHVi8n8Xp5YIEXR5xOsaEmw6VdnLvxKvdp/lVgEMWBA4
	 ZKojay1mGg3jsIuYBD88hRtd54aVCN7I0NpSrIVV0iYgmoesMrg7JOwJvelwXxrGwtlEF
	 7IPwbKt5unvfdLSEnQ+pGSSHHdXNrqxldLVeQ6bIcKzIMG58NWABZADTuAMtpGG3yb7UY
	 0q+GJJdEzOH0LIYChI9BHZ/+mfEJKL3k7ae0S9TUXxMbx/5yFdOicobmAIY6YqbRXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587644;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
	b=MHRXEpB7dEXnzQoFyNfsj58LS6+7GqzjUXehnD4x231/y/67wmjJ9t7RxfnW3hEdk/KX
	 3mZLG/FUGBS+BL2L62yiC+Ol00o0GvmqVLWniBs8VgEkuF0iQu3W3QnJ/6VGdzy8l1GRF
	 k0Pj6hkLcviPovwE5ZaqGcqmvO+kgsXakok+sman8MlVWOjVx+boWd5KFbDxs0JyTcOkx
	 /qI2tGKD2S0+Jq4elT3d8pl4TZCbXQKaNXQY/tY4sHDKGzX5OyM1/3HDuVNMAfJpJp8os
	 TYJm0Q5E85/qTpvarMhMk+sfPrQx7mtutuDuMhHA1JQhLel+VtvbtM7VFqur54nZ8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVzn9whR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MqVhaeg6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BCD606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BCD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WVzn9whR;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MqVhaeg6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587643;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
	b=WVzn9whRbtVGkh2sOehU8jH/K9y2mB82aDTSvr1BsBdGycp0tkZ/7XCWAaGoakZgyVyOi9
	QRxzlvYI19YsPJnPoSYRzSzW0qrUiVm8Ue2lEZqm3AESxTMw/oJUOhw566nZPr0HODBQ7+
	OBhmVkd5KoewDM9n8m3hBxBqZ7bE9gE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-267-C8kfoFhuMZ-fntMLpIbR3w-1; Fri, 18 Dec 2026 09:54:00 +0000
X-MC-Unique: C8kfoFhuMZ-fntMLpIbR3w-1
X-Mimecast-MFC-AGG-ID: C8kfoFhuMZ-fntMLpIbR3w_1797587639
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so15854645e9.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 01:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797587639; x=1798192439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
        b=MqVhaeg63L+UmDvKKtrYuPut0urURw41NL0BEHEZBxyppsYhQtLShfkHtnUH3aXQti
         mQBKmSgO9XS/kCHVOC5dOhcvQHZD421Xu9tOSw1Nukvas+JibK+am0FlVwwKhYGBNYOW
         64JSFeLcTjUS1WPUQwawwv5ufR5VqOnItOms/6Jan37089+wjVzPo/7dS80Rqjcasq/Z
         mWuYfaHs8+UsKyWNn/HIgjqn82cFMxl54eNq/iAn1Gv68qhFIec8o2OczzGPplWFz/rC
         IOyGOQE/SlzAAJ2vSpP/89khOzF3vui6f3j3TVwPuuccaOw/O+0XSsMd4VFN6H3Rd/Jt
         XRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587639; x=1798192439;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
        b=R5w5mQXPLh9TVzOGeXypK4x+3P5NhE+BRyK2jigz8Xr1vg7+owm9kmOeb/F/jGUYrw
         Dz9JYG5+GA/ArQ2kHFiR89viFXFCI4p3ZFTiF3KY2z68r5CIF/IRrDu/QM6ecedDU5Uo
         BTjvBRd6XLQ8BRmWUUo0/GCayXPsKMKN+B5IG+wPQfVXmVa/9PRqveTkFd/fkmgCDCWp
         3UDtQpYs/4ih5nmHfHqhm20xSmOmxmeMmJsuZ8bNp0QUWOmRiSV9OmaBuhBuEcjxGFlP
         WzcykqS54EgGvDWwjH7H+x5fI+hl8XIf9IjpLFwR/B4qnaLFlUH/4CAUTkZn/JNozt9j
         tOJw==
X-Forwarded-Encrypted: i=1; AL+hErEXP4BWU4rYBGAh3MirFts2/z4bvx7q5On7CSEMLqiRGcb+Y6YVh+z+nOTAdjhaqvJ3m+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTJeRWMEqsR9ZDmwhVBsW3E8o4RIXGEfOnQdbcdbPsmSpYufT
	wCW668bucNzHDBgYW7crsDlvUHMGy4WaKW9gVec9tUBG5Z9Ur9MtVzIVmIJ9zC3SblpMJ89/lyV
	LxB9d4l7nuqDCuY8E+gg6+Ys5OhO6WALik2o52VpL6rg/mne4V6K8cgaHo+Xp
X-Gm-Gg: AZFdTZdc8FOJNFf3G99lfkSA4uhR8sKJ7pNF6Hdy5eRA5Ei0acVSma4QoRsBNERVXcG
	5JC7Xm/siHk89ZvlrDR1ZZSzEhIhcJzLBwrzYMZeDdU0H6Ya0NcPEzusdopLnWs0cEHYoNOgREd
	spAJivS6FRaRjVnNlqyUKFelWzFKwEbqcDwWvdJVHekzK9VhoY7yTehuSO9LJN3KYiQRdGDZRw9
	ZtQHYS/QFwerEG1UznXf7vBAItgCSPaFVB6s1Pgm6GC7zgA/kFPFIaylwt4FaBykxB6Cc46VC5a
	A45SWqBtHOTwM0k6LNDCJv2j0xM3Zxs6l4jKzMECV/PDhKnrvehyVjlK4fvr2KgaxJ7ihwxEO7M
	t5S/9wNVc5QTwK+5tlMAypwwFOORoifSgXlOGKnn8Y86sNCC5nFttMrDr8X3oJ1f7cqpF+Gu5N2
	ZY5QtUE3OX86RkGxmsmg==
X-Received: by 2002:a05:600d:8408:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bda5f67b23mr19836175e9.28.1797587639094;
        Fri, 18 Dec 2026 01:53:59 -0800 (PST)
X-Received: by 2002:a05:600d:8408:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bda5f67b23mr19835975e9.28.1797587638721;
        Fri, 18 Dec 2026 01:53:58 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm160534775e9.8.2026.12.18.01.53.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:53:58 -0800 (PST)
Message-ID: <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
Date: Fri, 18 Dec 2026 10:53:57 +0100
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
Subject: Re: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate
 packs for JIT-spraying mitigation
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1797585110.git.vmalik@redhat.com>
 <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com>
 <sashiko-outbox-277185@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-277185@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 10:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: unpriv_cbpf pack segregation causes empty-pack thrashing
>   and IPI storms
> - [Low] bpf: bpf_prog_pack_alloc() refreshes unused dirty_map on
>   privileged packs
> --
> 
> commit aad2a27235c41c1e62e09a20e381cb593756b703
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation
> 
> This commit places unprivileged classic BPF programs into dedicated
> bpf_prog_pack instances when the JIT-spraying mitigation is armed, and
> restricts branch predictor flushes to unprivileged cBPF allocations.
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index dc000a6e137f3..2a35b34d0adcb 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> 
> [ ... ]
> 
>> @@ -1353,6 +1357,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  	}
>>  
>>  	list_for_each_entry(pack, &pack_list, list) {
>> +		if (pack->unpriv_cbpf != unpriv_cbpf)
>> +			continue;
>>  		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
>>  		if (pos < BPF_PROG_CHUNK_COUNT)
>>  			goto found_free_area;
> 
> [Severity: Medium]
> Can isolating unprivileged cBPF into separate packs cause pack thrashing
> and IPI storms when no unprivileged cBPF program stays resident?
> 
> Before this patch, resident privileged BPF programs kept shared packs
> pinned in pack_list so short-lived unprivileged cBPF loads reused clean
> chunks.  With separate packs, bpf_prog_pack_free() immediately frees an
> unpriv_cbpf pack whenever its last program is released, since classic BPF
> skips RCU deferral in bpf_prog_free_deferred().
> 
> An unprivileged user can hit this in a loop with
> setsockopt(SO_ATTACH_REUSEPORT_CBPF) on a socket without SO_REUSEPORT,
> where sk_reuseport_attach_filter() JIT-allocates before failing and
> releasing the program.
> 
> Each cycle then allocates and frees a full BPF_PROG_PACK_SIZE execmem
> area with global TLB shootdowns and triggers a synchronous all-CPU IBPB
> IPI.
> 
> The later commit "bpf: Keep one cBPF pack allocated for systems with
> nohz_full CPUs" only pins a pack when nohz_full housekeeping is enabled,
> leaving default systems affected.  Keeping one unprivileged cBPF pack
> cached unconditionally would avoid this regression.

This is a good point. Originally, I limited the last commit to nohz_full
CPUs only not to introduce an unconditional 2MB memory overhead but it's
true that cBPF programs are typically short-lived and the unprivileged
cBPF pack may be freed often, introducing yet another IPI storm.

I'll merge patch #3 into patch #1 and will make it always keep one pack
for unprivileged cBPF programs allocated.

> 
>> @@ -1363,9 +1369,11 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  		goto out;
>>  
>>  	pos = 0;
>> +	if (unpriv_cbpf)
>> +		pack->unpriv_cbpf = true;
>>  
>>  found_free_area:
>> -	if (need_clean) {
>> +	if (unpriv_cbpf) {
>>  		/*
>>  		 * The flush below covers all chunks that are free now. Chunks in
>>  		 * use stay dirty, the rest become clean.
> 
> [Severity: Low]
> Should the pack_list loop under found_free_area skip packs where
> !p->unpriv_cbpf?
> 
> pack->dirty_map is now only consulted for unpriv_cbpf packs, so calling
> bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT) on privileged
> packs copies unused bitmaps while holding the global pack_mutex.
> Similarly, bitmap_set(pack->dirty_map, pos, nbits) at found_clean_area
> only needs to run when unpriv_cbpf is true.

Good catch, we can now limit the bitmap_copy and bitmap_set operations
to the case when unpriv_cbpf is true. I'll update the patch in the next
version.

