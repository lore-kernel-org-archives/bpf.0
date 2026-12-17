Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797537628;
	b=oaHX32sdemH6Atews0S2O2iNuScAcKTjIyYgbdztKsvKCbkgOFaR7HeV2g3NHTZhWrUj
	 8kv00G1cyyQDI9Vz4YeLCrH0/9pVdDOBlavg2o+hcWzbQqhyg/NW2zYLc9KANFbA6wXU1
	 1LnN2GoI1TqlUiBWWcyzF2kEnPJXw8tHUCKMmLMktx02ynjvR9mDSFhDPidn+IOOTH4AO
	 QmX4WSHGHMzG71MNClZuqWG1LItBsGDtuChNg3y4Ps663dT0bXtZeyX4an8CXBFOthqkL
	 y9gK15/bDH5LOFSeiOvTmN+ADW604lTZpzyD/Fcztf5NLU7P5ccqMgzVKU7lrcjPLxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
	b=kJFhds12IjVmq+ixYsdqYzJ7oMR8N4QeqiSjeGvk4wQ2wU1TjIbDZIvp9AiPriF2cbcR
	 N1s2XFzkFHL7TuY82nFrgUXyoVw5lWu1qAZG7Zi/oZpoCesHw8uLRbW/qRVFV/lUeRk3d
	 8UzR0oDAhZDnRm7852QClliVLVsS2PIOvS5HadkNUcguxu0xbpeMINqkoMz8peYFY8OHk
	 zbK+gS3+Vco1wsUOioqBgAy3PiUtGQlyHcIXnbXtilH+QtCiyFAQ9jp5k769ZelkI4PfQ
	 juzsTBqKKkqwb5fpEYqZE/9lzhIA0Q1FpYIjQVH/x9aGYJOv1KcDFdtbRauuqAl1vVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYafC5RO;
	arc=fail smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7055B606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 20:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7055B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYafC5RO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so10121795e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 12:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537627; cv=none;
        d=google.com; s=arc-20260327;
        b=XpJii5xNKheAdmuw0Ip/LbsGvulsi+1GISi0zLEjeDHKl96TN1ZA0jBwOj/2VIzogu
         1ccPYF7ffgSEGsuSfhY7N6Ss1AbQTBQ2q0cgz3sBO5LDJ3CezJdvPFDcQK2NpP4LhiCb
         Rn+q6XB35+AMHd7YeBDQI+qnakDQcDFwSKwF0mLbFVJuPUnoHeikg1I2mBd/A0nrCI7u
         jGWWFGs7eH88n4Gy3GRA2+E84hNzqWSWwOPySWDPswQwhn3aPQ4q7L9lxRI+rMTOvcLD
         i4OieHUIuyJSgSTPkKzQca1xYPHEmqU0c4PMt/GCvS3tMBP430o+WRApg37PRpAlyn+x
         1fCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        fh=IaR4bIYJtTlV1BXAjpt2FQmSYRqfCFofwuhjYjnEbVA=;
        b=ehcpoSe6cbRHUqqMmKIBGr9FVPH09/aCh5yPShX/ibG3ULHk3h/Pm8ZJ+W0cPVE9TE
         ivQ2CtKypnZV9VJ4FsdEvAMcsH7nCXHhEJ1KYBwGYSc5lMKJ9dvNb50+1K3WTpq+LIrp
         DlIYdW2ZfLLGasc+0yLUesNwxBOiUb2VkX9z5ycH036AeAIik7OQlzA/zanQuPWJWE4/
         v+uR875lp2898DcJjESFIHAVkRiP+Mew8jWJDJLlqcwyU5RO8Kj3LeFZbwGON7vQl5B0
         1rX8muZ+ISTlfnkJf8Xpbb2LZ9yNpSjVYclOWdAG4gIgAqt7K3+6lJMnvaHDlQCCG2Um
         +apw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797537627; x=1798142427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=jYafC5ROtK2FrDtfM9qwFEi/AVzTMg+TCQUzMdA1472MyW2Zei0MtkVe3hGjlNSGSi
         D8OCiFjqL6eUiKFlJY+0cnfGzgWj6B1MhEQaD7s9YoE9UK1bUdq5Hm9HIBDH1zg7ErqE
         v8hyP8T/GGTYP4KZK0XLDuPWkKtlM3ArloZFitVx8oNHJXtLUiohYAbXas3WrYU0ex6L
         CFsw88pn1PT66XAX/jbcCi6ujikPir9DfzzjyNTzBuX9wn2CpuWqL8//7+XA+tt7vQZZ
         YOYJB6SWzPK81A9LXXwroGVK2zDgnlCYYYpX8MnT3+8TCbMcPh/edimfZGCIybOLvn1J
         DOPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537627; x=1798142427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=Y2JufMhrra+kgWv7UKFFgcRog+z4PhikoPyXM7cQ7/5YZGzPkO01sQba3YzCGGK1G+
         eSVmoFP/7JhgABVrsHYsYS6RT8ii12QNbdCiHLIMegs/y2lxa+vvOqdHgrZp1JjPPvZO
         sMo9Aco+6ghekfqYHfDOHmTqzYqFIp0psFYZeASmZx1GkdMhnRjEOI+UXohrZ8nliW5R
         Lqr0xo4tvEwEUPCalKKUIozlun8Q3e7mvB0FPE+alSETMWBXYLSgI8/EE4R9Dq/QZybA
         2BFLeicUSK/IPQG+VySIszK1l757IOnDH/pRvC33lSVdFrMbWcHyU1qPRfSy8N3yHOx0
         mpBA==
X-Forwarded-Encrypted: i=1; AL+hErF34eoi6+QpLKSJSLZ2aKw/btuYI28dhUzcVIoUN8s+YmykxS7EwAGV8OGP/HZ5JoPt1oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaGak93ZJdOrXWVSWHtFOm/r12fH+PR4cGrBdC942ES42/5xr3
	IrT6VibjGI8EZSRokcPlhs4x0LWRSPrFjitoAvJ7d5j94omdLNlR+wqq3C0LJLSx1Y8vqTTDeNp
	8qdsJSrEhWTj3nyHx+DlbOub6eYv4LzL7iWcRwBbl
X-Gm-Gg: AZFdTZfkDZdijvQH42LmmH76kg5RRxTJfsfpzOjVFPkL3tkvfWvzjqmKnXDi8VDHKhG
	hMctbjux1bkYv/MUbY+igaju3NrasLV7dJHn61F1FNFpZF4SsmBn7KPg2ic/Zu944KeTZbROAh6
	cOQF+m/LyPsQOgcwOOsGXgPQeOWGF+AGwA+M9OPk9g38hYLWWvIFiBlesGQQ3i+6DLp9DcyE0DV
	I7UqCFEEDK4ReKvAyEymqxBmGK3Fn6LKAe8uUVPsb278uiSJj4hJHSvUmRCUVuO1vkxtidR0SKE
	jh/2limHgXQoTYN3J14gAZfq2vVUKma5Rip1hJ747MD7W7wfkjqzyZnmfNvB2TgofE3nn/8vYgr
	MjDztsc4gNwX+IKo2eZvptv2YaUFdIjLLZi6EF2DkKd2CGoInJZ56MzhG1gg=
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id
 5b1f17b1804b1-4bd9e0baff6mr52829835e9.16.1797537625945; Thu, 17 Dec 2026
 12:00:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 17 Dec 2026 12:00:14 -0800
X-Gm-Features: Aa3M54rmRdOFR4LJY8g6ba77bSOHV005tFvbe_Sqw6l6hB2y5eqIw9bW6uSI2eQ
Message-ID: <CANgfPd-H75hZjdhfmkE_esbfrRxRYdCQQ13KM3Lkt4tkt+1gaQ@mail.gmail.com>
Subject: Re: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Lian Wang <lianux.mm@gmail.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, Chris Down <chris@chrisdown.name>, 
	Alexei Starovoitov <ast@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:59=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> Hi Ben, Roman,
>
> Would a policy example that prefers restartable batch jobs be useful
> alongside the reactive OOM policy in v5 [1]?
>
> Consider three leaves under a shared memory.max limit. A runs a
> latency-sensitive service, B an ordinary job and C a batch job we
> can restart cheaply. With A marked AVOID, B and C still compete on
> reclaim activity and usage. Marking B AVOID too puts it on a par
> with A. I'd like to express that C should go first while keeping B
> ahead of A if more memory is needed.

In the next version of the series, we'll support a scalar priority on
the OOM_SCORE_ADJUST scale, into which OMIT and AVOID are translated.
That will provide the functionality you're describing.
I'm just polishing the series and running it through Sashiko again.
Hope to send it out before the end of the week.

[...]

> WITH_DEAD is a separate local change following ff056011e9f7
> ("mm: memcontrol: don't lose track of exiting OOM victims"). I
> allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
> iterator and used it only in mem_cgroup_has_oom_target(). The
> candidate walks still use CSS_TASK_ITER_PROCS.

I made a similar change in the next version of the series.
