Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531993;
	b=Z5BKC90OcRklk21P+ny9A6mVWeL0X7w1MacUfD4vaTSWWoT49crgLCweRVU1yxnH0BBs
	 Z9wVDAGARIqkSCEuY5sWKUlBGzilYSP7E9qo9hrjx1la42h3nFXZdGbPux8QiK2ZVZeI1
	 6fIbSj2UoyodEJv58jOb3YAXdMVe2duipLJ/q5qzjlx0IHRrqPzfxbZNWY34SBwXWb+aV
	 O2r6MseG5u5DvVaY028imxgcrxzQ4JTuuFJO7iprYNqmrvJWty1g3rKEcIEXjlBBFD8GZ
	 uqM1teh07Np/7laUiYD5iANXPnDEoCYbCCYbcqeleMeguV13Qyv4Kc6QIYfnJxTjkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
	b=OnUcXSd+PMCxkooaNqzTadsw9L9IQPGzK0si4+qu0iDxdnQL9qm6ADf2GNnfaG3Pw/Y8
	 ZqtKoFic60QgQ7rfO0KWlVWNtq/+7YhSSaQ4KULew9qThr02NCZMg2pUNcCLvBXh/KmEy
	 pi5NvjunWuesO8OVzuwRGIBjlHxkee4svZCZEL184Pc2WXgxZnEKKyAHwSg9ohZaumHMz
	 tF7Njkg90UD9fUhhii6tkg8mOGnoOVf2i1QeIiw9SwPj/T2xqhErBKXdcVLJNeW/X5IWb
	 XV4+2QPSnWC0k/UBhHOm/JYsWvJ4qiFWM80ndIu2lEVlExl1tJ534CJo+6DI0b+2qZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7yspalP;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD34606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD34606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7yspalP
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-53503aceef0so6224301cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531992; x=1798136792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
        b=n7yspalP/8FXJBBY4Qg0ms73nsMswUBC1SXMLMdOD+7HYnTTgMFqpFmub6xqVIMIbV
         3dZJHkvwxi9LQkzDycLkYyoFFPVFcrbcGILHP5tRvDLr8UJHspkPh2wGToHl+q5OXAMP
         5SHQBWqWk0vuc5+3Wje9CfrYWQZ8B5HvQri/AtgHf4aTeWeOpi3XyMvweAuLYX5U3Dq7
         p9isEQhjnf81aL81rWmYBvy4yhOQnIHFTYv2dHLDO3ndAftTFQA12alQ41Uoy7iCtKW+
         Hvf6kyCDMFRHbKVwe4mcLeieJmbzyWbraxXkd65bfB6HZ77XMx958OS0EPsj+T499Drt
         LTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531992; x=1798136792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
        b=f+5V2frY8OPIrL2/1o5BLsTG2KrYDy0C686SG7GbLDw7eikcj09jWtM5JCCkkWLf0C
         aPUrJQ9gr7HtLGRpjT8LxKEODEp0e+mlI/eAhMj913WyakleBrElVDF9rhos9iq9GqTA
         SecwdsMsShWXlJLYypfqzLl8IHPBE30kORPEcUhfPdVSycbiJxGhkxZhhivHVKyVPg2W
         fNn7VSFBVGSIKzG64rZ46nRKZahIZASKzGcBzhmtPqptINfWPrTlxekvBqmwfBc0QcfD
         wv1CXorik8g+4/3xcWagyxTGQ0lcJFyCg7XcoxPVzLHYkKTJuDa1Lz9WozXGePbbS0u/
         65ig==
X-Gm-Message-State: AB4q+uF7PW15pfvjI55/oFnhjLbZxNw494Z/kg1c2D0oyZ0mRmvDe9+g
	j5h67JTEmi0/XK97oOQBmSLR/vMGjmAL3JNE6Tb9YEg56pMMF/6FzkfYXDJY8eE0k10=
X-Gm-Gg: AZFdTZcIHSPDsU5DbOduLNtkiKJRlUugerJU5egImzawa2YgecQxItu45usfuhkxqF4
	r2ypMNF4G77y2nL6KcwgL0iwvN7CgRFRc+pRz9nHzE3SIO54XEA7YgYh0jC5XKgxfEYonV9NNL4
	ucm7q8ifT9NOpQoohHeWDn22jkRPkko6Kcw8Nwdzg7aHe2kI1XirxG9AOasUfgyA3dCF6Fbc2Kb
	Czm6SIHWa0JT2B5MEMpdd+s4Vy+4kk7urTFwhTKd77yvH/itkjKuxtM+vSRtNM8z5eY+cbQ/6oU
	ZybkhntRTJ0hsH7H5RcaWrvBn5oWj0q7+v/24qxMnP1kNCM0iLX/mp/atbqY5bGkUPUnkULN2dQ
	Gc+M1dlo3XVOXnrjsFjDA9O4NbiR2zton5W7ZEAtN3sa3lM7vvFPXe71y1dV5LR8GTh4EQOk2cl
	3syG5F4Fy0Za2XGmh3+0g8uF1mmD0HcV2m913+MKNgq6ZG5nCXqEGUWkuX5ttmQoppI1QOYOTFT
	DiJzqNzpLVYIV0JtjjcJGOB7R3tjthe4vpHeQ0r3SVghqdURyjbl18fHqhMieEH31qpJeigZk4A
	wn4Ez1as7CDUbjWYW/EZHIz+EPHRqJheuvI29oBz7sq1+g6Bbvh8KHH8ykhC67LMkk8LzG5uhyo
	3rDzOhjuePRX+/0p5mqd020lAYXWNQshhMIrkjGoHgFxP+0tBDUEmQE9fc4PKmIsQWF0m8HS1m/
	Fx6ic=
X-Received: by 2002:a05:622a:2443:b0:55c:9bad:2c21 with SMTP id d75a77b69052e-56050b17576mr43544031cf.74.1797531991941;
        Thu, 17 Dec 2026 10:26:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dffdsm51493401cf.14.2026.12.17.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:31 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 36/36] selftests/bpf: Test async fields in typed arenas
Date: Thu, 17 Dec 2026 19:26:30 +0100
Message-ID: <20261217182630.306128-9-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275799@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <7a922405a0576bc769aeafe932cbcf0cc50b6eeb.1797527076.git.memxor@gmail.com> <sashiko-outbox-275799@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:41 PM CET, sashiko-bot wrote:
> [...]
> Can check_arena_released() underflow map_id - 1 and stall for 5 seconds
> when map_id() fails?

Only after map_id() has failed, which already fails the test, and it
does not fail for a map that the skeleton just created. I will leave
this as it is.

> [...]
> Can test_async_callbacks() observe a stale ~0ULL in timer_key or wq_key
> after poll_until() sees timer_fired and wq_fired become non-zero?

In theory, on arm64. In v2 the poll also waits for the three keys to
read 0, so the assertions after it cannot see the old value.

> [...]
