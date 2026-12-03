Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261880;
	b=vr5AIDEMelB6cIrnNpmgzhoup1DT+GUgv9WB/IzEAjOKl+/wL0i3JMOlcAjA/vzaAF/f
	 dX4LUnF1DeANbJwsYx11L3kT3McNP6v+tlAJhQFG4MtZsf6khYY0g0D5OUpM8dqpEVD1A
	 FSJO4tuWQQCUZV80OVgZ7QLDlPYCICo6ivtOy/nLBAiz5HTciQXVKQ3HmKqOjEOW3ovb8
	 BSJxrIXQntWV6TGpdmJFIx1hE94QsqY7qjGQEyt+qjVItYlheqpI0HDHF6Fh5ZtsTHwl8
	 go9vPHRlJOLaEvpMJAcav0q3G6HtiCqRoIy3hnlO8ZP8tiMa/xbQuVAFnFHOM8He8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
	b=1cHovasNKNREPKijUyiJ9Y469uANVpTTwcn/WPEEIpzVEVrSpas7SA7saJiQXy+gu8WQ
	 pSrYOINexWS9KBUHSlQ/UGXxW3PtKi5HRX71TCR87nxkufnnhZu+JMrgRbR2qCLxpLEMG
	 Pdy0xoqyj23/nE+6UrlzabeiVCX/cTnHjlI2mP/r9a/FkifnYi28LiCqrpqS4a0V9f5Z7
	 o+fA9/+a5E3wnh0hc5yF7E5g0yjhzxCSwuuLZs7CF61rHLgM9gwl0G+7z+eQAZsMbRvcg
	 paBUlw+48tdoRAQXQqSF0f1UcScj78BmaEoYZgPyaQbv+XxsCFTvEQ46XK7BSotvvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9n+WA3U;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B134606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B134606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9n+WA3U
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6160936b3a.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261879; x=1796866679; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
        b=L9n+WA3U+mCDaomtTzvKnGuw4CtYJDLHDlY0A4Iqp6v+E0MaTbD4C3iq57SFOo+Nkr
         C6YVKd1rxs+KH/ouGjixFY2SnqyJcKsbVlIdCoyx4oOxXqZPXVviFJe3ZOw4jDb5JEmJ
         fChecvFMXiK57Vfc5uLcISueMELOdFVRfaaYaiXAdC2POU00prqci92bS8xXmUJl8cWA
         DFv4I6jmEP87ahoD5S8RVQa3ghXAKWAyWjbOUvoKsuVUgB1Np4aw/r8nOPiYy7leFV8Q
         Qw6fUoIVnTRp6M8H9ghqcsy7g2GnUpo9u9jyFIC987om8fiM1X9SNSVeD6IiK+UEYTnR
         lkWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261879; x=1796866679;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
        b=00Nw9d2DRAFTLE03e4xhh9gTh4qWzSIuF9HlIg4CX6NhLJxSg7RgJMKgYCgWfKqHA8
         M8aUwUhtfBCzWh35hb090+/3SbOZxE2OmadWC4kYjU8saf9XJ3Pcx2g6UOW3S510BERJ
         M/Xj0hEFUFbyL4f6LZTh4UWI0nvQi6Mkw+GIxi/J/vMAUaBrYPRJzPTgaqFVUmln96+0
         oITch/u+F/TKBxHcD/5l9QZTTeGRojlXDQ57qO4vIcDOgeCnMAVwnoeB7r6yDd6ijU3T
         rRGEVDJWOCGH7UQobe8LU8fVh0mxsTQ00gOr7ghtf/VbWCmOFOxKYRZZVHMICvNlPb/R
         CxVA==
X-Forwarded-Encrypted: i=1; AL+hErGfXcD+lpnCLe1mZQ5Xp/xvalhn7L/iMNrH8j461n/xgvyZr/6nm7lQHdkDnR3jG3DYtMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xOnNebyKqow3gAS2LzUqV1v4IZdaVTQ4s0P30znyEfakUFAmR
	qQcLqHM1fQgXtzAGDb8rTsp1RIDaYlZsuRDdzvOudVQnO5EaP/JXLHNi
X-Gm-Gg: AZFdTZcPfdS/dUJRb2QI7NR8c3Iuwxca5AVXYU2lmdbCtZV3JZhQDZZhGjMNHov6/aZ
	xfwSze1YGoyTAcL03folgupoBi9VQTWIn/VJdXUQd9w+poGFRFxyWe3t1ZaZtSB6QQpp/yOsOEI
	cF0lMLt1eooMuNmPs47TDncMYneqSMWKSGxPNd2lCBmoArDZ/eR6qCgZxVXHFENyPH1Z3GpiAVW
	HnR8TvAz1dxs1t66GPW5n04ePtqAKgTqEE5bH2OU6BkQkPcv7/fROiRGCdtJ9AFqGkQC7m674iY
	FHvZm7QKCZIna6ypqKLg2fQDzHuY1KTSSJj+66Fu0uD6BASFA3zQRHok98V1oywM5/lV8fK2KFi
	puR05X1HJnEgC3Zlo6AYJXknWiYXNPtcJ1q1iuAiLJGVj4WNeENwRcAwLUqETGRD/eyIasmnNFp
	oeR90sfSpodK4hNDG1+VaS/tPCJ6x4W2qR+EN29McFa29nyTFRgijefLCsj4qJfigxwcqa1zxLY
	Ueayuu1kIWFb2eb2NQb2ldxArVxE3j0qBmc1nCQWd1DEvvYJzAiEtuJke+jqyQpgx/6djcC5ksS
	aIXozvtMB7kX3L8OGak/UHlTYEhsN62Bc0QAsFvnhYuYShAAzKauD7mtaR11GXCkuhJHAM0dXHU
	OYRMIhbcSfbTaSy4RvGmXYnc3Skj+yZskD+IuOGXH5w6s0YqXI8+aEbU=
X-Received: by 2002:a05:6a00:1707:b0:8a0:4807:456b with SMTP id d2e1a72fcca58-8c87ca52038mr36786940b3a.37.1796261878796;
        Wed, 02 Dec 2026 17:37:58 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm22320299b3a.30.2026.12.02.17.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:37:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:37:57 +0000
Message-Id: <DNAPOYTT6B0G.2RZJJ80T3HFKU@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
In-Reply-To: <04caf16b-1f9f-4952-a0d8-889d848fe930@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com> <DN8A36W906WG.1BTUYRC2FIIR@gmail.com> <04caf16b-1f9f-4952-a0d8-889d848fe930@gmail.com>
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

On Wed, Dec 02, 2026 at 12:16 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> One more thing: currently prefetches are removed by clang on
> x86-64. There is a kernel patch to fix it: [0] and I opened LLVM PR [1]
>
> 0: https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/
> 1: https://github.com/llvm/llvm-project/pull/248194

ouch. thanks for llvm fix. Let's keep prefetchw() in inline asm for now.
