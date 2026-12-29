Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571460;
	b=ytjGwkkBNqkcrqO2pD+30ojthGeqgiNsHrF0E9qB//oeG/bgSVWeqjmHRyYt156y4jl5
	 kWJX8Bo/j7ew4xoaWsxHRh9lOhiQh5gK2gOy44n9qaIZT2RRbWAGebYXWeKvU7b7bvY7P
	 1eN0Rn9YsNA+fg/bYs9CBXF0sk75UJ98VnAkqI1yUtBkg7YN/VIL9Njv5ZS4dvsiPnidA
	 OhzMIDrdfWwg1OKLuCneCK32/LBglWcfUp82ek/axYEMcUx+hpyV5HrSy2JyQUSCGfQfM
	 k9u/TEbyWgL5ajLgN26JHthFXgauqSMX04f+MLqcXRYnseee7h5VL9cTUiw4HWrPVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
	b=c/cD09zGYnyRiN0itIV+dvAEDLYNVsP/POXuk2lTfSkgP9Wqk0T80ph6HSauQyuWcxsb
	 hE0JITtw95FGJhHqo8CMmF3Bd8vd3/K4jXn8yPxy6EPrcevcd+pQ2AH4Az6U2Zd4vGG8Y
	 S2aAnHCO5hHLzjdJtf2nAJEGeY4MeMhypaUvHeSYcKJFhXVVBu6Kkf5zpvWx6N0tVOLQx
	 e63SK7bOIzprU3/E8DYN9lCPMaylLw/D/AKgBgMHZ/wZ49OXULVHT3Dx0R8ZF7r3Wq6b+
	 UkbfmTk+T9hmsH2mCE7798K0H6BEBfG5Apsyw/QsA2AH8kUofw2wQ6+CegB/IcbfUtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItC1Tdn0;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1FF606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItC1Tdn0
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso3176343a91.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 11:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571460; x=1799176260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
        b=ItC1Tdn0EzV0MGbFn1dxSlCt+BLuM4BjBI/8BSITu7OLLVFarEFChwjUufxXe5QRGA
         0hoLagLe08+ib78waHhV0D+jRBdX7zcspxpxCv/JJfNEm9kirwA2fCVQSQnvzfYBo8gp
         6f0Eq3KCT4exroBa+SdBQvFm7NgAKh8EalBnz9dlw9AnfLUkIIAf/t0IYbfHqyVkcr2I
         YKTS9Y8s0HgNbJDED3WwXDi3ZNOtnDRonJi/Wvfsx6ZaG16LYL0dGoPVawde0awBceQi
         5VmR+60TfqmrENtAqdL9YfdRlenDJ8nTpaDudLW/Tq6iFrx+6l3jcfjoo6XEaG6XF7cd
         e3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571460; x=1799176260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhorRGkG5nORXGhygGGyS7N+oIg/Rjrgzo7DYyqqFH8=;
        b=0BcphvPLwMsM0LOdc/fWx63QsHuL7YYCDwtZT4JOStFTxIgETok2SsKJoefX4gARX8
         028esgLoYrabqAh0mcz0Txwo2oiKTcGDn4b+l0rz1iHOZeS5RyC6+GojL/1m7+ZlnAHF
         /cHXLwHzw9gzCLRo9lttqlf7Rwo0H7PY3Ow2mQwuSdU2DiWxzxuggl1+WagbP+y+mZDQ
         8k5p2EkH2i/PxRNhskUEKb8KrTr3nBX1yArrVGIJf8R+ykGmSoe5LrrFwzTfEx2BMvgs
         mlmKBL8MIWhK4HAXUtvYfq2qkVYD9cZnCBaqrE1cFn+0/3TOdZOTF4MwNvSGMD+Rsn1i
         co7A==
X-Forwarded-Encrypted: i=1; AL+hErEtdO41+UtRTpNFN00inoFnFU0h/5k6O4H4MCxxctTcw0utjFJ7Tn1VCRGlM4u74SOjrNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0avaVvs0GJ8Qquf/49BSML+haHJxO+zXtcO2y90yBuZJ67BjU
	JlrIUmm4FZh5BOROMCsRTXiM4S99RAvzkczc1jswScVyUHz6PGqM6+8V
X-Gm-Gg: AZFdTZeocxrCavGT2+SrFFVp8vRtGm+VKZLuZx9oGV5udJKvm7eZ0fIEkP66f0LL3Mp
	kj3l667+pJ0Pam/wId0DaiJKKA4MvKW8sTOM4/s7Qzxng+/2F4l1k31vvPOdIVNfCvsnRhaFxOo
	ULemdp7yI0PCXSBDEgxu0Jy0oQX+1Twbw+22vj3GN9bOapg97aYAZZffetaKfvDvafcHbezurdL
	HeyubNwT/yJSRCTdUKJym2kiuKu/vKqRKdCY3kI812bc0dA1WthvD5Z4EnSGbkK+4QuhRogTQRA
	6k/XYjPmJkXNLdQ7hfFWIefN4n65QiaIO7U9GFkzAKFpiq5ZV5XwZVzIqPIn66OwEPc4hCUdsMM
	wcMOBXLLIipjKCRWFfS2GYAMJfYYAhNjXWuzgFg9dESvOvR1/0K1ACBEFacQwUC8oFbBFElgmxG
	apfBo01wnVkTnr0KTAH2QH2Q3rQp8SKBL30vVSYWQ7ve4M7SLgH5L05wKHFzbu6dNcBdsdhRejt
	Cg6hP+nYf6Q639yrmiH2bEbwmRsgyIgm5ZGB0ZedJI+gpLlOaZ0Vj7xPCush3n5M4uHU48ZxnX3
	e17ODscOWSkJB3jf4J2SoLMqHOdT86P/1aqy5IB4uKhoY1V40+Un8gnyNw2KADC6
X-Received: by 2002:a17:90a:da8c:b0:3bc:5223:e97e with SMTP id 98e67ed59e1d1-3bc5223eb62mr7993503a91.43.1798571459658;
        Tue, 29 Dec 2026 11:10:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm31892802a91.2.2026.12.29.11.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:10:59 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Wed, 30 Dec 2026 04:10:51 +0900
Message-ID: <20261229191051.1081-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
References: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/29, Stanislav Fomichev wrote:
> can we have a new destructor co cover that?
>
> xsk_destruct_skb_tx_stamp() {
> 	xsk_skb_complete_tx_timestamp
> 	xsk_destruct_skb
> }
>
> And then conditionally set it in xsk_skb_init_misc and that's it, no?

Yes, that works, and it is a lot smaller. Thanks. struct xsk_addrs stays as
it is and no bit is needed.

I would like to keep one small check from v2. destructor_arg loses the
lowest bit of an odd address, so the destructor would write the timestamp
one byte too low. Today it goes to the right place. In v3,
xsk_skb_destructor_set_addr() stores an odd address in struct xsk_addrs, as
on 32-bit. That is one more condition. If you prefer it without that, I'll
drop it.

I'll send v3 when 24 hours have passed since v2.

This reply was written with the help of an AI assistant (Claude).

Thanks,
Minjun
