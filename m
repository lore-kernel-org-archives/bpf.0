Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751241;
	b=RCarc4XB4UM/NHPykGllNxvxBt0981Kt3GTBZkQGpVhgmrjwwyEhwAu2nh1GC+aG6SR5
	 YZnC3gc/YoGOomBzRPH8uRHo7AIxgv7zm7q2ykB/GUQ/+t+I+78IgLP0oMF4VvzFirGLb
	 g2ObnbpQEBQmG/Kjh83csStJjiKnY9+3y18ILooQWvigh4vwBpArHUN4z2dg58reH8inJ
	 iAD6C/jaJsTbB+36VJVFwV8EaAiEDoNcRPRBdVWo++VH/wTKAuqKWjWyE9d+exxlINlAx
	 Mwuz0oSKSb8/5ELJFsAZKEQq9RGac7bMr1lsOIn3sgBJ6OxIAX4stBFw65RP1IC3kcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
	b=SWxR2MY/teLPqPi3TmQkxmBILijB/6Hd5DvcjUYMOqBfiuA4vId0CfQePJ3Y3kQU3pmx
	 wkXt1bRu7XEypjimsqvjT2RzbhpePhyzGJMJIkV3xXJDbuRXaY2ffVhzefSV4Z3GgP+Iz
	 Ut632npTeGicOA9+9k0WgnW5+1Dkdl/dTUa0qImPDZPImrIOPMhiCTi9RZNxRnW/nAeJq
	 QoRta8T1/w+3QepTvM69OrH24sJEFt3oh5qgjodVtj+uedRjF9QXOmkv4Y/CueujBAYmP
	 JsVoVF7p2BGP3trlA7ro4zkUBsRGJc4B5S5Mska1kYO/mkms22sxIZDxzJWoDCIsPFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fZHmLvf9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4F4606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 17:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fZHmLvf9
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso75543f8f.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 09:34:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751239; cv=none;
        d=google.com; s=arc-20260327;
        b=dLUf39HeW6tDdJ35iqE+tT9vEOW8pV90uDYhsTkz1JpEu4ybW6oeRfXSvooF3giw3j
         3Dju93rdc4Q/PkmW1NzhgiNK76wDOUvVTTk0/VTN8zBhqfAoM3wvgZIR4Zf9l+zFbpa5
         YLaUKOF0mdMOty1eYvPtQR2MAIpWz9rBfWqcIuGWa7dza8tKyfV92rb+9SawB2oN+Wmj
         rirsFK4lgCDlGhu3wpJDpiLY6eeiZrjT9wnKNV+sbrQCFRVes5ylx20+4EHxs4SRQZen
         VP67Bbfr9ifx72VGySXpRLz8HMKWH3FE3fqrPfCwD9yLpbkFHM34gL9vQQryE0ZSIesB
         zAUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        fh=Xaj2SFFYoeHlKqo29jz3hd17Kq7mPQ7L0YPLyBQq/N0=;
        b=AW5jMRJy4D+2Dm3kGpcgy8sbEcrhMwl0efcDP8jO1Gw624wUD6JbCJoSMvxdcR79ba
         EIraFUQFBvkMoXc/pvgFbgcbnIAA950ZsM7PG8XA6QlkgMw1Bnjlp8xf5uyJFFLE+5Pm
         QXO4dZhvkkh5TnyxIUVc/bmy3mDcDXfay9n55rdmEYw+vs8h6L35l6/Q73RJPcLiHqmI
         ydKLrucV2Rs+TCTYnQmalJ3l2ULs9yePjnvh+qsdWRi7zEC/81PiRGjIhdYCGFjiqTrf
         GDlD6B3wDwAOxZCGvVsPFC3H3kBQHBhNSc7sL8ZoTxYb5aTFMgezUtJLukscZU0lOqFd
         LZoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751239; x=1797356039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=fZHmLvf9ECiFEUlCqMyoyGF+xBgDyXXd0YShAqqdzabriatHvjnVqFIqi2sMlkJlqj
         pjD1LAEuJaOBYw5mvLeX9d4wGZ/ndI5duzZQFSW3klwCm9tmoceHEGQumaZ6OJ8oURGQ
         6lQpAy1Gsibc4md2LKd3ScZqwim/LCDyF0f6ZBbqN1/EdXX9PSTyvUDue43/j2hozJZm
         CgnWpdNg/GqohHmoyKurRlu7VlBAZONvGYhp4pM+s+NI9da08W6536hT9VyWS1t2Sk7d
         UgbKaE07bqORrsmKcXpBvSl3rYDHcmwpXGCcB27DtvUs87mu3vSaShmtIBNijGYzvvtI
         dVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751239; x=1797356039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=hx6kael/8C4kYMhF/gvhqI3C80r1FkAly3IQkdM0pC8hZTXCHVO0Ly9BbV1+6ybBqB
         ckLgTBBC2I7IZP1agoS3arYj/xjI/mi+7YbEK9fBEtzXtD/oB+u8r1DvNyK0ocEJo0PF
         Lb+wGOv7ZPfQWj3V2Ntdv9Z1XFlBJWpS/urLeML1EH/JpdTwGcBTbTQpQf+bv4KAK1zH
         P8DE3vJBfv6QfQT9rt5mGvyFmjsQAcUJlTHzViR//X0LloyK5bL5d+6hckkIFDGFyFfz
         HautClSX3pdWpCPHlCgAePFPpW57nIZmIHG6Snu06XqWG3XfyzVtDzS6lzUl27qb79xC
         Cp4A==
X-Forwarded-Encrypted: i=1; AL+hErFW12VmiAu7tOzGwUAMdRSCtUNYJ2/EU1TSPAK34j0w5t5AU02oHfqJpTAaVRwk+i3UJH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNHrQ84w7VOBiVm4bRgVq2KH3aBpkuk3DGzcjhDcnMu/UziS/u
	i2Y9WfKjLKUFdTz6fVscdKUphQrWkgReMFJXuQijyvZENj8CyN3el98tlZfP5EyDFdprMI/gArx
	bmDcsx0svqF5Bb5wnsaicusPD1lGQ4XWb+OrhHXuZ
X-Gm-Gg: AZFdTZdOVYxKJYSj6xeUdwg1RlTIFA1kTu9rbjNsg0JhmVrdIoRX6YwYn5hMJPS5qvH
	nfATrPLcIZdHphX3/4i33dI/c+0s3umkEm+pWYq+GIPY5Sqz07i0gD5jHh3s3TfQwVI/GE+MLdL
	YyGhBAWtVTyl5jbhi54kdBZYOGdguk8jcfdBs8TeUiG/jppM5B2mWyap5ORWtfL7BWsvs6o++sQ
	fb304a/1716mlWcdxLeEJG3rsTrof9oBPdQcX5sndpPPHPXUYqaBZfIBirF4/Dwg1N0ZCVpWiZf
	4LK6dsM45ObPmUOXhMZ5xXbOsNlLPGIwaYuYkhgSWfYCQi0CwMt1JMfxcgeUvUOd6t3XcwjbYFW
	MoAgz+b06a50GY+iH81GTimJkVf0sBVDdX6mTSM9KujRru1bdmCf0VUedY6cHHdgQ7mDzu66fwc
	kI1b5/MJAPmYbjwlI=
X-Received: by 2002:a05:6000:41d9:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4e03fc97f8emr215930f8f.5.1796751238791; Tue, 08 Dec 2026
 09:33:58 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com> <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Tue, 8 Dec 2026 09:33:47 -0800
X-Gm-Features: Aa3M54pKcp8wqGjKMRTuLQVDlnBxRrY5gXZcBNzVEQVICAXVgZOED7W8rpEC2Pc
Message-ID: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:23=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben,
>
> > Thank you for the interest. I will include a free memory watermark
> > policy in the next version of the series.
>
> Thanks for picking this up. I'd like to work with you on the design and
> implementation of the watermark policy as the series evolves. One part
> I can take on is how to keep a proactive OOM within the chosen batch
> cgroup if the selected task exits or moves. If that fits what you have
> in mind, I can sketch an approach on the list and work with you on the
> follow-up patches.
>
> I can also write a selftest for those cases and try the policy with our
> mix of batch and latency-sensitive workloads.

That sounds great! Here's what I will probably do in the next version
of the series I send out:
1. Add an incredibly naive policy which checkd NR_FREE_PAGES every
second and declares an OOM in the root cgroup if it's less than some
configurable value
2. Add some allowlists to target which cgroups are eligible to have
OOMs declared, instead of the root
3. Incorporate a simple OOM handler that checks the PID so the policy
can select which PID to terminate

That would give us a minimal base from which to collaborate, and then
we can add:
4. Prioritization by memory usage, oom_score_adj, age, NUMA, etc.
5. The constraint you mentioned about keeping the OOM within a selected cgr=
oup
6. The test you offered
7. Batch terminations to get back above the target free memory threshold
8. More useful esimate of free memory on the system than NR_FREE_PAGES
9. Variable frequency of the checks to reduce overhead when memory is
plentiful and provide more responsiveness when it's tight
10. etc.

I suspect that many organizations managing hosts and running batch
jobs have built some version of this at some point, so I hope it will
be widely applicable.
Looking forward to our collaboration.

>
> Thanks,
> Lian Wang
