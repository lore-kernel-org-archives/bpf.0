Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101585;
	b=AEmRUWCARUiVLgRhOt/8WxI2MMljm9XnupfHLCA66OQABAAxYgqbo0SqbAZh/0iP3Vwh
	 8l7QzMw4sqJaQZePjtM+WXbI6IIDYQFwj1xjTqMd1oD3wlK6GLw3/Ntb/9jk1fby8ng9e
	 oEcdsmzVruIbDvKNFn3RXg3iRygb9t5MA234ww0Ni5Ba7d0pkIR3SQiwcz3XwD/cOUEIy
	 GTN2mswgjh3E6+oN4NzJ4blRWKt7XLm64lKCwkdj4L8Skfsd7mGmy69iWZ6Ysune1D1yV
	 w0XP/kgPJTFkd+v/lHQRqFd+IcGIzl3tlnWG7YE9nmlwKo0idcmmO2HprVrNfzzQxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
	b=JfcIrMp+FVSSGQMInf/KaowIrHmAbMOPE+XQZw/fRTf4bJZ/DvGbJc91GYepDW382QgF
	 TWSTV+NF5t55zpsuam9kvzMsIoPgpKBKSNy5IqmXmh5ZB7WTuXPQB4OS6NES79ADNvasa
	 jTUt+85hmN6CC9ljxiN3iR1r5M07xOfB/T8qsGZTzpgFC6HiO2GVRcRKwIIg1NvKT5AYn
	 5LpEMAAM+A3cQ2kZXXMnTjrJoTcQ88ild2e6mT0FWpNKDVgP7oc+haKWT/kEVR50mezw1
	 86jcmRXfrHkjudPHaPH9LzGhYTZJZgOBBWyj9km9I0s0lgj3ULlUJqJjULsh22n4aKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8AC606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6385397a91.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 21:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101584; x=1796706384; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=FG27rbwbMZmqTJAhoUIAWNl9dJZYzfFwCWFUjpYoP+e+pvP8r+RSiiPZ3S/RkQfL3K
         +Hy0F4b2yWSqUVSptEnlXtQbnM+PkfkKKceHiFnXNbUFZxeAyJTTW3EtEcSvyp5MZGIf
         qir5mtlYXIlU3B/pkQRLCSzPfP0zZYVvAP0F2Gq/SdRwpqXS3kmgAXTs6cVhSLPJGOYO
         PaMTpFQw2+DAEq79ybKR6K2g3t4I/lLLEtYuz+kwqGRvfXyZ3GeGWtLyl7ERhTmfHgWB
         LOkZwkIjZVuldUSvwaRUB2wTzINu5nUxYKOfNi9vNDvqX0R1SmCGRZEk5gZEUI2f6t/I
         MhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101584; x=1796706384;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=xnJofciTgfaBBoNTKYyXWtSd1cMmCbL6XzHinB3rv1oWeB4sqGMap4fb7896V6s+gk
         FGoHNMIRkaXLCAhgXddUVDudL1LMSJ+cXjx/8xJMhjjIybUGYBG6mznkPxX8+kAvc9R7
         pyAnrkt5WOFGm6qUuSVAKnMqeATkEmEBuJbX8DjrVJYYvbkANwzHVbdGGr1QiiuSS7bA
         5ziJzvqNxQtx/Sj9JAsvhKmv9H/lSmnIvtrIB9VjAVxodlrLASGSKMeN0l1fij7ejRzc
         aXQ+Fb+FMLeQVHWQzIzq4oXBOIN+kTuvdfsPQEgnsofovEFi003vNJn+1JsDGiFWrQ1T
         Wu3g==
X-Forwarded-Encrypted: i=1; AL+hErFJIo4aRIJ3SpmblkHPBFZEL2qmO2IKjcQX1lf5lPRE1FBqx1nGEwpLc1waZV7DljiDqzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/TbYfStpNRW4HW6TVe8rog3k28galN0lcUC/sUJqJR6BW112j
	06jMciphLy2ErUn8qDdD5j9bdUbSF7q5cfewn53pIHFoDP3z896nbh6p
X-Gm-Gg: AZFdTZc4X8fZVVWWzN3e6WeqDqVOk71M7jWwAR2FyliRDXAL0kZuHzaCpGcVBcktv71
	1zmvrGnmkXm2xlmVJVFa1qv0EYLLu310KRXzdmkoSQe30E4gcU5tkI2ePFxAw/EJX7HhsAV3672
	O+6+OqDyLMAWS0nLDkgAeZxCy+MP5owxScx2hktkPqONDAE6aK47UgdgM9s8AEsmOfJaC+w8bq2
	Jfj0FJ0xZ3u7CXTjpVFWEit8GocyjtPatlXMrzRsx30y2mtfCksOU+VURHAjq6KW74lKoJQib/r
	85RlfsygwDYzk9EkPZSAipccOylBrvJkfn6o/DvR1A0g2Cj5z8zAq0XFHE9ST9Gb984us/WaxjD
	4IJG1FNHEW5fUe+cH6u++RSw/MGFMw4z+iSoa7t3O6K2CnSeHPUdOItmmosf0YxeNX1+9+t0BnX
	bKm9tdvNtuSfW3sfD5MkKXSq1QvgKR0G0FpGgh2tOq8USGk+O3BDx7pkbQKFPCiHAs8LhFNqyLY
	4zitdCrojuE7/7BQ1oNeclWrXHoTLh2DuWoULMXIbGVtuDLrUZj3Hnibm32T2zpp530FQ2gxpCP
	0yG9jpwmlKzFPxUxT0cWhd1Jvu+Y29dUwz75m2RnyrU+FC1taD5R9VxZcDSzjuiU87zF76k7RRr
	ODEiC+zpoAlnjiHZ2O9ARiSfLGdeQANn8IkQ=
X-Received: by 2002:a17:90a:e70c:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b41cafe407mr37970536a91.47.1796101584267;
        Mon, 30 Nov 2026 21:06:24 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm58322987a91.17.2026.11.30.21.06.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:06:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:06:23 +0000
Message-Id: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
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

On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> Especially the events channel has the potential to flood other bpf_printk
> readers, I'm not sure whether that's acceptable.
>
> We can apply filters for rv, but then any other user interested in bpf_printk
> would need to filter rv out.

Well, yes, but one filter drops them for all trace_pipe readers:

  cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
  echo '!(bpf_string ~ "rv: *")' > filter

trivial thing, so I really don't get the idea of introducing extra kfuncs
to behave like printk-s.

> If the amount of messages isn't an issue on the standard bpf_printk, we can just
> use that, users are going to need to parse strings either ways.

bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flood-proof.
Last time I checked it worked from NMI and from page fault handlers where
normal printk isn't an option.
