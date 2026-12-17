Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542216;
	b=YqO6CLm0zRQzsUr2hy3G8/OuZ4z6nrlpXyBOTGaMsEz38TXNnVIu3Lj8QyMvPDCQSRzz
	 Srol2m4S8f41uFJK8da1aA4YjRBiH9rMVBlGB0/GrNTdjgGbCHwjEsHio95rGR1ztah9z
	 /yRlbQ0bOCtYwG/6yowA7P9KYy3GGZxlFZZwmyBD8DeOru1PT22ycfb+PR1oEDanjaNSy
	 l/SD1whjRDDp2yt3JDPlogW7vwnhY2TanR69q3DPnkaOMoxqeybOUN7N8BsjIoUM29FmG
	 M9ohnmcfF72vmDD6Theb4ce0VpsS7xEfIDf0xuPRAAVd4N2aC3gy+3mW87SI0zWI4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
	b=rF65iCyvp5Lkc7FB4PLMCb5PhZBN2VFpqg8VuBHwZIK2ezaGOFEe7+GEIWZ1/M8aFPDK
	 9ORVUFctD0lAn3qaLjfKK5egSHMbE+LIFRf94lB4MWuxZ8QYmPx0QB1cv0UJSUE7L9zNh
	 Ev8gn4cUDLJqU5/KJkA7h1C4t6UYVKD6TFgCZTaV6pbf9n3LWXBcPxAeofWaPBNUb9uw2
	 Bmdelims2BmLeBj/gErwJuYdwtB2mrZCG39c6iNVOydblcMYNoPhyeXflg4+VacWMX7zf
	 ac6yGC1GKFB9TxtMDheoUmdFF9FsypqkZDLgKIUJta+NJpHltl6kOC42MCpA6+DrP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAn2m2Vc;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC75606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 21:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAn2m2Vc
Received: by mail-qk2-f11.google.com with SMTP id af79cd13be357-94b33759afcso62855985a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542215; x=1798147015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
        b=oAn2m2Vcn2nfa9Kn82XFRgF6v3Dk4/u2NPy/QiJmdvNlxsZaPrg2c+cSMTYTuvGhd4
         J4ezo8//VdSSat3K1K1HbwTHhsebh2hqtgkxzQJihPKRoMt8R1SVseCJ8c0zOP47ZBne
         FmJw3dZ3M0JqxtyIWXi5ScB3bWK5HM9gEvIj2GZQi5SVgMzVBU2CDsHKxIu8+yyyVCRH
         4qyzGWpJv9EzECy/no+zfYVV5tD2u8AWJCipqrjud+9UETK5UX+gnJoaJaTzVIurIXxK
         RwoLXbFFQxdcCpeNQNdzifAzmC+ef3im7NBGAU1z9cN8DFZR6CJJd6unkXIJGOo4n1MM
         QPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542215; x=1798147015;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbkVl3XyBd38cZEaoE+a1OVRRpy/FbvbRBQHLtduP5k=;
        b=JovfeXUv9XGKAbfGMaRwR9B8XoUXqZsIx/Zta5UEsWk76eAEjnGHU7nbe7NIm/tTn5
         iV1HRcaBZYyH1Bdhbd+AGUfpb2uUc5njMz28Xy5KdhP94NYuP+jyZACfiz6p4TnEs1Jl
         jgOukXjrA+3Fdgh09P9CXAoVVc/v8/yu922wVoKiwep5rgoSrUixKGMuNIvl0SgMxH5S
         J3PuRDOVGjDqTOqD4eaZRosF5eF8g1ALwcrTnX8SyzA0JoAE3Y/6zdyaVZNhOfREpKov
         02/WJ01zc1yPl2eSWuLKP1QTqM/3Zt4X2Qu2pRrsdP7UNMN1RnwfaStwc6vAcp8Y83LI
         rVIg==
X-Gm-Message-State: AB4q+uGN5n3vfvSVOqC/2E1/hv9CUI7WDw/gIqi2jzMZK4mfk5IQ9FMb
	0Tcu1O9jnpBAm10DCK4Lkjs4g914SosKSP9HlOEKKhoP9WvHZ26BrKw91pGrAntkiQ8=
X-Gm-Gg: AZFdTZfW5d9kQOurNtWH8e9VujEiabJYejTda88ndLYwlVdmbDn8w2dN2lwBZe2XfSz
	UKCv8QSZPcTt6KF0fPBKLS/QZXeizzRx0NY3gC0vdWmRaW49DhfATVnwoWu93OJrJstKifa0Xf/
	HOFRzE63YN89ScGuKGIZwsim3WyE2eNStxhAUvvX28K/0vPCBhnV5mYM/YasWE7I/sdIYH3X2e6
	17YId3zVT3fYN+xF/lNkpXvFMxBwfqmoi786GUxHVyP0tnsviGm/9CRiQWHEDauO4B0TeU7ov8/
	KbY+ICG1dGnX29eJRI9h09oZywRmnDI0zEsJEaC/JjEAO9M5e0TDrHwvQyBeAfoM9LtIiX+kJEy
	7SYF+GF5k/5YAym+z6rE3/mmeHs24TU93tUehr4d/z0NlEdNec/mVQPBMaFd2CbZ/96WH2/9z5m
	/zX8EFinq6NoMq9CwXlMDWuikjYu61ZMfWQ3vGDf9Hk9wT1ck5VeQ3FMO2fIX8ry0WEGtiUFLIw
	OWVKlv6CFocv05OJvT3DMWxndMCXcySsBAs3miYJqOhijDtMi8+8MdOkqaDqN2G3QFMlHhH+mP4
	QAk79y6MetWA1Yp8Q7FttIJzeTkTAGmNnnH9rTzeYj2T9rUBMwKzMWkXk1NtdFdEI+2lrPaCn1I
	QnUKBcgIynebo/6h/Xrg5LRnnCrO472O2c0Cd5ckJhnESo+97q7xKQpW4AOY=
X-Received: by 2002:a05:620a:bd4:b0:949:9cf0:badd with SMTP id af79cd13be357-9504ec57144mr21741585a.73.1797542214922;
        Thu, 17 Dec 2026 13:16:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm453898285a.39.2026.12.17.13.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:54 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 33/36] bpf: Allow timers, workqueues and task work in typed arena objects
Date: Thu, 17 Dec 2026 22:16:53 +0100
Message-ID: <20261217211653.3274108-10-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275815@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <b3254f187e16f836c2b3840a8f299b3a48f7d292.1797527076.git.memxor@gmail.com> <sashiko-outbox-275815@kernel.org>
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

On Thu Dec 17, 2026 at 6:47 PM CET, sashiko-bot wrote:
> [...]
> Should arena_release_uref() hold arena->lock across the entire chunk scan
> and cond_resched()?

This is a cost, not a bug: the walk runs when the last user reference
to the map goes away, and only over the chunks that are allocated. I
will leave it for now.

> [...]
> Can an already-armed timer, workqueue, or task work callback still fire
> after synchronize_rcu_mult() and run against an unmapped or reallocated
> chunk?

It can fire, but it does not reach freed memory. The callback gets the
address of the object in the typed arena, like a program that kept a
pointer to it. After the free that address is either unmapped, and an
access by the callback cancels it, or it holds a new object of the same
struct, since the layout at an address never changes. That is the stale
pointer that typed arenas allow by design, and the same as a callback
that runs while its hash map element is reused.

The pages are freed only after the unmap and the TLB flush, so nothing
reaches them through the old mapping, and the async state itself is a
separate allocation that is freed after a grace period.

A helper that the callback calls on the unmapped slot gets scratch
memory. A chunk with scratch memory is not allocated again until the
region is destroyed; the log of the page kfunc patch describes this.

> [...]
