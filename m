Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000051;
	b=Fo2iPOFHrwnZnI1AS8DsWyCRFzYfiJKdrNNbuG9wpbPyYj+x4Lu8cpTdAS0U6jjZ1MBn
	 p2PvGtbifx1c0VjoXYiR+PiO7qSsGO7Bx0tf2J/14I+J5ZIa8Ns4bhJItWkXidew+cTrT
	 WGetmVoIT2Akm7SR1GNlcUI3+F6iXHnRK1RHAi/uD5dfoTyF9grckJO+Jqy3kPwfsehlq
	 25NZpQvMy0rROjnHLz4FxakqdbezrXDzvZ8xsq7TyFDK50IFs74hGgf/ABill+dl+jAe3
	 I6+7YV0AuZC43Uv0JMdKu/BXUMySUGfonEE6c6acio6tbNkM+vKlez/ERDkt0IDEABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000051;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7q0/9TbaTwTb2nxIc55Ynjl85mCr5if0LsQBt5XrmzI=;
	b=kR86MJQFkP4YUtsaTzS5AouhjYTzRye4YYmqmA+9Wk2JYhHgKZGw0EmpS/1+tH63HcmG
	 WZ5yBtd1MS0IxvYAPwHQj3dvJ6OyEUI6uXPpoLex3HrJXH2BTNh3AObJ+kWn8bA7MX4hr
	 Tz+cCE0LMXs5QWk3lzHM048QleTPCZ7n3DP5anZCa4ZQ26mA4uCGRJZDOM8+UlQDTqAuj
	 klRT1lwa0L5m/QedOabq/aFadeeFN7spxy4NRSO6ly52lGb4b48VM8CyBTxXSefYvxN7F
	 Vogsb8jZ2OKLKjJ5MRjdcbQRnF7mlhFYqlqVu/xs7UIMN+K1PhWppWhMlosg9MsQ6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QylMpBp+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oeKv2UnX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FE9606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QylMpBp+;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oeKv2UnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7q0/9TbaTwTb2nxIc55Ynjl85mCr5if0LsQBt5XrmzI=;
	b=QylMpBp+9Hn4UsKdFm3UXZWuc8Lr3R9GINat5OT30YEsdM+zRiFupFngj14/TBJyzKu9i/
	Z6TJ2Rq6M4vuuixA3wRR3bjX1ecTwZA0NvvqgkkA/87ZvsZJox0hOiytA7yOErynWXu6S3
	ikaYdrGo7hK2Ceci3D54HLeVqaFWmDY=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-82-rp66Ms3qPfm9F5UFuXB91A-1; Fri, 11 Dec 2026 14:40:48 +0000
X-MC-Unique: rp66Ms3qPfm9F5UFuXB91A-1
X-Mimecast-MFC-AGG-ID: rp66Ms3qPfm9F5UFuXB91A_1797000047
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so7634645e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797000047; x=1797604847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7q0/9TbaTwTb2nxIc55Ynjl85mCr5if0LsQBt5XrmzI=;
        b=oeKv2UnXsrl3cp1W+12lKYvFnZ+raBLK3kq9b+Y7Uu4tQTzI8WzZcxeG5Idy+GPH08
         sZ2yvg7rGuJosT1UjZO7I9MisqAM864i0LcPg+Xp4JAme5/etcar/o2L2uiiQx86UcvM
         asCBzuveHLfiONbJFgzOEjx56hohjI/spwm78S7rEdiC+XHSiBzZJCRiT6Y5/haaOw2X
         SjxaaRR2GphluPcauvoSH4I1P10yXMj33VkXdgr1P58BbEWHMj0szKWAsVMFXYJVKIFD
         aGiAQem2gPTk+nQSB2JCTZHNdq+u93kf7UrDnoFk2zsaJumgggIOd4ZBaDYisBPiknjp
         VJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000047; x=1797604847;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7q0/9TbaTwTb2nxIc55Ynjl85mCr5if0LsQBt5XrmzI=;
        b=Q3Y5iCd4UCeqetgOwbadkEDOvvAh6qMw2IW2xnGILlrBZjn0b3fNMh338IVKtU560A
         wV4OkLeITh53dKcZ4TMeftUSJcP4cakMh7v6ttEQcgKuC5ddnNSaeN1iM0VMaST607vL
         zoNPXKczdfJFT+WxwcsVCTTxbTnWu++H8/bGAM3mKD4+uWCvXjokE/wpgXLmwN1cJV3Q
         KjM++J5kLSEXUocbzJbVOi4ikgF2IEnRQlOF1K7+kbh65mn3ShV9m6IxjLijqHFYtOtT
         2DBr6ipoveGtD2pVI08h9O/G36GMoXUL1EBD72zrSkk0bCJ8Wagi2KPnn5l07TZCTo65
         HLwA==
X-Forwarded-Encrypted: i=1; AL+hErGBmMTCVm3gubqqydQyYqsf9QagjTsGTxXcPDMCKTwRIJxhn/bxIKf5ZybUeoediStA6NY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W6aPA5vkm+synAUaouA9yQe0yhbFtnBeMhX1yuFjkSGY+umSy
	xqomNV1iLpG3oDbkxaeFzKyCzQT21AxJW/iNSkBOhMkFL+gq8DKuHTBMqdI7zdGKGeczmaZZwd6
	6BOVSi5ZzNVJDZ0NASXafDoXjFQFcN0OLMvnT7A6ckooP/yzKGLMl
X-Gm-Gg: AZFdTZeqfCDJZo2BbnJ9LS8xLyAGvumGT3lO9kZ1VlpDkgIvRBNy0KSCPTAsRnY9Egt
	QTe3HRVWoqb0tE5NOeCQb6rIUaDGtUZ1AE7vFuHDUtILDr4WB42FaJgFYdcVH1pEo8dnF68uWcA
	mzP2u3kgIubfuhuCX7cblfA5pI9YoEUEDyteepPmYrfP7Z8VjKG4L7nR9rlvjI7Nis8KGHprqlX
	JMJCNlQrXyaZrxbXTYix50VRxfgCxFYsmef5W0tKxmgxmbuiUQgqANENCusRIt08Mwh3svHOclu
	RV57C6peGRq75CCTDjJdEdfzLkbUNbdKCHqL7w2wXP7E5D32oNtfiQndA27FUEGC8eAxYjRLBkO
	+sx1PIY/iFg6Fyx1/ea9uCG8h/tCpd2doTXIHbVLbIFHJR/uwcOMnjRVvJrO7jGSCRQUnRZn8kU
	Qxpz89D8w=
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr57012355e9.28.1797000046937;
        Fri, 11 Dec 2026 06:40:46 -0800 (PST)
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr57011715e9.28.1797000046587;
        Fri, 11 Dec 2026 06:40:46 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm57750615e9.15.2026.12.11.06.40.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:40:46 -0800 (PST)
Message-ID: <022aa989-2f5c-42f1-97da-4eeb8b4319de@redhat.com>
Date: Fri, 11 Dec 2026 15:40:44 +0100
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
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Valentin Schneider <vschneid@redhat.com>, Dave Hansen
 <dave.hansen@intel.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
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
 Tomas Glozar <tglozar@redhat.com>, Greg KH <gregkh@kernel.org>
References: <cover.1796391323.git.vmalik@redhat.com>
 <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com>
 <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <DNC7DS9HOMRB.2BZDDXJNMKFT2@gmail.com>
 <36f9fc67-dd79-413f-b9e9-aa48ed788aa7@redhat.com>
 <DNHKI4BP1QAG.1MJ77BKQZ61LW@gmail.com>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <DNHKI4BP1QAG.1MJ77BKQZ61LW@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 04:02, Alexei Starovoitov wrote:
> On Mon, Dec 07, 2026 at 06:08 AM Viktor Malik <vmalik@redhat.com> wrote:
>> To properly close that, we'd need to write to x86_cbpf_ran after *any*
>> BPF program execution (i.e. my original patch, just limited to nohz_full
>> CPUs).
>>
>> Alternatively, we could directly flush IBPB on nohz_full CPUs after any
>> BPF program execution and do the pre-allocation flush on HK CPUs only.
> 
> No. I understand that security people are breathing down your neck,
> but penalizing bpf is no go.

Ok.

> Give cBPF their own packs or whatever. eBPF has to stay as-is.

That was my idea as well but it looks like just flushing IBPB before
each unpriv cBPF execution on nohz_full CPUs is more efficient and less
code. Will submit v2 shortly.

