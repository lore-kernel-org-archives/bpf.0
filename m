Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958161;
	b=4F5F69gDPSwU4Cr9+e0wwIon0MTPUZSRS21DVeoFyeofvLmlc+AxG7OlQ2n6jQgwPWRT
	 QfyC0I7DnAHDHw0Gg6Lm6iB57I5CpQk4kGzQ5p03P/e1nn1dIq9pcrKFwM42+ns/U1XdS
	 oAFGEVxrx38j2Ezh1YImtgzlP7wnbnpbZqe1FbCfk+nBqgzsB4kdUPwFvnws0N7Lud4Z7
	 fqEXy1QOLGikV2v5mI/cd5dh3JNxsQaMD5ZmmML4RgGAdQCvzW/HjEP2VNtxeMF22ag1l
	 N707Qhvum9VT7VSUVesTOaq5qzEo2mCRses/hql9wu+ppb0oR6MlypQdWlOdYB1wAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Y1dNQuokIacfxGi6pFgTxav36FMQm13bv+2v1kUf+w4=;
	b=ZLaLLV1vuzm/Fy3ufMFGQfzeM8Nu7mFo/Fp6bBzO5Q5ys6gSD1J1Hy8Rir8CejVGnwRR
	 7wvv/lQ76YFB2hLzh2wHNvbxetoKfuI1PaHAPBC/SeHGGYifIuqZA4+RdXM+fRevQLDlf
	 /WkLnHg8DZJGVQ9z55ejhub4HA3KVMebRHnWkpu6EqfxxdqusRqgjZ+7N8IiMsNdCt070
	 yN3naSwCo030KT4YAyPqMEh65EIdKMDsgPKkkHVU5NSPKEGWBZibDYFaHBD5spQsxNvrw
	 bIJpVcnD8ptfEXCM8K/hpXUFcLawdRPDZ4f0cXSC4eENfoaszdD0UkA2qRWxY0CRing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+2kznz7;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFFE606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 03:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FFFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+2kznz7
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-745497ac8fcso250178137.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958160; x=1797562960; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1dNQuokIacfxGi6pFgTxav36FMQm13bv+2v1kUf+w4=;
        b=k+2kznz7M8fYLrAjougtO8LzyQmh1o95ZT9mawiYkawuEaasueg9epEk20J6f0+Sut
         DD+/Qo8TzhSDNtkzlVvL6CtZha2d5KAnXjc86DZynnylG2H0bqXBElbfqyqkzsCvdDs6
         w4xZYEoCrleLtkM0rf2aj/yRpAbkO9zg4qpwSRxikFKIYbZwOAQcXhqRtZ2a9XGafQL+
         aP3jSMX2LKXDEiLEVCwsvOd4jv9hKWdWq68zaAJiwH4WhUzvYyGmJTPYju2UBD751ksC
         U8wiol/QGakkS61otaNy2DVrFqxgDznRyjrxZ8TWwe2FyEr8GyTErqLroYygbxCglcj/
         8h4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958160; x=1797562960;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1dNQuokIacfxGi6pFgTxav36FMQm13bv+2v1kUf+w4=;
        b=dSzRPIR3XMBwvQC0gKcBMnKDJNJE8oXeyrmmFfzR+ZyhIv+OkECi9KoABmoaq16g6k
         eSuU8LpnDjKqA7I5Z0SVAcOnxsvHKmmpN6CqGTc9eMBtBVae2dJGXUQ2whbkak1Rb4Kq
         tAEgzJYQzj0pnbaA0v7yHtVHx1dGm5kINxgeasbMM9aERobrOZ8O3YFrCrCFnVSaw5mq
         fsxboPw6USOsIDN0JQtic//ik8DcTnIbTmQ+02TFiq3DYjM6S7U/Y4BMn+i8T1IU2U2m
         Ck2/zbu27o5gzKaiCStCHyJcLtLmoNcg/dX1D2VgOQXApwI2plMQuTnXKsIpjbkx6t3b
         Oxrg==
X-Forwarded-Encrypted: i=1; AL+hErGJ0D5Bs2NqwXLV3ZVCnhean4koUgfDzhzkPgc7WTEG0qzXEyXiJj6qUHiDscDPBU1HjMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQfHLo1o+VM46G1AA+nO8dAlQqaK5wqC6EA9nFgNf8YPB3Y7/H
	eJLZEM/SJePsIj3EHSn7R5MjYIxYXxG/tZRrXBKaZd2Sd4KafsMih7w3
X-Gm-Gg: AZFdTZeARO4blnKmUPr5m7oXdXCqA8YQ1vewrjBmS0H2mTVMpezUoplT3GGxM7CalN0
	9ef5faTD+bhuiBntYC7Ljbaz/FfsDJ8x9BVVuoJ+SHrTrI6rH3O/e7tjMpz3SpedKGkSDS7pLO3
	+zqZwZpDIvSzMM2cLgtk+o7sOdH94Cuy0UojwFtZGJc2N/787Wrm8UH7PuRB8tYdDeFtRseu/F/
	m9dPt/KCI4pa3sCPbQi91i4C0VLB0VwJmsvRFPpoHun7vM6HPsYnbllj+I0Y2vZ1Mz3NMhC7pS0
	TxHwOChH95IRrkT4j0zdmIqQ4wFRGAIx0VuF0qQamKE5HagC1LpSUeGVKF+vwpitaC3MJ4AufJs
	/CS68pCZ3t9VKWDMHOo3uu2GGQtR4nySTqtilXCR6uLliFnV0F5MrPJ4GuW74E+goWwN/lzVqoi
	mDBB+NvWMpdvZ/ntjwsKicsYAzCVtW+w8GjrX7lSXAbfUriJJLz8nuuJSX2HCDUTBECYwTqBUAg
	oCWsZ3m9Pcnj8q9HyrEA4+djn1ordannx/8uHBwInATJkczGRKyxbz5tCPtWEgyRQZgN5b89J2W
	I/FbwyTkxt3kUMlFTsZqCf++eIrPfxJiYazmbeta6zu747A/phUDUFouH6JudBhNAIVqXZgNaxG
	6iiaTAFWYY0GWZ2Hvq21yqqFhozNEisZRKQ==
X-Received: by 2002:a05:6102:d87:b0:7da:fe98:2139 with SMTP id ada2fe7eead31-7db73388db8mr961522137.30.1796958159762;
        Thu, 10 Dec 2026 19:02:39 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm497872137.10.2026.12.10.19.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:02:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:02:35 -0800
Message-Id: <DNHKI4BP1QAG.1MJ77BKQZ61LW@gmail.com>
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Viktor Malik" <vmalik@redhat.com>, "Valentin Schneider"
 <vschneid@redhat.com>, "Dave Hansen" <dave.hansen@intel.com>,
 <bpf@vger.kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Thomas Gleixner" <tglx@kernel.org>, "Borislav Petkov" <bp@alien8.de>,
 "Peter Zijlstra" <peterz@infradead.org>, "Josh Poimboeuf"
 <jpoimboe@kernel.org>, "Pawan Gupta" <pawan.kumar.gupta@linux.intel.com>,
 "Ingo Molnar" <mingo@redhat.com>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
 <hpa@zytor.com>, "Tomas Glozar" <tglozar@redhat.com>, "Greg KH"
 <gregkh@kernel.org>
In-Reply-To: <36f9fc67-dd79-413f-b9e9-aa48ed788aa7@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com> <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb> <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com> <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb> <DNC7DS9HOMRB.2BZDDXJNMKFT2@gmail.com> <36f9fc67-dd79-413f-b9e9-aa48ed788aa7@redhat.com>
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

On Mon, Dec 07, 2026 at 06:08 AM Viktor Malik <vmalik@redhat.com> wrote:
> To properly close that, we'd need to write to x86_cbpf_ran after *any*
> BPF program execution (i.e. my original patch, just limited to nohz_full
> CPUs).
>
> Alternatively, we could directly flush IBPB on nohz_full CPUs after any
> BPF program execution and do the pre-allocation flush on HK CPUs only.

No. I understand that security people are breathing down your neck,
but penalizing bpf is no go.

Give cBPF their own packs or whatever. eBPF has to stay as-is.
