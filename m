Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023917;
	b=36L/jz5wN2ppz9GwJiRnExunx83UH3TiQkDObYaCGGhJVxPSttQJxTm94XJR9OPpCreV
	 KdQsrZDduRqjeFaYo7UaOGj5GBQczvq7cKnXSNhFx8Mf09JfOk/TuM8StsyqS9R8sjsb2
	 3aBhEumUYsNloMAhXcyIhZ0MfXzwtfmJ0c+O5ytD5z+Ud7kXAc9ZZCXBUt2y5yce9lJ/t
	 8keWMsvZp7wLxy4vsYyKIgCfAjcuvGLnrLQ7nh18Mst3/y5xkhYSu5wQa9AfSU+lwTotm
	 0Lj7k6Q6Dn0FK2PXtidElT8JivVtQeCjh8gFbooWUVaHLVNN7zA28H78fg2CNSP5IFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
	b=LwbdjLiiEvUrrWV41ay23d+3BtJdXzWeaN3KeX+6Wgy5Skg7loktA756v2ajL+K2fpDT
	 2QmmWWt0VX+eEX0NyZaasqtS/TDXlVR7+HGIzwqzJ4RsSs119j0WwTCUliDN6SwenG69j
	 c3uh1xxH7sV6rjzvhC2osxZJHZtoZ9aI5YwBwQ4hMT/YayREa5kqm7afHB0F3KeVuDu86
	 MNbB8hSAp5gocM59uRb4LF612nBRmJWyPi/7Gz0Sw+gmCbWv8s3BInaarOGn4qP6Alqqo
	 eJ/2AxDSt/32zwsGVU20VsgRrNiR8nvBwxHlwC4MgcyBOKA0UbXET+FYWfjaTafOAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEZu0TUf;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D8A606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEZu0TUf
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso887017a91.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023916; x=1797628716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
        b=qEZu0TUfzn3rURTok/TLPC5a+J7UPM5iygoW4WsMjIwkmErhSf6NJM+13mkg5+z/KV
         s4EFzhW69rC1vPAypGN6zxLOfIy2C6cJG9ByXN40KtDd05EaAlJmySgzNRr8h3+mSV73
         Z2tIpCMPHYfcOpDrojH8S2Kv2wwzlpob56KzoWbmPePohhkO2Xhjs7fvTBdrYUn0tVSg
         xW76EzXhMjZfD3paAWNngSnvQOKb1jlu2u5VNoR3ok8DVwoonnWFXybwwpt398Zy6Og6
         AORVhWPxj1ImGmOF/lvqE9gu548L4Quk6TS2kgSUNntpAryQ9xvnWeLAksQfIutF7/bT
         1zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023916; x=1797628716;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
        b=ECX+SFkdRQ/VTQFBDrdow55di7w40qUsoBBsddBZgfw7yJG1lkqSTvHr6kPAtRxV3e
         xMdiiS2Nqe1PPosonh0S8yI7Kq7IjzhNzC6WHSAJnyld88Tajq/cQTB6ISoI4qSGUmKF
         WIRtv7pMafyIxPI8taLygL2LL+oZPjgJAvdOMRZzwYKQxv4AtJ0m5q+f5QaS/Anj0Re8
         pW0wvYYJkoO3O/viajVyXKDVOpUmw47S/oi7ZO4noAzSTh4Q0mVQr/9nM46k07nrh6ee
         SRUFhNttv3Xu/bL2RsK1bab1JaD4YFOz2fDJZBr2pXoFXE8hPmT/+IxGFcc/D6fM8fPn
         V3uw==
X-Forwarded-Encrypted: i=1; AL+hErHWmeoyH0PxbURzBYyjmhYirquG15P2xXYfJ9vuBLmJbPuXmh4b7qbPo+P5SXcnrPHJ6Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb6YcmlFd3Oxn00Zig2LRXmR4rNUjC06lSauaU2jIAPHiL+nFK
	923B7O9h3al4mCljaALr6JbvrX0H9/Vx1hUdsNr+WD/3c8zgpBckiBtBaf+jlL+jFoM=
X-Gm-Gg: AZFdTZfbRzb2Sn3xKif5/p7xco+KIcYJrng0xiQz4gRj7bjeUaovOKkzGkRD0RuI5tN
	Df9NzfgkUxXMncU8nuOmNvl5FrRqXrdg7W0raML0XVPpdTVAMVtDz2YMKNq7YuhlP/QJku1JZUA
	Q54l+2KHiN+onDa46iWDcADxcQplNqY1EIuAoaBlgJTDjqFcb9A51cstxHc1GuHoCcTjbjEyuF/
	quhQT1Y8SIexkb80yYuECEQ7Q6vnWYisVdvZAOv2PO2BpYdY9pFH0BA0EjhnOlJNUjxDPlTah0S
	Uin6SlLYeXUOv64gTeDdizTRhLMeaHG+Ivy1AIng8pl39EUJmoaNORT6VcD19QT9tycpa9Gmdd7
	7vLGfcPhSFD6ZYHUvwg6/T5yid8jzZlmq3t1Qsw85EWrzjzd2CaUVYxrxvcU6CgAnihsRZY/N+k
	Xw30v1MZykbB+dHyXX1GTgd3lHihmR3KB2mtZtJDMf83kKpSnogT2EY8vkEjZ4WO6kyAMxNqu9x
	AgNoG1mdLmc+piI5wlRUEsH7Af66HUj0x0zTjuqhY1R1ERi/fl1N6pulseC86lFN2YMqmMMfl8n
	hrgMgeBVVZ0OPZMPsFYDJjPOZSCDTAWkisCTej3Ljtp5pHFgRxcB3XgX5sIpxrvcWQX2bhAGsdd
	hixF0W9fcTNovT39USu9rWxags0h96NQbyum9Oqv6IvPEZdx/
X-Received: by 2002:a17:90a:d88c:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b8ba834872mr3462671a91.57.1797023916120;
        Fri, 11 Dec 2026 13:18:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm1724737a91.11.2026.12.11.13.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:18:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tuan Phong <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261210033010.11201-1-phongforwork06@gmail.com>
References: <20261210033010.11201-1-phongforwork06@gmail.com>
Subject: Re: [PATCH liburing] test: add io_uring struct_ops BPF_F_LINK link
 ownership test
Message-Id: <179702391446.372865.8700474304839719868.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:18:34 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 22:30:10 -0500, Tuan Phong wrote:
> A BPF_F_LINK io_uring struct_ops map stores a numeric ring_fd that the
> kernel re-resolves with fget() on every registration. A ring installed
> through one link can be destroyed, the same fd number reused for a second
> ring installed through a second link on the same map, and then closing the
> first, now stale, link tore down the second ring's registration, because
> the kernel unregister path ejected whatever the map pointed at rather than
> the registration the detached link had made.
> 
> [...]

Applied, thanks!

[1/1] test: add io_uring struct_ops BPF_F_LINK link ownership test
      commit: 02b642b87f71313ca23b79fe0a55f3c2b52ae2f4

Best regards,
-- 
Jens Axboe



