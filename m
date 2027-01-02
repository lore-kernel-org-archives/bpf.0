Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896864;
	b=ICkxNzosUqRZlssavoLz8QpVnb7T1Om9DWB9vvvRvXCEFxAtmaqNZPB4LbWU/rGsePok
	 An29SvWnb/SPEpAdE2I+2cpUjV6Z2HdWVkoSAKYtdF9eRkAOA8FvomNrkzvjn+hfFjc1+
	 uBmb0RMAzQynpFlwb/ZEn48/iTTj3iJevQun0bK+EAvRw7elbihe4Fa3JoKN8kRI1b51y
	 i2S9z8reYHYWuyQU+XQU9UlMkZtAt3qRBaENMfYSFFvHgYzbsSZxFKZ/2CYhPUECfnEgJ
	 hH9lQFYdZm8gJ+wfpp1u+hb5FYG8OV80cRysXWPEZnnlxemkRpHCkXZiYJKmc7cfTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fz3AxiueS9ZHCXoG/T5IDKmDJ2AXtXOvURhaGxm4KZw=;
	b=qYcHg6hArzV+KxWWiuO6hfWYrhZg72/WV+nmEZKxQ5/tOdNOdcejLCplP/FdZfygtZd/
	 JHUqViIFhskAX9u03f8fUKhQ/Zy+H/uO8nyaeXfIIuikj+N2Rkbz1i0+M6ivlg8IghDtB
	 HCxMMbAK4nKMF4zPrFKIrq5eAZ6lMSbEr6pRDP7w+ejI+CvCxArQfv3WI6KFe4J80i9b8
	 4cdnYmH1n+Nlhfxy5p89/j2q0f9KmDEcvxl6dz06C7ixxBYjWZl+v45FYwvWEkwIF4T0f
	 Y1uT8Z/kd0L1Zx6n+Qennn015ubhWOCxkzF/tROb4ha3PFRaudZmYKb5QAEXgP17W3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahFlhRj;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A6606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahFlhRj
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-520a0ddf386so3200944fac.1
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896863; x=1799501663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fz3AxiueS9ZHCXoG/T5IDKmDJ2AXtXOvURhaGxm4KZw=;
        b=XahFlhRjZPyMfxrLHGKIMUsjY0EHlp+iMlaZulplHG2gZTDNFadCxwEF25bpnDBuR8
         16mFf8mzNOz5Os049auGgNupp5NOdkRbm24vXLtrLOUvR0hR+tSceqSYc3yGEsm7x2cQ
         0LIb+dQocczXcRHxIgYc5okUt/DuauH2sCEGx9oMlDZu02Mlw4KHu25b4dufaH+Zb1pm
         zFcgOUQicIpukWy2JZoss0HchbD400hg58d5iL7hhIfAgdfdms1F19p5vfmIk3B1KrkW
         exMCmKIuejTgMidEeh2ofDr59Z2LziRvfIfN/hiTN8XwGivFxPDTGupoX3cETf5WF1UV
         prYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896863; x=1799501663;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fz3AxiueS9ZHCXoG/T5IDKmDJ2AXtXOvURhaGxm4KZw=;
        b=AUTzik71p2tm6N77YjXEpSHdzDSrBG+XB8odF04+fiiKqtqNXip+BC7V57eph+BZN4
         gBVJkZY6ko5SngBA2LMcOIjNHR4SEN8XHCZEQLwrHi3dcM+uzfPovQi3uoZU/9SFi+RS
         YvYhjvD+mpdeLZx3XdyG9vL6UX1qs1tKiAJbLdDieGxOj7u0LKX8GrZATcGPLnDHBuIO
         LuITmvs0lyuNAp4rZNceI2NFqAYnd9EDvr12RA3Y2hEQILTfytYdANr6xl5ZLYMTae9X
         41K8pC54/79nXKCq3nlBPmgdnK0v6rvAZHAErsua9MjuA8JVozL8ZcYtJQg9KgegVEMd
         4jMw==
X-Gm-Message-State: AB4q+uHyV+GO6Qhx11RV/bmZnFOJ7CPJnQZsBidKl4nDnHnfEn405uDc
	THesI/4PbpfWMaJtYZgz/Co40eWYykNhUCXAxU7Z0hoWzsbCvopNataP
X-Gm-Gg: AZFdTZdC64rR5pgkPlfLg3ww9CZMo5yBHmhq6Ia/V/BNLAOwnRR2/ybyVi9ZNTl6R8f
	6UMQMBi/Zh6TzMccGHAuEJj8xjwCaf7nJct7wfhxEh+TkOpilaQn45hgCGMTc7tosO7f92ZSkib
	UuZtKG8rmAob48tpERjDonAjW7n+TWo42yqrgVVktl8Sw94jmdxsmN1++Yz1KZY4RNJANR9lei7
	1LSN/gTqfPn4EuCRcC0OguQVVU1YkzmAb3jAEUJd6JtF1EFy+OpRDmmAfo6MssjNc7DPrAhjPXa
	RjOqelEr2pc76Rwb7WZRW63mY0rigw57z/DiGWdMq5c6J52odIqHRmh3pA5rBE4ANmzrdCY2Qdt
	B98jo7DMZmraZvFE73fkX8c6voVj1yKRCwfPNlE+9p+BxLHRX0PyNuB267ndW3ZpQGGFggFZtBH
	lf/dDn2kyeyKr81akv79spn26MRJCHOdIvrQD7jq9NpgCbU21/TO4jIkEWQf9uqsWM2hvQjMaNU
	AtYsBCN5hLokiJPHdQuAOxJZOz0Fg25vQ5oPpETiQ8lqGYkXO/NK20GEs+r68yIyGsw9SunDTOK
	L9hvvFAJ+POnl0Do6KzaR3M6cWBOF/my1F/dFN19LCtoZjqxlcVLDM6VVrZ+xP8LQhZV6grqHHs
	C/WleHWC5ifs5oOU/Uk/5osbcUjkWZY/U7nxguKUy8OAYvMlnhG7j9SR70giHY4ss9ZO5ubaadp
	1FVQ==
X-Received: by 2002:a05:6820:310a:b0:71e:299:a5fe with SMTP id 006d021491bc7-73ac8a16affmr27182676eaf.76.1798896862822;
        Sat, 02 Jan 2027 05:34:22 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:7::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b830ac7casm27321215fac.0.2027.01.02.05.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:21 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	andrii@kernel.org,
	tamird@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	kkd@meta.com,
	kernel-team@meta.com,
	xukuohai@huaweicloud.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org,
	ihor.solodrai@linux.dev
Subject: Re: [PATCH bpf-next v3 02/10] bpf: Keep an overwritable ring buffer readable while it is overwritten
Date: Sat,  2 Jan 2027 14:34:19 +0100
Message-ID: <20270102133419.801732-22-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <7ec5df9e4bd30faa8df20db20bdd9809f0b29cc4a57dc43130f86e490f20dc81@mail.kernel.org>
References: <d39ff622eaa10ada9bfb0a180e3a5ec6a97e4de5.1798645332.git.memxor@gmail.com> <7ec5df9e4bd30faa8df20db20bdd9809f0b29cc4a57dc43130f86e490f20dc81@mail.kernel.org>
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

On Wed Dec 30, 2026 at 5:34 PM CET, bot+bpf-ci wrote:
> [...]
> If the consumer is sleeping in poll() with consumer_pos in the middle of
> a region that a new record overwrites, can that commit skip the wakeup
> because rec_pos != cons_pos?

Fair question, but the consumer can't be asleep in that state anymore.
With this patch poll() reports the ring as readable whenever
consumer_pos differs from producer_pos, so a consumer only goes to
sleep after it has caught up with the producer. The next record is
then reserved right at consumer_pos, and its commit wakes the consumer
up.

That record can't be overwritten before it is committed, because a
reservation fails instead of overwriting a busy record. So by the time
a later record runs over the consumer's position, the wakeup has
already been sent.

> [...]
> This was raised in an earlier version of the series, asking whether the
> consumer should also be woken when its position is overwritten, rather
> than only when the new record starts at that position.  I did not see a
> reply on the list, and bpf_ringbuf_commit() is unchanged in the later
> versions.

That was Xu's question on v1. I answered it in the commit log rather
than on the list, it's the paragraph that starts with
"bpf_ringbuf_commit() needs no change".

> [...]
