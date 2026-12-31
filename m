Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751641;
	b=Ms31/6hdF5YiOOaoAunXtn/onPRJpzPp2aXaRPlbn166CVoQYSu2YtL9+nEkU+sw0ZIi
	 SQk1MbsUnXPWexhK1bUNYKF4MIlz3ZN7tNM91LCC+EJG3mgIlsTg3eOPqG+p2OXLAvHAD
	 LV49kGvXydvq7iymTKzj+PFhSfXM9wpzNporapbkKJlunnSxkDkRDfizEyoWG6sQ2qWQb
	 d6OieqOMxjM8yNGr/8oOfPdcDDAPna7BNAnzJb4WbaCNwYqujj0Zym0+MTvZOt1o7n5He
	 zWi6v0vSugsUZxulrYwAULtJtjydYq3B8asoutkfOO3dFlIOpzEsci5qsFHDuaQIhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
	b=R8CgC4FMKQnDpxMmWDCQpimQLjBBbYSGk2/MMXnFVwyQMuKgTTA5IJoiPRcVuJNlPuYj
	 KZ8nUEPzQwji/HuejIfXdktI2UYKVLeW6aYKHvPneG+w3FQiEdQUfKlKWPSynMWAD1RlV
	 iFbNj2FkPljqjJXV3TlzF5T29BhBVNulySRS/r+iZgxJAFto8zovQXBWmL9rEsFXQJRZ0
	 s+ZNEYoofK0Tu3lgfUWzQygWwF226x2DnF1ZEuyKKk1VVo5lJ9NyVvPcCYQKhIKC2SuKI
	 gSEc6DFxivEclrHTiLXAritVtPvMGCrdC+f+LC9d/DJWCzv3mnZXBfaheGKcILWjHqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt4HGvBM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A891606A31F
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 21:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A891606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt4HGvBM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso59160575e9.0
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 13:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751640; cv=none;
        d=google.com; s=arc-20260327;
        b=o3vyG1KQeAZ3MLbss9ljm5/29Z+gYj4l/NqS9eueTHKP4iqLek2sK55G15WtBvf3tm
         WaUOGUkv81F68IXTRGUxBXVudKrc7nPYBdfhBgRLZJkPxLxc40Po+t5bnaYHiv7AckLh
         L+HO7xy+ITqoO41M1bTO8r0o+nI3SSbRNeJqXQSmT5kMoblqSTjwR+IDF4PCZoYlOu/9
         CCUYO7fQWZqgRNxY06FeNjagubURZrM1CHIQHY7dr7L7AsmSZMAFH+KPH1bU9L8AfnDI
         rROSVKQ1NlxMLKxlBkcBKdRBGFci6Iql8LKx3KzE1zL9qRJA0klbBUu8DNtGyzFs2JJR
         sXhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        fh=6Xeb2vzEuSFZbmdR4q2UrkF8shBFivf10PjXa5APdnk=;
        b=HkSSQsuL2cJss/YCgn7Ph/o+7F0oMnPIU9UHgPye5XGm2cb4piE86agIcS4pXifZZc
         ax2Jgwi2VW48rNYOmKGlINCt8ksJXb8sfZwV04F/VL7Um+8GUo83TXcs3URzw9lTJ7f7
         LJ9SE3feYpYuPM8nC8ban2AMrM87MDuT1DoCPCxIWjfvqkgX++eJc9Ax8lwGYR1rShqp
         /rrB/ZysvjM3TyTW5i0Uo+UghoVSfbysJu6lBXc2cZqR0luvDPfu0kqHbMpmAypq/fYq
         aOiqULiFTtEdkY1p+e4pjaw+uWPQHiiwiVbtBRVqARV4iM1LEgyugS/S4k3qzu/fW0K/
         ASRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751640; x=1799356440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=Yt4HGvBMe4G696VOIGcVeD3QwTxAQ2u9be64ZKMC1YZdv/6Qv0cT2iYwIFyPCRIWMT
         TCtitVgVjvBphK4mYn7BAwuNnbChzSRszrZUtRHRd1F+efcjn5nEsWkXxB1klC/cECuq
         rxaHay1J7BzNi6ls4IKNZ8SXhSABz3Ar9rpWVyrVQ+cUjfoAnYp6RUQ1pvcq8ZDppOTx
         gUCdHGRz0puYhSCH7MO4Qf/F+txqjfnteOfXO4HBbPLXoC9trquI7oPDyWZLhNFf6PUD
         dvRDLsNCJci1zqHJRpX/Kycya3jdCit8lOBmxmcNHeDdaqV3u5r8txOMWGYaKiBQhHuv
         kCoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751640; x=1799356440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=0qqKGjDxMMdXyFtJEu4EaRyI14yY3HXuVpmj+JoaCW7LPTC0MyIppkLGn2sFMDsGy7
         YQ2cWL5cLuOhJ/+G/Zk+wN8KErgZq51ejQknVPRYEiUT20Of7ekuSta70IUptmCbqk+c
         OqjI08tOFhoZyviIAGdSGktFgV3hw9KtO1Y3J/1oulceYm6zeybyIopXWEH8Py1MrUNe
         1E7UV4jTrIWtpit3Vww2o8rgy5W9qexzmqHd8j2WkcNAicR/jfv/ccmG8HaNoFfAbRmG
         lkQT9SSAfOjON5FEo3rxWrstLIu/Al2EgzKPh8myoXdNPMDDyxvKBHwhsfNk/K7ctoN2
         tNvQ==
X-Forwarded-Encrypted: i=1; AL+hErGFW5YG92ztRiBLO5hFIcyXkCOJEYAfqC/wMijxtOAIk2fa27P6a9oqPYPZa8+LyMqAOKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPx/6WSShoI1zlqsHRaDnZ28SSthTgxDOjiuYn32MECkt14yiv
	fzZEQf3XK7U1icbb/zWnIco3v4P75cKv9C7YUstbgB0pj+1826g0SPW/8sRk5gfnd0tSPgO4jrk
	1QdTB+8Lu7yRUm78PiN8C9z2vJ2lV9eI=
X-Gm-Gg: AZFdTZePxH0EvBH/t7E0K6b1RH3i0rW2FeXZhBg0TETlh1smwLyWVAKP7ktTh8wU3W5
	LTtC+sOytr68ZD8ql2Fk4XhImtwJdY5Jkn9uqf6zUv2RYkfYhDS9hElC1ptp0O5e7dfuV3PcPhu
	O/XGXdZZ7DbpNa5lA2mvCvCroeFG4upOTJ2xNyrqtHuA0py8jaI4L8um/x4GJGVIUcVkOezArxx
	fxlYbyerKcVudvC89aMA60mbxwC8yV4wOcEQ25DhCHGHLmP6qLl3robvBDky8Znk4ysZQbPNMgS
	dRZVyiPogonBryyXSkdGTOh35KqjcwvpKy3FU8kpe7n2/dnle4mvb/DIhlCgAWNTeLIv9KqDSaR
	A/FXxHrwTXSn9OfXgJcuyRpKNAQKuwzKEpQE0FivuN2VC12G3fpb1HzkrZd/hLnkk+671In9wAI
	x16j3d+r8t/5k=
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id
 5b1f17b1804b1-4bdcf8b1b59mr471307105e9.21.1798751639474; Thu, 31 Dec 2026
 13:13:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org> <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
In-Reply-To: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Fri, 1 Jan 2027 00:43:48 +0330
X-Gm-Features: Aa3M54rHJqKIN_QRccIT_DkitODCKmJzTGnASSTQhrQ3s-nz30-981y1ag01CA8
Message-ID: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> Feel free to take it over and finish it.
> Note that you might have to go with a simpler approach and always take a
> ref in the beginning. Also there are many special cases (e.g. GRO clearing
> skb->sk) that need to be carefully taken care of.

Thanks, I'll take it over. Get well soon.

I read your series and 7ae215d23c12. The listener ref was dropped on
purpose to keep bpf_sk_assign() off the refcount path, so always
taking a ref reverses that.
The borrow-then-own way has a lot of escapes to cover: the redirect
and netkit ones in your series, plus act_mirred ingress and egress,
the forward path, and the GRO/clone/time-wait/syncookie cases. I think
it's cleaner to just always take the ref so none of them can be
missed. The cost is one ref on assigned packets, mostly SYNs to a
shared listener. If you'd rather keep the no-ref fast path, I'll
extend your borrow-then-own series to the rest instead.

Which do you prefer? I have a KASAN reproducer for the bridge case to
test either way.
