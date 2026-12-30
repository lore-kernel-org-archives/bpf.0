Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590866;
	b=4rw7Yrle64BXsOhrHPkB8jc+gf3x/3bKQ+zewxlYaqEKXPK9TswX04vH06wl9/XRdHXw
	 QHNRQ8HS+44H3lqv/4LZqTtjkJahOJYTcbTqqkKqCkSJT19XfFW+aLmumK9jjCYFwhL4V
	 CIV7Rz3qKnuJksuyUkrZ/wQ0AuaMAF6ybprbflKgXETbdcSI/mI7B10SYX3NyRegz4HjF
	 ogFozGseBhqUiR9uih9fRVPJOHBbSPrkCorOBGgmOXNwFZpfJOhXKiZfb/PClt1t0iX/s
	 LnZA+dCnORHSL/apR4w7s5z0/Ix2p1tncPIzgP3b76XXJoaCrMlbEBdUovVo2+qLVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
	b=4PhDbntFAW595c32/FWxHq0GXTuzRyXL8Khfhf3bg98y/Arc8s3Yi4+HUlSrh7gfugXD
	 UYCM0YjP+RPek0wtqSGqe0aRKNvrWgkMDyrot0tgxeglU6knImaZZPHR4b58jHHrgw7+d
	 avDOqBeffp5I6e2JSI+HzNVOawlcYxIsMfz0xmkud0W4U2OwCAF91864SfL1eDrsxYO15
	 ZaWwryg3mSH6rQG7r4vE+c91GLtEh8PrH8h/7hk1OgUEnQ+Tw+UTfuc5o0CD/yDrMlbTw
	 qsRAzBnbS2RXYfXzpS/Zl76b96H6SyObURGc8tuPT+IZqYFzhW2kz5XrS2pfaYVxIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9JkIU0V;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1023606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9JkIU0V
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db1ef651e3so3495859137.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798590865; x=1799195665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
        b=c9JkIU0VxjGuc/Te3tR4JgIv/7eLBSa6dGVWdRUgw20uid/J5GaEgqV90lrNKYs7D4
         pfqp0FrFBM+Xh2jrgepPTiIs5DfoI7EB8xbB09mWHtesRHPwe3m7mvinQaauR5VQ8R0T
         RH2wlN5Hw7A+0HFIGq4Yg/Tg2aR+qbvUste2PujqsGkuyIHVcGhRyx7D0ObMFd+G62dG
         D/iClIRoVrSD+4OoYUC7Ja9lWj0SqGDte84k9Qa6nehtObVhs8zKqV642NyppyjP/Fe6
         UofK0LHr32kaXE01Oin1WSsKbPdkebYeDuIthW1RXq60NPWuvXMzUPUDSAGi78oVHdbH
         jikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590865; x=1799195665;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U71AJ86xeQHC3G7ejqbH80gLFUNlFKxIFhk0KGKoEKM=;
        b=EyFgGWvCpdy0cps35txIRdXRFrClf9ZuGV6DPfD5upW0y/n+bV5zHypRkCW8eNqgy7
         ASuLitqkO2oMisY9JQZBBCYFQpJoPo4hPigERyoCXmcgrGh48tVmSQ6rrStonO9LXz4x
         kcKFwv9JM/k4ytAnPIeMB6f4F+HRCOvXbOGuXtvelkPhpa3xBD4nc650GxXMuWs5KtOJ
         h//o0IV0p18xKqS2NquhwUO/mnAubWy7H09jYbdzPbhzCwpneR9tYm3UN9UcAhUHkmip
         jo1R4xl+4Dso2tNXtHYpPZ42RpWbI7pDeMapXJuQcFAC661WlC+LYSgcZa6YAAPs66tx
         dZbw==
X-Gm-Message-State: AB4q+uFQCKnG6JgWFm/MQj4Jqeh1C/7hlw4vMwBrjp8jf3E1IWAreHpL
	JHsMzu4/iwNO0IC9Dwf6GPpFyRIpN/GbCC3Yt49qwd11B0jlMIFUB6xA59TQxA==
X-Gm-Gg: AZFdTZea1hqV2l4q+2ArKP8NLB3GOj8l6v0Ys8lXJw31d61zE8uRS28/dAHoml+WO51
	/lxqdNxzGCv9aBDTMI7FNG9gjZ9GR+llmAjkyW16dJPfOrByLjPk0QzUO0aEgmuguMGzJH7fqSy
	qOKfFcyOTzY5Nj2MBcHPZtaEdX4GO/lvbXAd8Q+Ia2BtvQo8rwgJ0uXm23mM8LYLq8mw86TuItV
	GzbXNUQk96DH1EphuZTFTrXZeHlQTvxS/paVhAppkSk7m2JBCej/XaW+e8gx6qRnuHx8kmDlgsl
	zGCJNmnW/WtVFCW5Wdx6iBT2y0c0k1Ig8j+ZlUhXQdMxMU0B6FGQp9jWdqnuKrClnmkEAl80nOD
	LqaiTDgLCkYElks4tn6nKSwJfOMu5WWRjOgxqpXxtVKeBBwyeqB1WUjTcIfk7z6vQRYjxUepBPB
	m9OGGIo5URIlNxutikw/qNF/jckV/BghiOb4MFv7NKU+ryeChcHng250Oi57AdcHjcEAcqzOkfq
	QBIslmQuzDEtahdeNHmB6sFdAANW9tI6tt6iVHCs49ij2JLoCjscRPOi+6XG1WhpddefX11Dfmy
	ThX/yMU1JzmIcXXGTp9X2o7dQUecfysX2TXiw+Lsz+k8dhuEuoYvLYhQq1fP78YmOF9Hf4fFTMn
	a5zI2GxBTAQa8fDCbgDNqsXWeZXKo36NnJUBccrl+jP9fYmP9ErTMw7l/XvL13TYFjU3zI7UwUw
	==
X-Received: by 2002:a05:6102:5123:b0:7dd:7b87:214a with SMTP id ada2fe7eead31-7ddbffd9429mr8627426137.9.1798590864663;
        Tue, 29 Dec 2026 16:34:24 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35909bb7asm8884282241.0.2026.12.29.16.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:34:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 16:34:19 -0800
Message-Id: <DNXN8YBBR1ZG.70LB3FECZ2C5@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Utku Erol" <utkuerol71@gmail.com>, "Steffen Klassert"
 <steffen.klassert@secunet.com>, "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Daniel Borkmann" <daniel@iogearbox.net>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in
 bpf_xdp_get_xfrm_state()
In-Reply-To: <20261230001716.1777119-1-utkuerol71@gmail.com>
References: <20261229233225.1738174-1-utkuerol71@gmail.com> <20261230001716.1777119-1-utkuerol71@gmail.com>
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

On Tue, Dec 29, 2026 at 04:17 PM Utku Erol <utkuerol71@gmail.com> wrote:
> An XDP program calls bpf_xdp_get_xfrm_state() with the opts argument
> pointing at the value of a BPF_F_MMAPABLE array map. User space mmaps that
> value and, from a couple of threads, flips opts->netns_id between -1 and 0
> while the program is driven in a loop with BPF_PROG_TEST_RUN. The loader

Utku,

you've been spamming the list with patches that you don't understand.
I rejected them all. Pls don't send any more.
All goes to /dev/null.
