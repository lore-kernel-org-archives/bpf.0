Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160358;
	b=MMAWZM5232+IqmMFqIC7UmmhSLE59zkFt/0vq3XITwIAKj5Zvr/wdOi3YV7zUObtoWWo
	 ujx23lwcrb5dCjGEXz17AmJgvWg9N+heRwPyGv8TiGSPOoEYnifRFE21pDzyt4ksJZkWT
	 ppCahNddJmBRPsf4zA9vt5wrnFdr8E3WnSpTRkLrYAEnqNLJo5DqJV7DyQT01CPX3BX8i
	 cxlw7+3DGlke+8y/RnDdb5znYW+TrIobYn1/ufYJ3rk2J1RJ7RLpdU6HdVOVbMi9SGovM
	 Qd/Q1Y8VDOfuGL0SgTnPhVNZ89F8YnKXEWWxybmpWBRwiEOshCHiQassPhsv4v84tqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
	b=Ujy2qjeSh7BHuFcTSLruQzVmkqJL5s2aD6OckgfR84rmywsqkzdn2OKkkvkXclbt7jMg
	 zMOClz0o/dtg84Qak9kWQwc+CqmeUGkvzcojiXB6ZtBhddaBWP+Rk0hQMB0cITh/tx2Yv
	 mB88FMud4wtb7jcmWATHtEkt+uXajQcCy4igPKB0qMXU4EhYUvz91j8FBcgtEBT42JiBM
	 3awdQGhL72PDvrJtbYbJD4/XqxHUagIP69dLpUYhrer1maNHO2c4LMizekKnK6FRTZLkG
	 kxBLl9cFT59KvsqwO8wjFVE0sao0q3xS8SJh9C12B5Caq7Efcu3Cwf4NgzaPpqhGySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNuuAEjb;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A296606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 21:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A296606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNuuAEjb
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso5157012a12.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 13:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160357; x=1796765157; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
        b=eNuuAEjbvALaoBcbuERBelLfFPoThulU/WFG+TTBSSy8zotjz6SWC5pNvyd0oXUanA
         3v/tKx6ouqxyotQKFbLpzA5BDRwMWHAVghYtHZRDvodT5Hu+Kmu0WsH521rxwdD6pRIH
         0awxbd5uHcOxLwxWKtqMyrHA4vH7iEH8U+sObeHNz8+fIy2kUwHJK4C+Z9WVwMzNI6W5
         RpWG71hGnfcg9uuobWGw4l/3GXYZnoqYJKEj2PUZhY99DGBTm5CyEQDBmwQMsn2YJWKF
         MgPfgrJ8MllYGt9tS3XPvb5c/Qd7UOgirgjeVrBT3p6kCwXYxKZHS3loDagpl2YVIeUB
         JcCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160357; x=1796765157;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YeL8ZhcGOnNrSKytabC+BR0t76VnE2cHFWOJqIRWWQ=;
        b=LJ3CSrEMVLcnlh+Jg7tB5ggr88CYJt2IKH809bdaslY3PY/s/6A4YR2kDs3CAv3aMO
         T/GPx7+lpQsIvTVfukdmyQ0KJR9mNjmWLLrvTEWVloeabJJiZtfvRcA+OLbmzC9rXUZK
         AQeK51Ak+ya8VUzcFvOtIWPgZsdN4qaWKPoCqWWOKVUOa0WVMZj+TLC/ygqfXIZyUpyo
         BRQwIteoCTtCmPbiKJfnh/K992Z0jxl5otr2FOqb7gInUb1HUZMmjhXSbQW4a8S541B+
         MPi79zuMFEzQp5JVgkLqcVhqEzsZsaW6ztD++KoG91Bv724o7uHzX3tO+gQZwKEXG8IP
         Cy+Q==
X-Forwarded-Encrypted: i=1; AL+hErFRHYwPvxhOi9yMNZGSTGn/5XDE7idcWIARj5sky+RiikKtaYj6VbahNWl5BiCTDgzK4yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lot1cIQRTyUg+uEzAtmgfuDXJHTNWuBTZxbHTWdrJeuRNq6+v
	53MRcPKL4x+aGfDOuLi+aAEAKwB4loawOtM4+DeqN4N0gxVAffXOFHYK
X-Gm-Gg: AZFdTZcj2X3tUZPbg7bgWYfZxYqdQHY3V7anlOl2amlYvyh2r6t7Qu/yiiEIHtKI4a8
	RQX9wYSCXeWNmn0zxmbRaG1CIXjIw93kxc88WvYtm4rZYQyD9vfViP9lIbRzrtsKNYKXbAi8U4R
	0XSzlc9zV6lUiYqQwfh1jX4NZbaVBov9kBJJ9WAH811yQvJoR4P0SoO8WB3cSgAvu7y+/aPuZDw
	BbYLSvBMYXpZkzGIUAmV3+pFdpeJOkqd4NQH/V3H/+AqjurWRkJDY4lbFm4xj0rl1OCGXE9vhpZ
	KOgQF8CIerN42YKNndyssSX83BSEAOXx3VEQbN5+51OmCGxUOUdpZOeqGwJh7WUCvRgBNcskvhN
	bGgNs+l8n58SD+RFppS3N47Dw0Phw3/zkLIQpuTSUVGy806EwME9F0msVjd2y6DA6Tkd7aBPo+b
	b7KBJ2vIvssWxbXaIr0Jk9HWrzrOGby7Mhkp64TMh8YEHs5L8lbY3Bji+oPHtyZnGW0rSWSQa+1
	QEiSqrJUhLi3o/dLVlJZAfzt4wNcWJp9mIEkBuCvugTQZaZjmLH7EuABRkpiriZE96fYpLL15M8
	0Wbd4jji0FJGyvmE+YPxfAyHjslJj1w92JOHJcUfYQl6t9R1/XzxYgsdgZf29mbbGf/kzFXtqXT
	AlW0a/+0GRYUftel03NnGClUepmHM4K8IUTW8ejdy3UU5uv47EycXzNA=
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr37882394a91.29.1796160357151;
        Tue, 01 Dec 2026 13:25:57 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm60628628a91.1.2026.12.01.13.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:25:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:25:56 +0000
Message-Id: <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com> <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com> <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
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

On Tue, Dec 01, 2026 at 07:42 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> But I agree, in its current shape, the tracepoint really looks like printk.
>
> What I'd really like to have is a structured version of this, e.g.:
>
>   event_monitor(state, event, next) -> fmt "state x event -> next"

That makes more sense.

> This however needs me to pass a series of strings to the kfunc and the only
> meaningful way without exploding in number of arguments is defining a struct
> uniquely for this purpose.
>
> There's also the other issue with NULL termination you raised, so in the end I'd
> probably need to do something like 2 rounds of memcpy to ensure data written to
> the ring buffer.

Porbably no need for copies.
If your names are in rodata than __str suffix on kfunc args will do. Like:

  void bpf_rv_da_event(const char *mon__str, const int *id__nullable,
                       const char *state__str, const char *event__str,
                       const char *next_state__str);


> If you don't have anything against using kfuncs themselves and passing a bunch
> of (structured) strings, I can start drafting that and see how it behaves.

No objections. I still feel you're too attached to printk-like output.
You could have used existing ringbuf and passed binary data to user daemon.
With event_monitor(state, event, next) you kinda doing one step in that direction.
