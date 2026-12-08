Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727910;
	b=onJx+PFYPkADfGm574dPzosZEkzd18mae2sJRxmx5Phv/a99V7NBrconhQQjnBh7w1qz
	 kcT+Md+1M4TXci7LAU++fLWYeo+g+sq57I+yq3GwJUOhnc5ORgR4g5ZCFFJhAxCXCu8+l
	 pvJ/qbpVPhm4YCuwmu3f9SZDPlBxVhHJ7cSsyBW8aP4IYaPaLkzPWNS4X50m6a9MyJ6f3
	 Y9/OlE1+sI24rZPyKNkckCS9y+gA9MrYxCtpEoHlSGk+/k8A01VC0AZ1hNjwZWejLnaET
	 FQwePvpysQ6N3hw3O1EZFDLRKi+Mk53h6QyNny5AVNiVNEPW3HgaG+A4PmIiZtfPiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
	b=2NgOY5wYwf043zJqR3OJNJ2sJpSU/QYCV2Gwv8ZQbNy8EUGcK6b0ELLl3lA5vIyYGTR8
	 L0/SswdpfYIKcWWrCBQALf8DJjbLbR+dKnXsXwACyMSnLgufucOHHyB7mviDazJVHHgc8
	 pGa8mSKzcFcKkSMMGT1Jy0RElWtxxefybO0Eqqd4kMx/FdO41Lm8sJHvp06A/0nwEM8GH
	 k9bkN8KBKKBfA06VF4gal+WWJzewlquuYFz/jmMbR7AjaqqmO5/TdexB9Gl7yVtvWrBGO
	 KQhbY1zmdx28HzZE4rtpdu2pK0+NkqnQLrvQAf2Wgd1RtOLSD4Itdoh5FoecbNV6G+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50982606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50982606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so33651215e9.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727908; x=1797332708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=XRKNBPgfVJLRVUORTSLNAbA8YUSRps+rpfDbwRhNmICFiCTicnZP8yUE5cP0P7n0+q
         OtwHl4O2ko41m24s5QWMoy3UlCcT8E31qRRlOh//oT8ogSfmWL0mjy0YS/QpSSHzwCQq
         MtEvAUcMc64yga6MAphQRHHSlB9zxALUvPGlQEMh+ZRGMqCTHZ5qDerndEVVkTXpn+vp
         +XNXxSr7jHYrpj0gqeI5S8hhy4e1MVGKY+gbUGceuVyu5u8tYhULjZx0PnnQyUd/3Izp
         hiVN8ya6d0c3xMjU+77HCZZw+p7BjAZVL6gaI2qdlsS6qzQHGb0hKUmwKm70Vw63vDmu
         +7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727908; x=1797332708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=0ClmuPrUvj6X7tNvenLzh8YcGev7VSd7kvwAM+pXKuVFAYOXKb/0uqjZ24xTEC7gXu
         7DKx2FcOeFDEgkhPEh/37PFpCHXsbFVjHuNy62ASh0zoncai6cJC8tcFZ5Uq3h2w5Zvd
         j/JRI7lnfa5Y2CWTJrob2WbPGAek95M/fDUAM96YBBkIXl5Cj6Nn1f1ifL8qeF2UHIzI
         TaKuRZ//FyiQ8QN/V69U0MfpPjGZbJuDkaQ9fjRf3J2x8hzbFGSQKmjYZqTn2HFUXB8g
         VxgH/bkt8ry8YwdDJGjAsuJPSbKomuGyTvXWYdPoDb8/L6pX26yy/uQQzsGxbkzC8qDQ
         snMA==
X-Forwarded-Encrypted: i=1; AL+hErE2jFEDQF2wC+rjP4MsqiQL+pw+Mvky6VUPZXGjP0h9Q513W3PIgaca0hbEcQnJgo7GqJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AbVNiJsjboCLbvm7buD2NvHEZaMtkursKmHeWukOoHSZFRvMo
	V1gRWyfNM+S6WxwcjnoO0TtCFO6oWqMgnsyew81THcBGcPBNnPj7LE6L
X-Gm-Gg: AZFdTZfuJ37zpsCj9Sxeyzdi3XGsQni1sp4XVVBLg/50DvQi6L6iBMgdcx8onB6p8xb
	zDM1fBYjOnVzEKLumBL0HZJMynSjLh6jadb+zJiu90einmpMJJPmjJ1BV+RQP5OqhIWxkq2Q3El
	GEX5HfQPmfo/HnLCUioHu4twqhAJZnh71ecen5+OaNBVzA103FtONsJEGXy5yluCaah4+GFLc2B
	TUeyLNd8OJ4XNip0os1EFyfa+ZXCI4morunNQFHhfOFMU8Rk9oyWUzoWcqBCZX7PcpCB3NFfnD7
	T9eTs9BNeS/tNXS0VKwygiGvFPnP4bTaU6i9VuBVzcWPYqputs6Yhv4wMQ5pZWKfJAs2XCFc3Z+
	/tgRGrf5ZRenCC94RO65a9SELdbfzArYaC+noPszUtvisqXQJ5M5oSrvZMNJOEhnDdN0OxrjOJ6
	uXvuVy+FCWpmyi7mvyWOtpoCE5KDHF5LV8zT8m+OBNWXaqjvvXE5tRpnLZtzQxiobi7qWtRROub
	CjFMaPfH0LiCtvK9+0DA/+P9ZOJtv2g3yj9XYdjxSISphuMnJTbX9Ul0GGtIU9SXT8RBikkT3DN
	6d+aTP12fSfNuDnv5yM6bC8kkEJooIXQ9tOKMXlY+29zAscdFFT2MeqJQHFAnhh2FoTR+9qey8m
	bzup6ybwPxNSwItElmHFNKIANip4=
X-Received: by 2002:a05:600c:b93:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bbeb8d75b3mr291372085e9.12.1796727908139;
        Tue, 08 Dec 2026 03:05:08 -0800 (PST)
Received: from andreayoga.localdomain (ftto-lindb29.fastnet.it. [195.96.196.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm70186485e9.6.2026.12.08.03.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:07 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Tue,  8 Dec 2026 12:05:00 +0100
Message-ID: <20261208110502.166600-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207143031.313818a7@gandalf.local.home>
References: <20261204153452.17096-1-parri.andrea@gmail.com> <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com> <20261204155131.24670-1-parri.andrea@gmail.com> <20261207143031.313818a7@gandalf.local.home>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 02:30:31PM -0500, Steven Rostedt wrote:
> On Fri,  4 Dec 2026 16:51:29 +0100
> Andrea Parri <parri.andrea@gmail.com> wrote:
>
> > Keeping the iterator for faultable tracepoints removes the need for
> > that wait, at the cost of an indirect call while the tracepoint has a
> > single probe.
>
> And that's a common case. Tracing system calls is something that can be
> done in production. I would like to see benchmarks on baremetal with the
> latest intel and arm processors with a distro config to see if it's in the
> noise.

I don't have access to bare-metal machines with recent Intel or arm64
processors, so I can't run those benchmarks.

On arm64, static calls are only used with CONFIG_CFI, which GCC does not
support yet, so the series doesn't change the reader path of GCC-built
distro kernels.

Alternatively, the static call can be kept for a single probe: it stays
on the iterator until a call_rcu_tasks_trace() callback queues a work
item that switches it to the probe, unless tp->funcs has changed
meanwhile.  This is close to Mathieu's suggestion, but nothing waits
for Tasks Trace under tracepoints_mutex.  I have a version that passes
the v1 tests; it adds about 70 lines to kernel/tracepoint.c.  Would
you prefer it over v1?

Thanks,
Andrea
