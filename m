Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848264;
	b=rZBk6OydS7e3u0d1jPvd1jMWyvtOtS1427gJ83m7t+Ry/LIfzahSY2HqEotzM8DASIxZ
	 9CZMoUWeXSqmP1pLWYnbLZcWaP7xAqFA7YATronIYGBCrqlpB3oXqYjinOSS1oGJINrlN
	 MvztTfD8T1jLBEzvGl6m/JKCl2peMtR2jE69l9YNEY9Xq8SgL3bWfC5N07QXuUumW4amx
	 Vqfbt29fVE97OPHmvXsz2NsT+8E0mrvbDp7sA1V5RhtSlyHTM8S4dnLfzezZ5mmSulx6l
	 Cn70qH4VUAF9wB0tQ9D7b8gnQeNZ9jYFghbGhZtK8QE1+QL2biIg9tyj8gq4/CEvMqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
	b=b5xZBrIFwm972Xjkh7Ku6OXhLkjL05SJYwgk2QJDzr0ahQKP4gDuG0STMWfpRiLX+o7v
	 f3DR9HfvnKVcXjy58Sy+9JNKTs/B9R3z98R4ZuoF0QdyXAzRxl9nzTGvQxbcYhbpd5GE/
	 O8mmbfhSaaVmeEvR6YNOJ13nEK5Z7ebhesrkRvf+l/0HcRCV5OabyNJ8nhkSFOEHLaO55
	 iTbrEu3uJrtXDzL/5C8qhbA26Hz39otbXSB9nSy4X0OlIWoj5UzRii3AZJtmiPhTIk2sU
	 jVIJGvADuhf62kzanXRLzLYJJ+ZBtsY1JySNk9+RJlk4D1S2cdqLFbNAu83+j1ZXaTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=yuC5mquf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9674C606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9674C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=yuC5mquf
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b335eeb340so13035357b3.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:31:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848262; cv=none;
        d=google.com; s=arc-20260327;
        b=QupQ2oSzTSmXm6bkpY6TJ9VMcsny5XZ5PYyUmy3NE0zdbzBHjeDR0sN3fPHfUJF1Av
         3NWWx0Ws4Wmrem9l47KeBaKNQUD8O8mJ+v2T+qQ0hoFGurWO6+LChKs/NRrZ+wMLE6JF
         PGRSfHUs3MnVg5kRcH1G+OLfAuYgXU078KB3NCCPuMGIcaFCWuawJ8+8Nr0heCRi5BHw
         l6ZmTRFi7fj7hXCpVBqUq++CcO5Y9WWemkezfrxeJuF8DHALVyIfw6yqGSR/voLF9FhK
         qIKz49Z0IoOe+W35W7c6XBueYKBMgjc4TmIc7rMai4Dphw5wW4c1WT+Wz2GYwR6hFulc
         wpsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        fh=yC8D/E/1ynpc2eQ1Kyn71Hhrrz1jSZG6/qmvlDyb+8E=;
        b=bUQ8b8cPGaJrbJID/7szAyMmOm/oKP2mLttoUVNK1yowH9MbWyjas6fBUytYoccuyi
         AqyAF/kIjPjrz9Dt4XNc4X4bm33AM8SoAnnlRVIuBhTnybuxO9toy2Z4p+m938Av4CJn
         9OAdZJFRXCG6cMt5XCZLbKHFVEtaAiX/l3RXVxdz0qn8IuZlVdEpJluiVo2rXAehH1kJ
         9LtIwXV6U2ic+4KoLMcl+yvTnr1kxUJzlnvMmb9m6DnTKgTYW2lMok2tLcob0e/4pQUw
         fXruP5gleJQwZC31J3mMRpkJ0x+POKsoa9LP/B4k4ZwQJFN00Wz5Ui+fK/YQ5tVyEuZu
         xIPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796848262; x=1797453062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=yuC5mqufNfcZGJ2BN3E94Kl2xzt6u+CRe99/+fTGsW2aAvDLV616rGF38gIQ5K6gRC
         pWTDO08IQN6Tpa+IKQa096w+UDN0xYq+oU0Wz/jFOXdUaPAPsS/iso3XrP+KUT8fmres
         MV9NP6kNX4masE7FE/PIdEFHKxJ1QGXBTcFWOhKb4RiSSKwtVXiQXfEIKa7hdpmBmB+N
         3YP7yIZjUH5JP8SwQrr8te/5QfLID8GfMxnGEASKZ96kNPuyXMW8u1V6zH6wbUuhHb0I
         pQDZjrQkPV7SS2YnxUioF3jkMxR7MmDCekdBZ38ovfCI5L+f3vpyZBtALgLXsxTRM00/
         cwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848262; x=1797453062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=nRgkD/aI3NjE9V56ov3EizfETs11fmy6yCoGCEosbgPhcNhdLDEcJJZWbKKmgan6Q9
         14S9fFGo0z6ApVWNulyWJwfTXWoL9WAEX07EQ4iQOSRTTFv6zv4emY4LE+MfRiT8kPmK
         uNg5nTSDFq69c/9RCHtNaIHaKfH7dHlkqPfqPk+eK2LsvL/71/35oGr+Lu0i+KRnjQEP
         lZ2lwqTYw+EuKNDpEPNzthUO3zdt/3Pk7GftSW3frkL1l3GLUHQdCL9XomMi0NVfW8Qu
         h+OGy+RKzMRQEGsK0f0XMeLy1AW2TBE5s1/ogaBH57MytgIFmWR2I4xYVJgyEhzNffIN
         N8rQ==
X-Forwarded-Encrypted: i=1; AL+hErEq5RtygYa1ZSOWVj0TZH7tKE6eABaobux1AriLrl/HixXCfnbfD3VToJo2ugkytXdPU9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VxiIbyyBlKj3XegYJR1CbHkFaJVu/NXaoE8tyggXxT+L5RRYq
	9AoVmVSKOtlnmWTyjRQI8nUaJT8KX+RAmTlNSJl0px7ox1n+iJ2Q9KDqHRZ+IJJy5wUK/sf451L
	wi38tcrNhM0HSnhDHLKJo5NklLJPYufiraJfwJ+KDsw==
X-Gm-Gg: AZFdTZcjk9Pn9f3Uep6Xgn2bQdypJX7XiFHpGjChxDswP7WB5uSxseH6Qrnk9oirwGp
	6oZiKZ2I50QCpSP+D512hcP/MIsu3D6cBFm3k7HSNTJQXhNIAxa2MIb1yrOJfdWFersnk6HZ/gn
	eCN4elUq5I2BEKDOb3tduiHH6E4KSHsQbfNKKP9+PJ9r0C8NCEad9h/ijmL6dXCdkLGKne5V8K5
	dyhsug8HMvKhBCxAgtYsUnW0mL7bgPNPlBToFTiJFu5vLTTWlIuBWb7T6yTjKrXXjZflNwYNtbP
	klg2xA8mEC+m3GXdbnGL4JdGKAAou4lSlXMHme2IrRjxmQnw0YKirtKIFGyplTMhbsvNUW1xZJn
	sQKJgF0oF5mdjsIhB4xULL/XYK6PXNtF3UEIE5w+hsg3LBDwyisgnbTvPHxN+NyR7fIJ2QTas
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr15972197b3.32.1796848262625;
 Wed, 09 Dec 2026 12:31:02 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
In-Reply-To: <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 9 Dec 2026 20:30:51 +0000
X-Gm-Features: Aa3M54pjOjiUjJe4BJAAUTKsvof9GQIkrEMJuaxndH72o9o8uVPZTw7G2mYRd4A
Message-ID: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.or=
g> wrote:
> >> Which part?
> >
> > kmalloc_nolock :)
>
> lol. Agree. I guess it is in some ways :)
>
> >> I don't see any new concepts of failure modes vs existing code.
> >
> > I hope we can sort out the rough edges.
>
> 100%
> That's the goal of this diff. It removes one of this rough edges
> for user's of kmalloc_nolock().
> Today it can return NULL when another CPU holds zone->lock
> or n->list_lock. It took long time to debug in production,
> since it didn't look like lock contention at all.
> With this short diff that rouge edge/corner case goes away
> and spurious NULL returns disappear.

Following up on this, should we take in the initial BPF-side
adjustments and look into modifying
kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
and making kmalloc_nolock
more robust are orthogonal. It makes sense to use the least demanding
alloc call possible for a
given BPF call site imo.
