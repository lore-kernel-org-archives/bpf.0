Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191756;
	b=NSl3p2mgxiqtExAIo7YEnGmrybDJ3KNoB4tc57yqWx1PGk87D1clCnlZK4yiEuCDBpYf
	 3JamQD8XmktKMH7YxqhubPpVQ6KcI4XsqgzPucaaY/tbIiUmLbAN82e681f4rToq34+7o
	 p4O7hroCpMVrNfz0v3q0wpFQwMQLt394jIXs+SYYhkvj1VICOsnCUw3JJoS4Ue8sawcwB
	 8p5UwPR8vCiISBfdTa9SZY2OivOv5ZKwpnMpZwoYRQrs2eplQ56zBcrGWq4wAOgmigAyq
	 7bkTl31y+wI8q1fHNDBf60mBmSWxt/BGmkA7rLdkGJxFEjQ8FOq7eVS7qZC63NmgqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
	b=Q00WZzsB2MT6RECqSLJzweA4X12b+Yfel3hkRCE8YPUdlPqQLIDms4SNIV2xYgIZOHnp
	 4r6E/AZwGzpg/3jaj2kj8PiNyTkDcJvqIy6Q96xknb1FLE5P52gnSdCIasGVukqiBm6o4
	 W7dRcLCtwLl8/wx4ImQv0FP/HeZBqO06xgzEExFY9oDclMYt5Oirtt/YW9z2k28pSooMI
	 6t4Pd4dN6eYT04Sv4SXUcnB1SVskLIjQ/JhvOWhXKJk7McCeneY/erSTMuv7G5Imzb7tQ
	 /sEcM9n8cszfbpUK+2jHf7BlAN/++C6KgnwAaPnlZyjhDYjZdDXF7P9mCCyUw6EQh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJHoKz3K;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D66606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 06:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D66606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJHoKz3K
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so101098955e9.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 22:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191755; x=1796796555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=wJHoKz3KWteuVH7giV3/5Cpa7MdkjSO10GURsh9CNi75W0eewWzQK5DVrxDTqFMs8c
         yX54CIO/Qk/Vp5Y5XcAzNwYeB+cLsadZ6oS+hStaYTl7HzAT3cKI9yzzEAFXYnutyu6N
         qMzUogP/a7fhFJ0xZ1YYq+Bj/mZoEiA0xnz5GAGDGwhEQGr1H/uQs6CBNXxjwlfxE/4w
         NCsNsNoEslBhxRLOLoZ2VfYgq96ikJeBB4YPKbmRu24wL0a4Bm9tEixlPLGl/qrCXWR7
         nzfZ12eIUI3SjkeoqlOSIJQvxoxTLVnQ0CPowOcVZLel0PKBNcgaeWpKjXqe+oQWNOCv
         kqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191755; x=1796796555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=auDWARfMEmwwxPKX81Nvx75QupqmmxTw5+BD6i+lNXZrZK9j0fPAoJVhXZRQDd2le2
         0SKgEAGdeFKRS/J3el5Hdm4byqp3KiFx02eDE68FTfyeyZY1xzypkxY2/aejREJYMZMt
         PdqpoHmNVH5VnayrTSSyBNcDJ4Oio3lndQuUpx3ge7oepxR/tYzBwPVWadM3Pd2HAowr
         hHjQEkKXbEnplQdPxMpp/S7gq6ED4KiOBNa6zTCPNvKHtzmofMe03Lb5F8BO74BiD4HR
         p82lpiK+SrDdqk3Yw4Ay1d7RJrlOmJS5Q7rxD9ts5qo2zcFCh1tCgz6aepQpTIwKB8Vq
         JYbA==
X-Forwarded-Encrypted: i=1; AL+hErEkv7tIkZZjclG3ZcPzn15K2Ar6+AhCYaS4uCjwk76eVY7dbALXLufRurtJ8r7j8XxbEZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NOc5Byzb1E0r62CiP86wAthZztMbIAfp2O4+O8aHVn6YaIQYA
	7t3PxckDdmwzrujKrxs5NTNfGZ/N6P4NA4jEaWqikRxFpQZQEyxvK47Q
X-Gm-Gg: AZFdTZcitSHlpvXZXCs83BRdogKYoVZ5LfQqVIyRNE9hNuS2CwVZRqP4+7rc1o+Fd6T
	yRJiKMQLVo6WDc0qqtCTlVgWzfdbzbelC7ziivIClykR3gyeBmyiFDDWUbFlHEQIh0wgj8+hs0N
	8zfUW5ktAkYCwO/SCyqKGQAdoWlUf9GR3vRyO0RKxtkcnjgEIYx+eHbF4C6Ya3iaLh1n8+VfQbd
	wGVzeX/yHAq5wn+FjGEbcCzoQCNkkpKH9d5wfvE8kn91oGlLTEIACc+ujBBMGb1t0xqg0ItGgMO
	TjZfzQ5kus/sH30Gu3wsZDKo2YxYKOUo9QE14EmuwMYkmdeauUpltKA97hzrbW8e4PRNMYy97aR
	XJYLrwYqSjVjb3caanFbTa61UBHVj6BHr3OrUQjjvhmia88tdIko/da+NcrSJjlomJgo4J4aDiJ
	CI4HylRQUy42vgHe656uuM90iINSVElowHgo16i5CKtQuvhRYW68QTRZL83TFMJhVXvBoj0FdVK
	Y2KOmbQMLL2bwOd2Ct/wKGB3MsuUrWaultHia34iIvJS+j7GTblUfppAa7SwVZi3o5wQGYQvz+0
	JIHh0hFwIVJUjADFofzfUhGZNf3w9Do6R/SXG/1gtiJ/JVOIuwpMzvxVav6AyqiFrHS8g+XDsBC
	iLqpXE/3evVuTBsHLkCPaVrxIBIvDiyAU4Lsj8o5ts6QcwRnVxwQejyhwbAZIYfE638EaiyX0mw
	WNMHfwA0kNhCG9367GNbvLbHxzLdvBqEcFBg==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr744973085e9.16.1796191754463;
        Tue, 01 Dec 2026 22:09:14 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b32d-7d01-e9ad-246b-fa87-5267.310.pool.telefonica.de. [2a02:3100:b32d:7d01:e9ad:246b:fa87:5267])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm738319875e9.0.2026.12.01.22.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:13 -0800 (PST)
Date: Wed, 2 Dec 2026 07:09:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Amery Hung <ameryhung@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
Message-ID: <aw-1ou1al3d9BiSG@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
 <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>

On Wed, Dec 02, 2026 at 04:11:47AM +0100, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> > locks. This is deliberately a conservative RT-only guard rather than an
> > attempt to classify tracepoint contexts; non-RT is unchanged.
> 
> It's not. Patch 1 adds new failures on !RT.
> 
> >  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?
> 
> No.
> Pls do not send stuff straight out of LLM that you don't understand.
> 

Sorry I tried to revisit this after the stalled v2 discussion and got it
wrong.

Thanks for the review.

Karl
