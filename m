Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184709;
	b=SwU/s4qtdmQt0xHIDkfIRJ6ivX8/hcqVgerEpAu+PoW48P5ZiIu8xkb5W2heZByA8Sod
	 p65PTd5efpxW3Kvn74w3K0NRpD1f7Uk6WKw4sTvDKCESCZc/TA81fbQF5wkrgTeD44XQ9
	 d9yRsLbfMF+Na0kp5au9Lxu32LSngyCuCHklCoXRkV/0mGZ1tnkNmCYt2IN5nwNQrzTlq
	 VyTBKv/sScwl0BpfWjxsNZMyJaN4jK7vkM/WLA0zH6TZXEKPj0qMCQlUekHw2zz6SGc/H
	 SuSks1QlzhdNpDuP3rXD36Gl+bLOp2gEVlZ5ZG7Qi72/9qqQOD105x7r8X3aiNQAbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
	b=k9CDUlvrfAbO/SHLt6sUmb9JQj/WUFPIhjrxkhwkHjsl4Ah1pT6+vuTIDi7a83vpFTkV
	 eYyDES7cPpJlfbyGGsJTkNUj/Frm3t4cEwtp62ZYYIfOX8AnMkp2JfId52hxs+8eXA2Hu
	 53y7zYYedJEnY8Rgpg4xGEIP9R9roCSkoemlzNnYPeWOmI2k+50dtZN9Cw5RyxfdyVOPc
	 LoNuhTwYdMFwU5mkK5Wc9txGCJLZoZLrIx0O2EYTMhE1pv+J7XoVERC52NL5RAba66e/6
	 7uLXzA7jO7BDJJMem7f45djS3Yt5W5iAtBpe9b3yRy9C3tY6ND2vsiy1Hu63R8GSvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJWjro5;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D67606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 04:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D67606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJWjro5
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so73619965ad.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 20:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184708; x=1796789508; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=RMJWjro5qQGijKBSdKvW8odw58KWTxxNITyUHhMysgVFyAan0D97SVBsSoRffCrYXb
         Lns4Ipy/glrXI0NiWb9HuldyphgFfZ1w28tkqSnq2KzYW88FhZfu3R9e1yCoLZu+U5/Q
         dZZH7EfjpKi5P3kRJjEDFIPwyRIlMR4XhrkgSZFgjzZsRUjCJq4hYJWUuYYt/sTfgEpT
         Vsp05Uq+sWxJy4A+b62BvdGUejPzkNnyg7Y1fOa/PecClz3oABDL5rwygY3/XE4du/pW
         OPa2WmDwD/ymtR1/vO5NXJxaEPoh2IgrVEv9lIrQrmE6cahFdgpF/SaHX46qJDGKybIv
         GNsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184708; x=1796789508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=W8oCta+idMh4lIBoaCX5UIsPtfnKjzbYMPzWfJE2UTRZFzcWcjhCjZ//GQNGC9mRcx
         lud/zvOyY1MWbxFgW32u3QV+5O2GYDFycfn5DX+X3uSmdPnrRs+Phbk2bUTcw9Q57Svz
         wq3AdGUF6deExu90DIOVfDvpOyprLWzLAre7qKVyfvqcNQDg9O7p/KHAfkkOBNNvngD0
         5tgWWsxDI+0pX2zATRVp8Jpv9Gupr79ElZpRU5L8au2JUmA1Sc1bvejBL+sQCoM+xErg
         lKvVbR6CI5484NjjlsjLh7p67ZPwZYL7MKWxhPt235jrYzmLeAx4AO/t0n/jWosdMj4+
         Bfqg==
X-Forwarded-Encrypted: i=1; AL+hErFYUogD2rDWvdARmaeEdaQPRUg1bWMsPswOCrErJ+IM72pKqfi/D0os//DfdWtiqhevGjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cBo0OZHWXsPHlCCQp1En0fcRxLmSuc1lDcNs9JPLATNBUhTp5
	MnTvQjcsSoJBtrBxPshto3gItGpiUoWB2bbfmhMoKgt1wa4QK+TyxK00Efgefq9G
X-Gm-Gg: AZFdTZcakx6JHn92QQmtRCGA4zoI0tUhgPZVuSI/xHaR+276utKtNeHvpsLzd+uwSgA
	zgBFXraiFV0NTq8ORu71VJxqyh85aPDaKGzg5wn1ajirByV6M+qz9RO8DyIAFrbgdJrj8bBKUSA
	jO/G1yTTCWUeWJt9aNCSVlpuVJ82d64ozv15iA4GHY7KyUOnmmUYTsHJbX4u0IQOfJ/6K6Weml7
	kZ1nsVLqiSrxQrZkhUOYeYk8MGchdmWkRe1HpKkouLO0s2BgqtgY6p8KejFp/4JVsJF0zu2zS4a
	M6LnXkRV3Y8no1Up0Mmj30uEbhY6Z4pVRplzuejcgj8rvtvdiuvTHRZN5cD+iappcrJmAuoS6pb
	jYIqnRaeD04GLh1jrJG4uopSJERYsJ0WwmnK33RZPdE5hcdcg3lPFj0hFarY8vEjzv6Xw7Qu723
	j9W+YlZS6aICKOq0F8UNF9e78AR0wTuolLd7vX/6FF45Lyx9etD5LVlEL1wtA+IQJIlw3pTvCnY
	K5dDnLksqQgwepaJjlENGbJihPrBknAQHYOO5EMBrE7y0hXL9HDNuSK9VWZycgHpgAtBwzZGNhI
	jaPTF7Cf3ocZ6VEIeqUIyXjRz/lzHEfZpsIc/5TS8X3+/n5iGSQRWy7f8UN3N+eL4OTbjA4jDVI
	FkAp9KEPU/OtQsFpU91hnpxhWq+XJLiM0CWg=
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr35229585a91.20.1796184708248;
        Tue, 01 Dec 2026 20:11:48 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm44743103a91.10.2026.12.01.20.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:11:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:11:47 +0000
Message-Id: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
Cc: "Harry Yoo" <harry@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Amery Hung" <ameryhung@gmail.com>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>,
 "Swaraj Gaikwad" <swarajgaikwad1925@gmail.com>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Karl Mehltretter" <kmehltretter@gmail.com>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Vlastimil Babka" <vbabka@kernel.org>
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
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

On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> locks. This is deliberately a conservative RT-only guard rather than an
> attempt to classify tracepoint contexts; non-RT is unchanged.

It's not. Patch 1 adds new failures on !RT.

>  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

No.
Pls do not send stuff straight out of LLM that you don't understand.

pw-bot: cr

