Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195980;
	b=Sh7/4YIvksrsst7ZNh2sVgyPx/T86hh4EXTUUJwEVjfcK5M51Bg7xtm/2IFZRuC6GIUV
	 W3n42KvcjtZTMtM4UX7nWQL6O9p86USG8xHIfT50+67byc3TTA8v6SDTLlbHr6jEvrCFO
	 574FMCEiD0sW9aHVaF3pAoHcraepNxvRXQGuj/N5/GTwS34zWwFqCjLvoGXHc+Y5Mztpj
	 KZ9U3WNlQYzT9Ik/KBzUptnx/ooGFs+zKxMOW7BXfx3LyyBtT4XOGLng4VVtXZ6N56Uya
	 LojP9YsQVmBisUJ1Lcrgur36bhvyKCAxKwSi0UdrUSQ7oDJ/r1hSmBhUa4L86fvqgbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
	b=kjJqug753CQ2N11DTJXXk5r0IyWrPkTEcxSTSvcim0recWhc2rd3PN/X6aBAIDiSWVTS
	 iEd2hoBb+jnnQh/50fYP9eaQHsVJjiQQpPT2sIj+LUjaxxgy17PBSiWRQIaNPZhwXz+/x
	 0eD0pYbWQ5mtmRtcLQwvIXRruRrnhzP2aIFvC7g+vjtJ7r18uk+iPZ3xmpN10N0Onj6gb
	 cp4TH4HVTTTmZb2qjW5Jiap5fzbxNEiOtceN/+MAN9JE/5Yhf5YGBZJALPpcFKfTfnuu+
	 c3Rw38cR0F/1PJflADdtpTx91ldjJtRuurhhmFiKIyrAaz/FlBnRy1areUq6PefcuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OKngqpvp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z6j+EROS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F5B606A32D
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 07:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OKngqpvp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z6j+EROS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
	b=OKngqpvp61o2ba139FW1TMXpO2myTI0xdB8HIBCuwHSHCtaW6aF4wnJUB/YdyhBpJxQQ4H
	5+l1JefWjfUxaJKKiJnOfLK6ssW1N3Id5hD7DDaZjP0nk5L+AKQfGHDDjJ94/lHQyzhCFi
	OIz6neYE7NYJaE/K+5BDUSN5z89PB5E=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-451-MkFXete5Pietn1MJnboh1Q-1; Wed, 2 Dec 2026 07:19:36 +0000
X-MC-Unique: MkFXete5Pietn1MJnboh1Q-1
X-Mimecast-MFC-AGG-ID: MkFXete5Pietn1MJnboh1Q_1796195976
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so106575495e9.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 23:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796195975; x=1796800775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
        b=Z6j+EROSgyc/OCxmgyvJYeH9tntkOS4HpK9Bupf1h6Yy6l0SeDGxaeYJUscwhWxFpO
         9D6yG1bqY0qcEcELfZsmRJq3gfFf55mCTK0H1jNH74IIyoyuqNBGuON71pdYS5mkIkEs
         k4qZiQ/5FzHwBCwJNV0670N5Rq/G5hlJfdPu8xACmDBFwRqwu6GoFzUJ3RmGuonokAVG
         JbIpf23LvOcGSutM9/QRWHF0Riqyz1IKZuG4QBWqYMvwQ280/oc0OT3mKs8BWQE2o3W7
         Svm7nnAjLZKUDxkb5+AuwMIIyKoxqM3eRyiM499qh2I4+1u3i1PW0g8x2MrHXWbMS0qG
         1U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195975; x=1796800775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqepqPcS8grCDkdu5E8MeKXjDJtMHoC8ng5vcvFMN0w=;
        b=iCNHx+Ntdm4Lc+wBDRuCL7FAW+TOhVKfrkzSGkM9v9YMHA9ORUIfClzakaagiZu+dK
         8xwE22Dq+DtXR9McgdtHaPSzPFquvsm5pNGeXksV34dK2VF4DZoGRJWYd3+Zt2BX7H/S
         3S35IufVJt1PdUkOl1Jw2OcALUHqaFaffbcdYOb5BJ2rfFpAEChBdO0HRwNFph7sGmew
         0JxDcR+FOTfzZ6dZ7+0SWTOdWT1TkFZW8ls+LQUpRY6Rr8PamsFIIRbjH1TsycC4X3TQ
         b9Z+3Oni1W8zeESb6jP7wiv4iPlFx0HcGX5YpUrhDMKF05ra3cR0ZN6th4UFCF3QGxER
         3E4Q==
X-Forwarded-Encrypted: i=1; AL+hErGr3OcG+vVDmJr6wuS0bzSLjtY8KfJoeuwRmCcP1gJJNlB+dD9ap70tE95MCX8qXWKg8iQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xGnCvpW7T9mLLM4M0AB6Pe1mMckrObWNG3I6r+CPVapbRRAPR
	GMGBkIMFGFnA/wukP/8y7g7LdYNEksiUpi6rrmPVHmp6bjzAJzfs5EDOxhWuVuqcpgmgQwkuC5r
	af/zvFMO0gNveRWQcF0sUAPoHLCtPhl2VivQl7WdVZrCVGl+jP7c3YQ==
X-Gm-Gg: AZFdTZcjsr3T6na7P1r5hLzOGazB0k7PY4w5YyPaqBVzgFJTIYKyODnVdA8zIIiC9fW
	zzJzkf0J2qbROkIWU94pgHo7oqMlQydkWXgdJrB3H/8Zq67K1dzghfo9zFc5mUCubrQLtH/AHJf
	h+TAFdquUpL81NlVhyZL88NvGvA0FeKWbyVwZ5rEL3e3gDj5gG+wmTQtwxRz52aq5IcUgokLu8/
	GYG97r8UH62A46uj5PbNjLk+YpGuefCNO2UVqYLk6hF1zq77WB7aTYw8e30enN+ukk3acmrk8M1
	fzM8PAW+vavJYxdeRSFBm/b29hLLALhoYQbkSWDAzz/ZGZGXBpDn1UOrDxozQTWaQMpBpsUgKXw
	k4KT4Lf+1VEx7qRHHJX79Jy4SrKyKIzKcGXtpUHuxVw==
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr395699095e9.15.1796195975424;
        Tue, 01 Dec 2026 23:19:35 -0800 (PST)
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr395698745e9.15.1796195974846;
        Tue, 01 Dec 2026 23:19:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm1033697625e9.1.2026.12.01.23.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:19:33 -0800 (PST)
Date: Wed, 2 Dec 2026 02:19:30 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261202020853-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
 <20261201192254-mutt-send-email-mst@kernel.org>
 <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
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
In-Reply-To: <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>

On Wed, Dec 02, 2026 at 01:19:59AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 05:00 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> The sysctl assumes the same. Its default is 1, which is what we have today.
> >
> > If you feel changing that to 8 is okay, lemme know.
> 
> No. Not every ringbuf is a stream of samples.

Right.  What if I limit it per type or something? Can make it
palatable?

> > I mean, I can do it on my box. That's the point. Currently
> > bpf can only have the universal threshold, I want to add a
> > per-box one, if some box is different than others.
> 
> No. It's not universal.

It's universal in the sense that the same bpf monitor is pushed
to multiple boxes all over the place.

> It was always up to bpf program
> and explicitly documented Documentation/bpf/ringbuf.rst

Shrug. I didn't write this thing.  So what can be done about misbehaving
ones, that hammer the box with wakeups on every event anywhere under /?
Any idea?

-- 
MST
