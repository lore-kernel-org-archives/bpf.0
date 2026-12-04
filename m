Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351787;
	b=F2G+MVSgY+AxGxcCmB0KMWZE6DGGsELWRWQd+ItaAUTsmkIa22XeFqE/BjOlqXx3Nu3B
	 OaFPAL8aA5+8RCsqdPaehUvTQOC9GuuwyhGLYDOneF8CZpS+VkZBi6n7Z/znlwiiYJ5jE
	 dHLYoVRTTbButby9Nwl2Pydpk+TGXArx0N8BtDMRKYxwSKcjUSSIU2Y8zX3szFrMm4cTk
	 HoOoIbFlsa0aUjeR6UZ42oSsMBIKfA/l7CMC+IBJABC2bPM6X3xASFzNgDxlmsIpTiqPA
	 C3HCTrlimGbLDYKKY3/YviywmM3sUPeLNUFOaJHWJqqY344w+9VcGODA4ReWjJ0UBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
	b=qNFa/xFjeLwC+OeqktxLJJVY0eMZROaPle3Q+iSjonY9aeCl15s4EY5QhrmdzOfJr5oD
	 6+hBzkQ7tk9y9nlvrFT8VfNXybijpyVniEx/hcXJy2hIxSR3rdC79HTMucAIrhARCyUiJ
	 72kW4WKYLNyzNwACJa14QYSO7KORO1gylL5jDyfEW0qmgBZ96mepfSYWLpr51SMTM6ZY+
	 X/gXGcOrUv1L1rcxO8LEpag8gefo6WwJh0ko6WEXTYXhavYYJ5Tc5H/nqsChlZQygvHmD
	 wjdIKgHgkVL+xD9p7rJCnbpm5MF+UehiltuHCZfWhdRdl85/ORNzCzJMWVofZXyjZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wpgDO/s1";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3AA606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpgDO/s1
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so314673a91.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 18:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351786; x=1796956586; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=wpgDO/s1Zy+zocJf0MdXWiSA3gtmQSpCCvOr2kuxHCRSRFWz7UvcJLbXMzj714DuI+
         K+7+//vAjAg8NLqS5bru0WyrgHokKYfVI98YZhaYD6cmJM6qo7Q3uH/9T4umG6KTxi/h
         fL1M8HNjhHt0III+VJEfpRTHDcQ+XqA+L6j2IXKLKeEOopI0Ee84H9/wNDo8UQBImO6X
         9/n5rLcA8/fXDYanvaCFxV5aJuuFn1FoIj1i05P1Z3bumfNHXj32pw0dOmEaiFAHQqjW
         qVqgDkq4n+E2zo9ScOnWftjDnjnQqIjR92k1gdttx2NaDOchY9MKr+WE3flEzya4yZSF
         549w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351786; x=1796956586;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=E/YlTny/bXPH++vRiiw0+DNKtH2Sib6bJAvnHrFcIcSRRmCCzhda2RAomrnJwgSWSg
         LogC8hGLyrdjXxZ+UxCSpz5nklErLEgrrhN/8TOMRku/8b/3jN16qFUZ++qe1u5j2uKn
         WgRQ/kAEfOABvxUzKdO9gFNtqWW7iCOxlZpE+ua6K+Ctff+m08NBXf5Iav1SywJg3AaO
         LGmbisf6hkg4wgsZgDaUf97UcvDS1vwvIFEunOYCniQzJcX+Y1QvAW6DYxiqHBY2UzxD
         wlhdeeq/Lpxlm9xEOwC9KCJaqLPwTbRo0E70qWGN9o3rjeWBg2dJ4MjHrV8ItPKpxRdf
         7U6Q==
X-Forwarded-Encrypted: i=1; AL+hErHAu8Z+jo/JbUpo+qgJPJvECAAtq9G190iLskOHmiHEcWwsHEyKwhW/esrG84old4ivbfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EOrxCwHUENbjzpcoaXeAiy+6XcbiaOJyxxpmTf0f0iEzdBvkJ
	0/VvE4gMz6VOXOZQWnWMunkRC0Py4KTDb4pD4IVYdNeSosZ0JPYpG9om
X-Gm-Gg: AZFdTZc9nQkm4r4Fxggj/ADhxq0Xmysxps5gsqAU5TNRIbr0F6OlkKAJ+3D1JunBSOe
	Q47BQIlWc5s3GIDOupwrUQhAG6PYxNUNCkkOY22KSTCcTwY/n7h6hYPOzl9rtt5FAT0unYnFJih
	Gj7YQT7HaO2sptoidCGGWbd1ibVzOERI5zFZhT32PeFKZkk2HvW3dc9y+5DtCuH6IYL5lwIWk95
	HsSYKeQhuqFurU9+GAxEIhvcxXUeMKQJ4GA0GzGsq51Y+A0cCz8Hn4lglaRhtQUShrTPW5IbQNa
	m+tFmKskrVHu5no/uYldEY2WH+8kBKio1oCYy6cVOxCagWJtvtwa8ywWD/InOpCIcS+Z0doshDs
	kzIv6Jx9Q7HOVRsd2ti2LXGxDnx4OHrvbYSfOPRBcZ0Xn3IGVL9WAeMFUl6eVXDSp9GR6CwiXUm
	sO8sOVyE0E+I0QcIlyNAZrOSCBHSnkCFUaIhSMseml0hlhwqqG+fEzRq0DX0RdhgUOd+BY1ag8y
	UMAR4m4RaKY4a0d3xj0cOxMNX+/l3fIeK52ESWdA3FBwQ4Zay6lQZdJYKWiuWjkY3COk02iYxQk
	ekCE8/hpDaiH953ZueIoFOIACQvjQXv6oH06j8ls2YSuSrIDOFNL/8CvRL+gmbgdatQzRJmYXaB
	ioRQnXeVVheKKtIVBVCk8DWpGSvKkrc9X+l7ePSnRcU0ExwNTX/MHii8=
X-Received: by 2002:a17:90b:3c84:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b5e06c42f9mr415060a91.67.1796351786496;
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm1367425a91.14.2026.12.03.18.36.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 02:36:25 +0000
Message-Id: <DNBLK9RDUGDB.9IRD3EGPT1GZ@gmail.com>
Cc: <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <sched-ext@lists.linux.dev>
Subject: Re: [PATCH 0/3] fork, exit: fix BPF use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261203200612.26376-1-mason@kernel.org>
References: <20261203200612.26376-1-mason@kernel.org>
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

On Thu, Dec 03, 2026 at 12:06 PM Chris Mason <mason@kernel.org> wrote:
> These are AI generated fixes for a few ways that BPF programs can follow
> task_struct pointers into freed memory.

The bugs look real. fork and exit are the right place to fix them imo.
The verifier can't tell a released task from a live one.

BUT the title is misleading.
The kernel has the same bug without bpf. fill_stats_for_pid() holds
a reference on tsk and nothing else. Then bacct_add_tsk() reads
tsk->group_leader->start_time.

> Patch 2 makes a released thread hold a reference on its group leader,
> which I don't love.  If there are better ideas, I'm happy to get
> the bots cranking on them.

I don't see a different option.

Oleg,
pls review.

Christian,
if it looks good to folks, could you take patches 1-2 via your tree?
I'll take patch 3.
