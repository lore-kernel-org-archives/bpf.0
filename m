Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402712;
	b=DAQRDGXhnUGR6R4i7EkabE52iCUnO4Ibolm9oKqBO9baVrWTP7IcHVWVp5oUMpZ2Cbwq
	 KfETP8agHxA01cB4PmyXo6RN/2cD1SqK+kPYOxemIkV0u6ULyZNEKLNp8SLJ6E2rePJDS
	 qDEsZa3we4eeEuCjG/2blOIunHoxKnJBba9FD3YbKc6vf2W9vFqXFzzJ29Eigf57F1hTq
	 M5603ekd4SFVDeFggkLopxWaL4Jlvs6oAXIKQwnW4gyIGTZW7cqxRo2Ha1khSz5R3sKQc
	 vQ73RwkPXrvxiF7z6Yaqvvx+O6Rbdo/m5ZR7tMoL+KsKHYiaiCLYjENhMsB9CwZFhuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402712;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TD4qcea0ThIMBG6cUzF/JYbEOnK+AeeApCZ+FY4TCCI=;
	b=hSgaTnXJ0NQUqXT0A9eRaXDeYDMlNzpd9rETOg5nH9FsiO7k/L0AKWB8z8Zh9ygiKU/2
	 uTXhlFOXEAwfzlIx4rjcwU4mCU5UQq/ZJQxduR94VA38hqAM823NRtVfDPgu0pofaWH6l
	 LPoFTNr6MwbYninOeOJfwHMTEPN5XFWeA3PGzF8PNcQIoUAvoS7YL8AENwi4lpJf8ziW8
	 lNR7mk63JHzvIBguyweeT+3fR4uTMdbcwoQVvb7bMLWiFfDm+CB8xESmNbgg3zuaA1zWd
	 3f1aoLR1OcxjCm+YPNJlFD7iU4JFO9Pfr4cxVEq3A13Q6xUVn5oo9/JSC/85q1/luZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="K/ryjtGg";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FVzaDOrK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A87606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 16:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K/ryjtGg;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FVzaDOrK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796402710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TD4qcea0ThIMBG6cUzF/JYbEOnK+AeeApCZ+FY4TCCI=;
	b=K/ryjtGgaBez8frRZq9lTXI/7fLysCYkB9z6yyQWwgW1Rx842quSVzzEbb5BIY40Nsy+k+
	SQzx/tuqLP1lC7I0GOjf+rsv34fNz8MJKX6UWvdB8Ek/s1fk3qMHzC3ho51OKAxfM4wh8T
	fxEHiOue6gpRwAz35AzFw+QfUzAJG/U=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-58-g5vteb2kNc-CpmvijrZDvg-1; Fri, 4 Dec 2026 16:45:09 +0000
X-MC-Unique: g5vteb2kNc-CpmvijrZDvg-1
X-Mimecast-MFC-AGG-ID: g5vteb2kNc-CpmvijrZDvg_1796402708
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba856092dso8463385e9.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 08:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796402708; x=1797007508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD4qcea0ThIMBG6cUzF/JYbEOnK+AeeApCZ+FY4TCCI=;
        b=FVzaDOrKbBhREUNXl/5LuWSFG7qJp++TZA0S2+g+4H2anjFSUePj9UJESHt0BTU/9P
         j0DOIc6buXTKKg1zgSRoM6f1M7Od1czPrQ/vx5cN56GTdbNt140KRPDgPoES6yMMwT8K
         fxHN77VA0soUIOI/i+IPOn53tfNAvtMoGVuVCMHDm9zuRcEKBTSceDEczKVw9sVzLQX1
         Cox146Gm2ZpKbbvP4Kl1qLK6Hotaip93bSjT6i6N4UwcHSBro/m8WvGnl7+6tLO9F61t
         pr1B79SReFDfnpl3AtSLxrIhgW/BVpcu0Ac6dnBuCifUKpBkExv6sWKtcl3xS5nK4r6/
         FreQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402708; x=1797007508;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD4qcea0ThIMBG6cUzF/JYbEOnK+AeeApCZ+FY4TCCI=;
        b=UWQkx1GVBwGLN25YlhknPYeYCGhffIeZYFWCUv3kB88YICtDqF1e/pUEhbYGY4wcKB
         tkgJLQC9LKgDNBaiyBLzIFwVnEY6wvD8HW3MhmjqG6B7Si51AR8RKMvbCSKoA3ne/fHV
         nM1QNLfotjayuLKbXBy7w13/ItwzTGB6RoJYD2AyMEYUFVEZMgnI8mnqOopsCsBOImFb
         ItEasdRHqBCRMPmggE4mNgLlidjGcnx/GlIenkS/gikAV4LNOugzJkzcr8kUIjDz9kjv
         PPgRiuvLuIJ48p5aVyfX6mCCcQtPUOY5k3prYjGYziTyR+Jrf7WeyIDu/55TU27BeyEv
         BFJA==
X-Forwarded-Encrypted: i=1; AL+hErE51VUNTjpgsscuUaPoZqrBOegZQKCfvgZJGuypkgpBBXTQBlP2avYfBCODeLxJPqWfuvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZCgBrIprWYAYef8EVWdic2Axs9AG5ZrvU+9ynDrtHfmxYZ8FG
	MFm2DPYsfI4YfoXX7vk3orLd2xTSoboyih304LQEQ6Usw22/0aNLbjNBer/N4k+2honMa6xWvW/
	jkbVfsWJ/IT7aeSKkif0MuzNIUQq/dQB02i0Rjr6RaDLQIN4GluEA
X-Gm-Gg: AZFdTZcAe0LguE3tgPPs2UaXKGWW430AiEYflhZoQZ1gYUK27GtvWtDIpMqU53L/20l
	/LWLOf9h691ZqO8L9/0CH6YSewyG/z3hicCgtJzlFgxWC0n7z6q6lNQ96Kf6J7Y/1t7xw/UtGIT
	XQdJDEJyQbncDnOoEYi6tooOP6hJuMGeN+s1ejcRJzxvRTLUwgs7lrivSTzvRTa/wIOr16Oz0hU
	N9DQrGKcW5phRRQIBbkwhc5/suTmRYPtLWKZZEDtyF0pxBTMVxN+2A49AaL0d8aph3yf/9i9pAP
	5jqPU18Wwf1/Z6MIQIRFFAr3/I9utHt1445hC5/54VEHHzUA439dejrGaqJG0gIKMEhvWf2iOvH
	lfOPQe6C8cb7WRTAEt/tlOp8i0r9LynIHoiT3WvzJU7bY0Mzb1pvUX1SSZ2HW8xfSefE9xbndth
	INEoBQGA==
X-Received: by 2002:a05:600c:4686:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bbeb8d18dbmr49269695e9.29.1796402708083;
        Fri, 04 Dec 2026 08:45:08 -0800 (PST)
X-Received: by 2002:a05:600c:4686:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bbeb8d18dbmr49269225e9.29.1796402707676;
        Fri, 04 Dec 2026 08:45:07 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm190913445e9.0.2026.12.04.08.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:45:07 -0800 (PST)
Message-ID: <3041c918-e336-4308-ba2a-1b5332ddb29d@redhat.com>
Date: Fri, 4 Dec 2026 17:45:05 +0100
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
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
To: Dave Hansen <dave.hansen@intel.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
 Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Valentin Schneider <vschneid@redhat.com>, Tomas Glozar <tglozar@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
 <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
 <0cb5c81d-d168-4b91-92fc-6aa5f8b27ff9@intel.com>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <0cb5c81d-d168-4b91-92fc-6aa5f8b27ff9@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 17:27, Dave Hansen wrote:
> On 12/4/26 05:44, Viktor Malik wrote:
>> +static __always_inline void bpf_prog_mark_ran(void)
>> +{
>> +	bool *ran;
>> +
>> +	if (!static_branch_unlikely(&bpf_pred_flush_enabled))
>> +		return;
>> +
>> +	ran = raw_cpu_ptr(&bpf_prog_ran);
>> +	if (!READ_ONCE(*ran))
>> +		WRITE_ONCE(*ran, true);
>> +}
> 
> This is bizarrely complex.
> 
> I obviously know why code might want to avoid dirtying a cacheline,
> especially when it might be shared. But this is per-cpu data. It's
> fundamentally not in other CPU caches.
> 
> What's wrong with?
> 
> 	if (static_branch_unlikely(&bpf_pred_flush_enabled))
> 
> 		this_cpu_write(bpf_prog_ran, true);

This CPU's bpf_prog_ran is read from another CPU in bpf_ibpb_needed() so
I was probably overcautiously protecting the cacheline here. But that's
likely not worth the complexity so I'll update to your suggestion.

>>  DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
>> +EXPORT_SYMBOL(bpf_pred_flush_enabled);
>> +
>> +/*
>> + * Set on a CPU once it has executed a JITed BPF program since the last
>> + * predictor flush; see bpf_prog_mark_ran() and bpf_arch_pred_flush().
>> + */
>> +DEFINE_PER_CPU(bool, bpf_prog_ran);
>> +EXPORT_PER_CPU_SYMBOL(bpf_prog_ran);
> 
> What are the exports for? Any reason they're generic exports and not
> GPL-only?

The exports are needed for builds when __bpf_prog_run() gets inlined
into modules (XDP drivers, test_bpf.ko), otherwise the build failed on
modpost errors.

No reason not to make them GPL-only, I'll change that in v2.

Thanks for the review!

Viktor

