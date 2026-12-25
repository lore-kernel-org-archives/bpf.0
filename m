Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209976;
	b=0O2PkxZYDHLkMzYRBtk/WJKuHaeRFhk1ZWS16pPL2H/anlDqGCD2/mQKER8nuDDBb4AW
	 osIbEWQ0ibpf3Z72SpY6pupSWfQz8bdE/2a+r1IWrJGuHyp+JZoCFFHbFLGF+Fw5amR7c
	 UG9DzDEWHP2xtPvTPjFIe09JH52YjWxh+Yq4lXsYH832E96FxCAT6wHPVlhX7ezFdbAi6
	 U9aZe4WyYMj7JZpKO7W6XNnUx8C6piWWHt/FvYZT+af7FNohb4ouPkbD+RrFm+IV19+Y7
	 XCnJdElEPTTVc6D4TD/zCSe7n69Ri9GFAd3bZoRdJdWaRZuwqE4qv+xsvaNLO6vfVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
	b=x69BkXO4qc3qvu5knnlTMKL6vdaNRZUSHRjq7wCtf83CoCuzX5eUHRDSDpszVio8lSqX
	 ZsONo7bB0HuCZ1LXxIKMxGq6FGjwF4elj+SAbzBbfbor37LQDPqmNHvvz4LTzsEBYvkWj
	 XO/6EOhfLrF2E1epuYxwmaCtYR6iD98x3Yz8D83JnDdGKc1KxUs2RluCZH+p7aBC0LI5e
	 42uSn4vL7H3/U70/3/M68zj07D1yE3IVEob8XTNS8ZMwaT4CQSi+HYu8wXpgr/d/K/2Yj
	 GqX9bW/zKFN5sc6DAYmhtCRbV0CeDQjUd00PS9Tx6rXkY/zgp21IqDWMX8+TOOI6zDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ySC7agBX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF2D606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ySC7agBX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso34962625e9.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209974; x=1798814774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
        b=ySC7agBXt1IzOhQ82viIP1Ee1HhbAsUeAq65CaCKGl0LjUYz6MjeybrHHQijEcXkVG
         bRJZhsFosjHw/b55g3tdablst3Gy8aSKBmhtBxVoC2eimBOt6XZ7s2JIa0UKUI3vSxO1
         QwZw7sW+8aowS9/gBfEZ8KQPm2j7g7pHjk7deGpITTP6ijjGOCHXZ2ny1Ni/lkMmbjYe
         jfIA95hJBAYqDpAM1/ODtBkqG/rCaJcxTCcjw/S/OIKesqJbf/Aod7sGpx2dpisz86pt
         /jogjrhf2duOIXZ2GQvL/eoeeWSBSoi3bYfeZ/qaFfmqgxwhFxrwk2UwgJCxosVXhtXO
         t9fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209974; x=1798814774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
        b=w5LTSs+hYKeLGxZSMhrQLD1+EmMuA+PdesRcDgXZEzlWeXBssGZbyyIjw63bxwdNi4
         g3KqZsWFOrBoxQq/8dmN2kFJeUdY0UCmVh150eTUxvUu8rUgiMXTubSuRKUKxQ933f8I
         g6ANER459hdD1ApSpOGpEOa3nHXYSXGDh7Y4AJou9td21WBg7OoiZGVhFZW6ZqaMgESO
         Xd1RYKs9cNk+ZOiLqcgcaFFRypFgMPN3ZF2If0KhNIN2hAmIs/ljWZEnX44nJbHc0T5Z
         OzWstyb0tHnGyyaN1ioWK47rteDDm4+7X+zRH/Q1ecMDkRbjubqX71s0ffw1TelpSjJ0
         T9Xw==
X-Gm-Message-State: AB4q+uELIZBActXK2VGaNAISUOyaqw3oEypKk+y8gTR8noEzxo2Sdhmb
	lFdlMEAtKZpWLkzKUDO5nQNHk4++Wcrz0XMr+3lWsI38r/Rfxe3/GVADhld6v39GqVXE
X-Gm-Gg: AZFdTZfhJIZpwZ7HQ9nIlAvkKKZ7DA8zCjcXbqD0yAXmJGVh4PIulCtzcIShwntLNa7
	3tiU0hHR+E28pQ/7xqp+uMutamS/q80wNXbL1+qMEVdKUEp1hovak0ysvGHo9MfRbcsu/B1lepC
	KBwM56aJHcxjFWSzlpzD/8WmQnmwNVYjD358G9Brn/RLU7+OrMi2WY5b6O8azdnclayWR/V1z2e
	sGkd1VjVwkRY7qaq1K/tGYTF/OKcuxEOpzhWWFwF8EymfHtBUCBgFFLzM2vrDOG0+Izxso+V9+C
	/xS8dE7dHbh9ocAIWb7H/+bAydEjNFy73TtKmybA5ZpHFmMnoIj8ZYiZB9P9sJYHRQbDJeAbrsb
	g0cfWKD8WRsOYdyz/9umFiGK5swVqCbhVV55v6IJMH1vtX+AhEwY6QO0UixEp7VGStQbCMWcAla
	cUNMXyk/h8n4TxzTuGJTYFH3i2LUS4612j/Nldd8EdDVL5eY4m/6ai1GGl/7mzntyFl57S6zbGW
	5OOhv944WNLlWJf13oZwnbtYu6VLSxoGbH25ChqG9Nmt+AQ5YVRa2dvm9vek9Eeyl2BZBxjWBkx
	npndRCnwtLI+aLa6bgpjPvuvftKa5T0W+BOKNWN8qpNiCRIa8HY1AUh6hkBDNU7jgAljsv8+Mbs
	NUEjO7dObXDh8jpsOg2IAX3ZTFVES6OluCqf+oidND+lADwTnYL8Rh5iVZG2xhL2qHHyvT4bReg
	nWDiXqNEp7M/CecB2+B7vurbUP1K29uYmYaA4P9Jf6aI4CdX09X7w3ri+N6w==
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr192984795e9.32.1798209974482;
        Fri, 25 Dec 2026 06:46:14 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm21393788f8f.32.2026.12.25.06.46.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:46:13 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH bpf-next 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:46:11 +0100
Message-ID: <20261225144611.26759-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <34c10510a015be63e61da18e7a25e8a29b34c99e5d8100d83ccfa0fa859dd64d@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-16-sebastian@sebastiandrazsky.com> <34c10510a015be63e61da18e7a25e8a29b34c99e5d8100d83ccfa0fa859dd64d@mail.kernel.org>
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

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Could the sentence be limited to what the code limits, for example "Without
> CAP_PERFMON the equations do not bound the offset of a pointer or prove a
> packet access"?

Yes, the sentence was wrong for the size of a call. A test with CAP_BPF
only agrees with your reading of the code: the size is proven by the
equations, the offset is not. v2 says:

	Without ``CAP_PERFMON`` the equations bound the size of a call, but
	not the offset of a pointer, and they prove no access to a packet:
	the CPU can go on behind a jump that it guessed wrong.

So I did not add a check to size_at_max_offset(). bpf-next already uses the
equations for the size of a call without CAP_PERFMON, and the table of
capabilities says the same.
