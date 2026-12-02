Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240934;
	b=NTiTZG9CxYTHhL6if+vLKOVWRsfCntg6uX7un91bRCWGbAeyv7Lpuk8OdKhoPWXnSy6f
	 lADTnAm28YoD3k75BMvBi7rY1juj+9UBewgG+jWdK5YVEEGb5ymIpAGdRwcx1TVew9SVw
	 MX0sVZcrBCEOHdTchblDi0m+VW58zUCNwmja7UUSPop5m4yjDcfFZM6QXA9nkD30vFYNg
	 FFUDCGR9RovF8rLT8GlkwMDEFQ9kunaMay+d1Pnk2W6ssXaBrPk3lF46EFpnZxq2IzHZ5
	 +7x/5r1OndyLZ5uLv8f9wBUFsBuff2qfjsPcxQBpuBr5JALsiSYtaSteCwBZL8ADBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
	b=f1nlZQQRVIoznCOm0FWIbbeMW2iLerrtf3l3TbWojQYKuT1E6/vgbEbCV/s/OMNC/5ht
	 zgd/xsx9l1r8B1ScPoemHf/xI4MYcCu66+4jHGlpzJHudR6DarHHthMr2nU/9u5Y4fxok
	 nEn8zVT2pJfifJLmGtwLrEuX4OoNoI4m/eepRtHzWgyeM+C9vVOUklhISHpICWcvMUAMi
	 zWPzWAUW1YxPcJ57tJWn+/g/da4zB62dKsfB40uzD54tZH3DbE6FJlKvuiLeiI2/Py8bz
	 QQVNGP8xvwurp9d8IscW6YC9oiV+4bO0uiS0MIriPycwZIF/JkzASNTuaFtdDjPwFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aSnvE/kq";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF41A606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 19:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF41A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSnvE/kq
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f041f88577so73551615ad.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 11:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240933; x=1796845733; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=aSnvE/kqMSIgBqMOVRCKiplIdKbG3sMI6rM9IW3e7zuRikj3kaPwwfTU+uB4zh3Fre
         UluQgoNOQy0/NKvWtXGC3VTvEnD85i8h1FCmog0S1uIhCei/NxCHq8C5220vYQUPgYYe
         3Qh6/NAtVz61ygHmo2HXr06TW/aHbg9c4O50xq2FkY3yhc20vP54hSGtb5ujeTixjAhT
         qi+X8/Fqy/fILRoTqTXOvzxo7b+kAzSStZo+LL1fn3v7AaeHRuSBeljrxlsvDUu1ugjK
         P9hPLAlUd4V5eAgjQu7dkIE+Bnwgi8jD4TGOs9Wn3kCmSPcYdYBSK4mUR3ZLPQIaF9x/
         koEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240933; x=1796845733;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=b+rgnfDIpYX/qWnbyL/RfA9oZJ4LxvFNvESLg37xjZ+RWY7EgfN/Mk6kepnbizZits
         vSbPOgGlrRD3YXaCqAaODBk1VlM+zWZssw0e2SDxyBQrHhknGCWjnJeDTvME0LlC6YVz
         323cKCFP9Z3sYpuqgYa22bWZXxRzC0MERl22LJPq0qCgerPCpoYKF+gGvrw4L0eGF+cC
         k9zkOpeT19YedqX50S44oJcmc/dov/AFBI1t5iLPLLZ7hoOPuuByoSrVU9J1l4BweGWt
         1M0nSmjE4rLv6IwrbIwZuG+NwBh37Rbr3AZNZwz/6q7SWAhkeRYhNyOyVdbtwHPZZoZv
         sUcQ==
X-Forwarded-Encrypted: i=1; AL+hErF24Zm7vgxoFD5OwBgWFIIdRB11hdRnwxzhgcn3WzkAKMl3YKKyIU8MQVLLt+FV7d3sZFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mgwzsm/OfnAWhPXcO1Yp3zYOvBytCdENUxVcO1X74m7q+ylNl
	/HyYg0Bz1jeG6iZeKqI+ypFGyw+1AEOxkyLDwu7GSZyP3bsZfVlEmu3w
X-Gm-Gg: AZFdTZfw+KuJiZ1W+ZHWifHqqfPQOYzG2YujIj5XZiV55Ixm10Vxo8I3aot6nS8NtHr
	s/owRT8WiCAwCxgcqNrgMh5I/gbAASMl//4ajgvzgoxhmmLibNPjPaEQHvq3cmLzlzscpzjsxIK
	Y7EdOiN/A+JzleJUs1dfGGYPVH9GDIe+s2zCrvSZzOFJByoazxi7fLxzT28WGtEL7VTnOthSvXZ
	cfN24Z5jzVrj6zhkJdQFmY4HigC+LcRcgVOBvWYdtMbHWFBp1KOSOKb+WYtLforkTO7PLliTfbJ
	hm9xTbBVORgudUri5NiBn2/ko4l53yFCkkOzY5NujCenMwx28BWhqWVTTdyddUaU6gQp1BAEoru
	iqlScJPa2RFneRPxJKN3Vvtrffl7w8UajJpGVUybfY9AnBYaLp9hNQxCEADx7beMjr3g0TPo4u4
	BAvlKa04626r7Xj+6ltCLfyMrQsuAq+J56hy1U+FqBAG2MylVUF0q2++NzdFVhPNh0cYeAYW2uM
	60WjGXGj8/sAh4io97w2USK4HlpnVzRmLGNUBehzxWuabnfgXFDf0z5wwgPnRdRrjHCxNf4/nqJ
	CIUGinY2LSkztBSCBar8YdUT/Cm2AyPXKF29FPg0ZWwX7gN5so9Q/q9RgmpmG2FmM1HQvvOe8Cf
	REnERBi1I+1E5VBoRUi8ILSN+M3L0kjf1OA==
X-Received: by 2002:a17:902:dacc:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f03f1a47dbmr417558905ad.28.1796240932811;
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm206137875ad.17.2026.12.02.11.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 19:48:51 +0000
Message-Id: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, "Vineet Gupta"
 <vineet.gupta@linux.dev>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>
>> and GCC warns:
>>
>> 	processor.h:232:36: warning: ignoring attributes applied to
>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.

It's a prep for GCC support.

> Sorry, I've been hiding from this patch because I don't understand the
> BTF stuff at all :( Would it be more appropriate for a BPF person to
> handle this?

The BPF side is fine.
It's really GCC behavior. clang does fine as-is.
It's arguable whether it's a gcc bug or correct behavior.
I feel the latter.

> otoh, Chris had a good look at the previous version so that and a few
> weeks of -next exposure is enough.

I think it better fits in Nick's build tree, since it's about GCC
and less about bpf/btf.
But if folks are fine I can take it into bpf-next.
