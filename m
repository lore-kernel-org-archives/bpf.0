Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911243;
	b=HiOF6saIDXW9122HBu0DmyYr//qrcl9J7ESq5wRI2MTiavRSMOJYlg8qKitHfB4ezBRV
	 Ms+E83ITrocI3OH1QheiwErKvFEfxzjFbtvoXiA0UNrfN0AqVR90zwSW/+w5S/XtXP4ks
	 dLPaW49XLjlUG72KiuosHUNaRjUBCMM4z8qETQ0KYfk6NWnTvKezu47DY143TZHdv58p6
	 Qi/SDMN2LGBDCKV6u0BHyot62bZSKeIexGZKI+Ri7GAEZT+Yeop6SOMhshpM/JL3MNMKH
	 axWSW/snl+ZBNG5nb42Vt5AvWnUA5FkAsLSHVSgiwy2zbHWbX7njrkBKkIeTSxUCDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911243;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2zU3CewdbO475t829acyseJWtcVafI3DX2BAYcrEf+I=;
	b=EhbwdzghMhRAAr0saPq8zwSEB9EK2f3ha+muB/U6oaN7coa0B6lHo4wEQPJXamYMSTrr
	 2Le5mrcFTdHZBnYD+nWhEkN4uJ7kPM1gErU3N8zhIYbHYfZiO55DvIGzdN6yfmT0ol6gb
	 0Q469MGWCnIN7fxbouK+fMSXLbW67gAVeruuD4HejFfhXnYWk7qRR/jY3BGdYQHDf2hAS
	 2lx5I+VkxYDFBthfdBpDj0VxzUSTqDGfz6GidPPgLXVWGvraLBfDd7h58/EZckvuxhEsn
	 5AjNfhNGMyZO5E5bL9OEtRoCrASN1slo4l0AwgAbHtFy4ou7BMyNnRh8c0UQjol9mUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8KcjXKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37038606A329;
	Thu, 10 Dec 2026 14:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8KcjXKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90AE1F00A04;
	Thu, 10 Dec 2026 14:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911243;
	bh=2zU3CewdbO475t829acyseJWtcVafI3DX2BAYcrEf+I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j8KcjXKJy7DPZ6lnVA0jRyW/3e0srGzsYqZSebmPEXjyA2qLpPKv/EyhgZ5arKADy
	 6xQrkVeHEcmjoBPihoeKL6zfp5oP6ak/zc7JWHOAlrEGGA4+0TeSYvFETCW+vmWOwY
	 uPnfuA9qSymvFYxk1DjI3/CGGLDJzR4hekMgBCDJd4xVteAD0j4zn0Th9yGRqTib5u
	 teEVc/nUbF7xPBYox7JrfjsUtl8cRJZcW1oRZ45jwRMlVYIcPbeyB4YqWFE6I/W3j/
	 xo20Njy42UuZUl6cOBss7o7cie3XCZfMJOgJInBImcsXH1tmZcSHLzAQf4pQvAZhms
	 F5FhiiPQujuuQ==
Message-ID: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
Date: Thu, 10 Dec 2026 15:00:35 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
Content-Language: en-US
To: Emil Tsalapatis <emil@etsalapatis.com>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>,
 bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
References: <20261124060357.11700-1-emil@etsalapatis.com>
 <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com>
 <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org>
 <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org>
 <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/9/26 21:30, Emil Tsalapatis wrote:
> On Thu, Nov 26, 2026 at 9:04 PM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.org> wrote:
>> >> Which part?
>> >
>> > kmalloc_nolock :)
>>
>> lol. Agree. I guess it is in some ways :)
>>
>> >> I don't see any new concepts of failure modes vs existing code.
>> >
>> > I hope we can sort out the rough edges.
>>
>> 100%
>> That's the goal of this diff. It removes one of this rough edges
>> for user's of kmalloc_nolock().
>> Today it can return NULL when another CPU holds zone->lock
>> or n->list_lock. It took long time to debug in production,
>> since it didn't look like lock contention at all.
>> With this short diff that rouge edge/corner case goes away
>> and spurious NULL returns disappear.
> 
> Following up on this, should we take in the initial BPF-side
> adjustments and look into modifying
> kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible

Are these BPF-side adjustments as in the original patch here, or different?

While tracking the context (including being under raw_spin_lock or pi->lock)
would be expensive by the kernel code, could bpf figure that out depending
on where the given hook is attached, and provide that information from
there? Or would that still require annotating all kinds of stuff in the code
and risk missing something?

> and making kmalloc_nolock
> more robust are orthogonal. It makes sense to use the least demanding
> alloc call possible for a
> given BPF call site imo.

