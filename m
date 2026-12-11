Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964307;
	b=HOF+thoSeGDxEft2iosM1IBCh9QNHiXXWDOb1rFNT95OWvfJGeWJDbh671KNufWd89Ws
	 1kf1wxySPHeBCMIbqXolENmCDf9JkmK5FCJtO7s+qQek/EgoZpNhdNpzoXArqPE5B+f6O
	 7EdUlIF+eSTVBu94Fg6cXEE80bxTaE4Vt16HzDAOklqderjw2g1ZX1Ks1PaQNayR1tAVc
	 +pR+ZgCxg4SUSCZCI1rZc99R9GBH9VSS/Fr37gOL+182QKmzRnjn3Fe9brQD5nNEA1dXJ
	 SY4w0HpI8JiI7TnKWSxJlj8CYbhkv6QCk4FZuvCYbdcuBuksl/41bukNLpARPTWNjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
	b=rdwl+hrO3VKuPhFK1Cy/XfhdguxhNlieO3BhFXp5LUWUnKetmbeHr6fJqBEz26FxPBkF
	 jzkq9HxP+uTj132KuzmCyd7qXzm41u7vSZX7sEA+QaAZh884wqUrbspgeNLgql8LurK+B
	 MLzoUnivXDvkmrFodIpInUJPRsokEkZi+32gJy3HmSA+TBz10oEluHmXOmdoPGkCCxxkj
	 knGiZ+QbmXo61ziyvugPpztFwUZDunoA4GcwNJi3AnZeF1N9ohPn788LfIZicPTQ3uElP
	 Op/s90VT4Zo8Thf5KXA4VHYJxs53LAhA7SLqGAqb3wXa8n+a69ukBsjpjkJqkTnbAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16915606A32E
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16915606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so335974a91.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964306; x=1797569106; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=kXqtMjBGFQqxfzVmLel/SJsmPXRWCLwA8gPukHFUef9z7FI/VQ2falWFp+LOV9why8
         6lYU+AmdO9h9qfal8V9OIH1/Lu2gMHiRbxSF4MrT6IAYsERUx0IuWrnOK0eWqs5lrTWu
         0jnx2sBv3dFKi0kK8jHV5spdzC2C6wsAs6JA/R2Z+7/67KXR0BEt1QbIriKffNIdkNvs
         SEdQQG6jc9cX+5kpVX86Cxe3B16eK5adFW4Jn4Pw/e6DQU4VOujC7SrFGq84BnNxRVaY
         b8fOzJLRPSEpS1MUprDwbUCmV6a7vJi1o8W2gwZw/RM0HrW225EHoCqdKTCO6WNZjmI6
         p8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964306; x=1797569106;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=ui9yVyX4qkfo5i0n50CR7Z964NECdXkHWSlnKEZ/h5WqANve8QFUu8PRUEOZC2X3V9
         n4w1oVrnemrS105dem/tzZMYAW0r/jZN0LNzx0/nvLT1WI0MQBjdNEAx/1Hne+zdPCfH
         RKrw93ov6oCVNPwpNzfqpA3klQNxnwjVJHcrH8Lh/LpOcOLN4Cf5v9Lah7tGiFrpUVRS
         IY68psWf8rDZBK2dkL9PwxUqMKNuZUUjnpSxC2IciTfwNRazMyvpOEQ/bgkYERUXYaHp
         BFKta5smgipHv6jOyCBCmpGf4dJjNUhCWUstqOHN4vJdR50niGcCunRuoK0sBhbhFgLU
         qKwA==
X-Forwarded-Encrypted: i=1; AL+hErFSwVS2ictn3AdNfytyUg9heyuJ57NZha5vzAi/DSnUSrcSgyXKP3UQj4hvgEhfSUC6DT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyHbtZZflYIS0QY6EVuVakJ082x7V+5f8n9wcHUhUOROctlCzV
	gPzzHVDYOdeAu4x63O7BJD87IDguZTsgQ//ixtz5XqrZ21IC6hamatya
X-Gm-Gg: AZFdTZfr5pODu9XvJ8Zo+I0ewhxgIJoZdnMm/m79KZpq8RWV9O/saNMX1DjdRZAZ2Mz
	a/Ua9++aGIt37wSYMP8+PrupP3jLC3trSToAAIDZaxjZXsaMRQE7qleLWkB3XFZkDWNkl+PpOqr
	JtxhBFKsQIB7xc4AxmOgnkKBlpE8K+kn3UEV65IrVXW+v/9VMMEIxuLLvfLRU8WXQcQT2xOk+7J
	99/KumaTEXtnimf/5s9kf+Ajw3i/3W2Ps9nsvZToPYdJk7NLvZo/CsdIuine59Lt6+eC2kDGGce
	pFaIdgKE/O65sua0EcoduIyYBPVpOUtSflHT4WbcDPF7Ifw/6ALaLT+t2RNW1sqA4qzqFvnen21
	KF6vWyiXCd+voIVPF6nSEmWW92+7BxWjG1d4gJK2Q+nQGSdtq2vm3FEzTp7wJ9LeJvY0UfWJsR0
	8stk8bmmEAgjhld2HNJ33j8vsTPc9BDQ1Cgp2DAellb9GXL6ESpyniTt+bKpTWfFZ8dxmXPlrbh
	n45zOClr701U9vNXT1SS7VIZZcz/vzHjQKWNop/4i6IxP5p6ZMy5vBbprDgTqOyhcktZxoWStL1
	hnODI39EQQpkhFdbRjWQRpdDhVBd43GQlHdV2XbEtQsIJFvWQEeM8eEvhsKbc83ue9qMWdRbJG2
	U+v2m4WHgr99Nh7o/o+nap2NKRukwfGOLZA==
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr273154a91.29.1796964306431;
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1322958a91.9.2026.12.10.20.45.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 04:45:05 +0000
Message-Id: <DNHMOLKD6ALB.M4B51Z9P0V3P@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE
 relocations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Haowen Deng" <denghaowen59@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261210083724.1489-2-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com> <20261210083724.1489-2-denghaowen59@gmail.com>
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

On Thu, Dec 10, 2026 at 12:37 AM Haowen Deng <denghaowen59@gmail.com> wrote:
> Match integers before the general name check. Require equal sizes, then
> compare signedness unless either type is plain char. The kernel builds
> with -funsigned-char while BPF programs can encode plain char as signed,
> so allow two plain char types to match regardless of signedness. Keep
> signed char and unsigned char distinct from plain char.

I'm assuming Andrii will take another look and land.

overall lgtm
Acked-by: Alexei Starovoitov <ast@kernel.org>
