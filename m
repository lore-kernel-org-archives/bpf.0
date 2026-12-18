Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587969;
	b=Y+2MZJTBiAFBbiqgwImfaJCBEd2uWcHEWcAxZfOdPuaFdGfsRWfOXjiCoMN6fHDlUUZ8
	 ApLbV7XzBybezLSMypPPC6GmipP7QKamVCYyQy5Wyv6WVnliqmpv5tZ42Y8LMUrLrRVSN
	 cTMBzngbeyS+NNT7bGDJ+Fv56oTBANVhAzwyhOdYiL+XfqKLZxKqKSyjgPk448JIlZ2Jz
	 5SPktOUq9r2g4j6vSheyh3SzRzM+5jdpV2FrfkxlHg4A3qYCx6WiMvAJ6oj6SVBIvQjN4
	 fIJJGGCxKWVRONTQGGI4dOzFcplgBQG2DWyOqike8kzMpERGyBhLZ7Qo+FYiRe+b1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
	b=xsc5EAlgo4soL0XCvAhTFdYYK5WvvXoPDP0hlCioJK+Yyr6BlYwInLMQ3E6izITmoYtq
	 A0680tSdLMMFNwBZpNeNX4xWUdivrZ+vAyj1P89yF8qgLMFwdwv6o0+iEeyr15Xu8+EPI
	 U0M4Of5iimJ7uZ6DOO47unV8V7JjMZO4s8f7vgg+X7+fVC679prrPysYLeEJ9n15wgd09
	 MNmPVzaTjvI3M5KGmz/20/gRgINXxe3oXDgax2AgdXW8Uk7Emw0pqWkJSwwb7ENZd99KH
	 GM9xdPV/yODYTsB1aXUALW+a1FzCC+Rds3Kja1lR89UgfkYqcQKiDhQTfzLUWUZ1vkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IUnrZRs/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Bg54RZB+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167A6606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IUnrZRs/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Bg54RZB+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
	b=IUnrZRs/209w804JA4utMF8AbCTkD2srb6TaxgfNFBJUdU5/7zR7JwU7s91x+64eCiYkqa
	eM6tFE0rxwPWExiDjZDxnNaOaAONw/WsvpaGMZKrVmahVnePY0/J7Mx3wEmL45VN06HCdB
	QAmW6pZuOfcY/3fhzUnUjZeDx092taE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-ea2Z4YvWMFm_zCZOC5Z0kw-1; Fri, 18 Dec 2026 09:59:23 +0000
X-MC-Unique: ea2Z4YvWMFm_zCZOC5Z0kw-1
X-Mimecast-MFC-AGG-ID: ea2Z4YvWMFm_zCZOC5Z0kw_1797587962
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ec53c1e0c4so1295054f8f.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797587962; x=1798192762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
        b=Bg54RZB+WP6RZ9erqWFiAykw6q0Q/YzyDAyOoxpI4znN2DciEx+yWeow0jN/ZPbdgT
         TktR/kShl4PDvq0YsJgGjIp30gqtmhuaYFhdgXj8otUtXXTbIfh2w6+PuR1g9brtldPI
         LCdaYY6BR8xCbuytQB2O2xXKGxhhb1Nt+sLxhEf/y4V59i8xgHRiQewBzX6rr6pyUcj3
         3QihCzwn4oNpbCPoXNqIbjmBlbWdRJ9pcMw6EruCM4BjYMI+xLeVd7DLZW/P+KGVJTEA
         m/uY/e22vU1SOBExG7wvnAoh0vQpv848NlfSXteaN8SVTE+kGA0gwM8EL8FFK675Tyru
         DcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587962; x=1798192762;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IzICTJfyztpcJx1NOceVIaq7yzNIsgjT1YJN2K9F+PE=;
        b=zMtq7CV+xvbXamh2eUmhgwWl+jInDuDNSNW8n6ZIeVt8wsS7vAu6V5UGCe6ZtamgI5
         Eg7T3112wWxP5GK9L9T8aWtojOMoK/gozsxulg5wnTl/aHlZJ5kWeZ7rurddhn6BuPBN
         2/C6p9jZVpcDTGq+0UgsRNG154vZz475oNFym7XVJPf621xgszou2fB1Tt2HZbGjRUoe
         a64Y+tpfBzylpeP8qUG6F0+RDGxGgH95ma75aw4XfemARUxREco/5K2qGdp38X/n7IdC
         83kG+tCwpqMbjylvns4MOLZxm6AzIGAjCTzG91rJnt1ANxQS7A1VmVfKd5gTj6j/vX7P
         b3Qg==
X-Forwarded-Encrypted: i=1; AL+hErHZynFKrGgFse3BZJHnL19JVqEC3kECLBZc5JOPv2YAZKktMo+tRFjKUCkxJnkqIlK65KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu16SLOOvx/9O1paY4jFX/htcd/Ql8JOx0Qr06939glZptFq/Y
	tv6+WRb+hc2bUMlENl+zU7dG/g2MVa5KlKAZA5Bxc7eHJYZrH2ol5mYxlytBU0Co/9ewwrtlJOx
	bACdk9LlQSzC649ex/eD5f+kGv/QjkaAIrSJu/cWaVsz1QztspgkoGYLyNUCq
X-Gm-Gg: AZFdTZf/pKublu8TWjg1YZg0jb+WnDfaCKapzosZMqieITv5wIW6SvSWr1hKpOvmP7U
	nJnSJ4TwBLJAEu9aOG3WF8i1EA3Rvo4ikPB9tKc6Y8uUXqvIA5KgwPtbfVIrYpeXz8Wn17Kliak
	Ya4O+bhkYESeu7SDB1Rphz/MdzU8ZRA8y5DycLcFIhUKUZOKeo8XjGQnXKRRLDI2S21aGBx5alz
	gPZaPKz+hLH7riWK1O+fRMVYh9/+ZeK+Re1NXhXEP6xUwJPMLFU220ZZTFnVlc1bL6nG8uzRBl3
	2OcZvBLOfbtabky2NjYXPj9MSvruCZNRh8iqolF0IKJP8sgPiRYX1B13XXSXuCVpaxqKYA8CT/d
	pAl+Q7Qdo5tdrBUK5OucRV9vaYy8Nk5KFs2aMTBTOaYiLgxfLMFFIpgR6QwSh1u2rE07gtNQHeF
	i0oWKeEMAEiJg7ZJo82A==
X-Received: by 2002:a05:6000:2b84:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4ec1a978542mr6059389f8f.8.1797587961721;
        Fri, 18 Dec 2026 01:59:21 -0800 (PST)
X-Received: by 2002:a05:6000:2b84:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4ec1a978542mr6059360f8f.8.1797587961318;
        Fri, 18 Dec 2026 01:59:21 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18797939f8f.33.2026.12.18.01.59.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:59:20 -0800 (PST)
Message-ID: <61c0ab52-a766-4140-8e9d-c90d17fd90a2@redhat.com>
Date: Fri, 18 Dec 2026 10:59:19 +0100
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
Subject: Re: [PATCH bpf-next v3 2/3] bpf, x86: Skip IBPB flush on CPUs without
 unprivileged cBPF
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1797585110.git.vmalik@redhat.com>
 <fe59c9dcffc75536b95f4c94a2cd1c4217ce2671.1797585110.git.vmalik@redhat.com>
 <sashiko-outbox-277228@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-277228@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 10:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: pack churn and broadcast IBPB IPIs on transient
>   unprivileged cBPF loads
> --
> 
> commit 40d6c83cb01298278e9bcfd322db50e8d68b0335
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
> 
> This commit adds a per-CPU bpf_pred_dirty flag set in the JIT epilogue of
> unprivileged cBPF programs and uses on_each_cpu_cond() to restrict x86
> IBPB flushes to CPUs that have the flag set.  It also marks all possible
> CPUs dirty when a new unprivileged cBPF pack is allocated and pins xt_bpf
> bpf_mt() execution with bpf_prog_run_pin_on_cpu().
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index 2a35b34d0adcb..c9069337bb466 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> 
> [ ... ]
> 
>> @@ -1369,8 +1373,12 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  		goto out;
>>  
>>  	pos = 0;
>> -	if (unpriv_cbpf)
>> +	if (unpriv_cbpf) {
>>  		pack->unpriv_cbpf = true;
>> +		/* Any CPU could have run eBPF or a module at these addresses */
>> +		for_each_possible_cpu(cpu)
>> +			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
>> +	}
>>  
>>  found_free_area:
>>  	if (unpriv_cbpf) {
> 
> [Severity: Medium]
> Can marking every possible CPU dirty here cause pack churn and broadcast
> IBPB IPIs on non-nohz_full systems with intermittent unprivileged cBPF
> loads?
> 
> Now that commit "bpf: Put unprivileged cBPF in separate packs for
> JIT-spraying mitigation" segregates unprivileged cBPF packs, when the last
> active program exits (such as a short-lived seccomp-filtered process),
> bpf_prog_pack_free() frees the empty pack under pack_mutex.
> 
> That runs __execmem_cache_free() with ROX permission transitions and
> trapping-insn fills, and the next load allocates a new pack, marks every
> CPU dirty here, and triggers a broadcast IBPB IPI via bpf_arch_ibpb().
> Previously a resident privileged BPF program kept a shared pack pinned.
> 
> The follow-up commit "bpf: Keep one cBPF pack allocated for systems with
> nohz_full CPUs" only pins first_cbpf_pack when
> housekeeping_enabled(HK_TYPE_KERNEL_NOISE) is true, so non-nohz_full
> systems still hit this churn and broadcast IBPB on every 0->1->0 cycle.

This is a similar problem as with patch #1. I'll squash patch #3 into #1
and will make it always keep one unpriv cBPF pack allocated.

> 
> Also, the commit message claim that a new pack already runs
> flush_tlb_all() via set_memory_rox() is inaccurate on x86-64
> EXECMEM_ROX_CACHE hits, where bpf_jit_mem_is_rox() is true and
> alloc_new_pack() skips set_memory_rox().

Right, will rephrase.


