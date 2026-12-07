Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639488;
	b=mQUwA5KoelM3pyvf8FbEVXzVTef/p1B9YbZTc6G8h/An2UXqv4lr1xk5hNspIuKLwrea
	 sLzEyx31SnjMAXIesPTG07k0MGfVhdsWCqmp7vx/trYM3wH1O1o7m/TobeAu0IyQ5rxp9
	 Oy5X2ldDoshkHkgNFU3wI0vEA8nfphCtyp/1Vl+BCOj7qKd9UiT3SJkdqzA6PnhfokfRQ
	 0Cz9bUG3m98DaIdnpcTLZfggGF4kyPa2NY8h6dZcVK4ROkyN9mmMZ2UvZQrAItjCgHIvD
	 UFp+t7OrJ+gU6/GwcI/4POvs2Qr4KuP7VsMuXcPhyQOj1LPyeKnLuwYedy0ILMQrs2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
	b=U2FAU2KWpGPnwPvSFiHVvgb/ZNj81aIGwTc9UO+CMwy1d0wmnllytIRJjVf2AxH3GBbI
	 RxNLTdjZPhtcpVwkTJ0YB3eg9sc4vC0nKGiIUWMxNT92F0DQNmXwTtYI+fcHdd7Z1DNNk
	 osyolbOnFQEfvtHSBtwgydJnoJ+xhLViWqk3R3e3XHsahYUs5YvJKCRa9MPY3PiPgD7Z0
	 SX0VG9yn/LEEdpq+YriTGcqjmJREB5fXF98/1QG7MdZ8hsv/+0V8E95UwI6U9v9UJv3O+
	 kynUHHamkCZHskVy5Kqsr5jqnc/SmNoO+9CbTLI7A3iRK43r7BS5hGFrF3ShH7PikUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35225606A326
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35225606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1643464a91.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 02:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639487; cv=none;
        d=google.com; s=arc-20260327;
        b=WhQ+LaOGQkNDPLs5X3pyio0R91JQZCINqgq55R/3D5jKaCObStWn8pqOnUMbejGWVm
         asQZZ9PIB8DD9LM4hl5TgYhq/BvDR3GL6wuD7avet9/ftq0CKRCSETyTm7Imsc0/FX+Y
         0cU5L4zxIvHdRH8Ijkdg3h4aICwnTtARmS95LvSiPpq73l5G8jGlJyb5teVcE15Ole5T
         VEWQAqdUj/Y+8F/HVwfsxwIs6x62dMF9xaOG28FyvvCuVi6YOSjsahSy+OT/yT6gvQOe
         FtmNeVeEGqxgp982JBuqZ7bYWZk+7blB9wwVPDTPYCsS45R2C10yrzicMae8IoajZwRe
         nS+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        fh=YhVndtAsKBV/wEAeNQpMcOA2CLTx577XaAbRBAFoPN4=;
        b=DCyZeN+2c7EwGWjyX0+bn0O8KKFBvXfURpZnRUY/v0rX25YPnZfcHegcJPFhOK29Go
         HP4XCS9AFnMrAfxqWSDlsUY+kr7hAmrSAiNo0SEmTh/SevAyDRUtXVWF+wVsz+2ZAAhj
         Zlz+Xrd3dzxF0T1o3I7Jbh69xGBl9uIPkY3uN/N3e9rWmknAbdoKJwcdMF4oQgndphlt
         Z+RkAkLMyvyxvUQVaIfxoZOt+yShdf6PbNb5d8PFrVneWDfMLJpYipo/S95sx0cmP+Xz
         ayDFEDmoAz2Qx9BFQAQqk87d2d1Zqlnlq7zpcKWZ04BhCjOLEskb71FvEbcu3cqfcCx1
         2MVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639487; x=1797244287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=py7DijViUz9bvVogi/ib/uDQX4iPTJr6Pr00vOCh+1tOyakiS8NvTzr4WfzuCNOnJ5
         JZqvvj0LzImjn7eMgGtyAJIM4eJmvqULEb+bSpNj+z6M1X/QkCxIizcgo/WwV4665Jyr
         eA7MT+zWy0nHfYgMXYRuP5LPH2LVDs/brI1RCO/JBmiUzLkGBwaM0R9fCcsL0GqcclQm
         Q4NDWuF8qyKYKSaj5Wb1mVK6L6vwHOW1BAtxgig3qceLgEcNL8KydCzYLP7VSjvShOm/
         8jLIB7Ttymx0IuVT0GoeQgSSiwf2ZJ1l/sf3i2kkUnhUdz8yQ2pFlCNtMcpP8PnepSzG
         Da8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639487; x=1797244287;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=13srp+nDfInrndVKlxysnctneIIm43HH8h2lsZ+3+pWMoFKqK9Dm1szd15BFGbASt/
         BL1osxp3lvFCuff5L5GW7d1p7LLop5kFGkLTnwQVWkCJmGKh8D1t2OZ8DF7nDFRJV9Jp
         XYn547bQjtKR0zU95bc8yj5HXpaueDPXCzMMFVoQmXRuA/AWaL5YwE+q21+w4WZ2mUPX
         ZvtTNVDrfmpd7Ad80TQKwKiShc1LCt7GjGrBGngHDalhVUVFNg/v5Qeu2Ys9M4vuo3a2
         ZvGoTSrTbUgh6qsbH80exwleVFtNpskluMN1H8Zzjx3NibVYYqtvOCtu8/OnkBolWvw4
         oBDA==
X-Forwarded-Encrypted: i=1; AL+hErGZ7vi9VVE6ESoOIzbLcJ0EvzwZNeEVcxQDR8PjB2eEf+jWMkGT/4daGJed7BX1V5sCFiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Cj3OeLx50FcEuns7Dy0WeJCqNZpuKD9pLfs3m/v2rBh5ux4L
	y0pVlF+bJ6h+pTWZLJ78Ren2eN2DzO2LKwy0sJObDMYnlpmhX6xLTj4UEjpOb8dyMEG6gQPF2CO
	8yhxGN16HEJ9MhNb6+i1eJ+EjEuN1CRE=
X-Gm-Gg: AZFdTZfgJlqerdOnZc6jJCBENVDwjt330aG8NczINCrCOBG93yOC/yMDoPCZDo0UzDN
	oY03ebd82xJahKTAoXLKvKymhKB+mLSS4T4o/LBNXATNXuHILP4RuusaUkdLISjgPi5sRJeQn/a
	nFz7hE+8/rLBep9dW/6B0aGWmLsANR8B8pLatgkT3XOpzFUMUH8hFCPcxetT4Mk1+o2PJlgQUEv
	EhQIgLVmnT2pK/v9U8CYi3MM2/DIrVw1nujMHF5docVOVMO22bxE7GenbXlvGL5/SkXlBrM6Is2
	TO7gi7y+Fz3jvMdJTXgeym7SANXdyQBIvni//1cH7IpCvqZhRrDvtA8cf0ncpFMJL4FpiAaoEbI
	+FEU+x7s+2F+fH2Kw7b+kn6isc+M+fx18Pn50Obr8VCz6mpzIOHQQe0jUGU0UAYZf2N8=
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b5e06c5e5bmr9117421a91.66.1796639487240; Mon, 07 Dec 2026
 02:31:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de>
In-Reply-To: <20261207093623.1JEfL_Wn@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 11:31:15 +0100
X-Gm-Features: Aa3M54qtXYLm6rr6Xcn4FFQp20qA649E5sXEG3tBBE3GzDc3nMW-GFzh__74AHY
Message-ID: <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> While this reduces the window, you can still have "low prio
> sender" sends a lot of data and "high prio sender" gets at the back of
> the queue.

Yes, but that wait is bounded: the ring has 256 entries and the NAPI
thread drains it at its own RT priority, in about 100 us for a full
ring in the reproducer. When the sender that owns the wake-up is
preempted, the wait lasts as long as the preemption.

> veth is not real hardware. Why not have two interfaces, one for low and
> one for high priority.
[...]
> This part I don't follow.

I agree that the two should be separated, and two interfaces help. They
leave a case open, which I explained badly. I also got one thing wrong
in my previous mail: on PREEMPT_RT, the backlog runs in the
backlog_napi threads only for packets queued from another CPU. For a
packet queued locally, ____napi_schedule() goes to use_local_napi, and
the task that runs NET_RX on that CPU handles it.

With two interfaces, one of them for RT traffic only:

1. An ordinary task B, which only sends on the other interface, is in
   process_backlog(). The RT sender A preempts it, on the same CPU.
2. A sends. Its packet first crosses a veth without NAPI, so it goes
   to the backlog of this CPU. B already owns that backlog
   (NAPI_STATE_SCHED), so A only queues the packet.
3. A sleeps. B continues, finds A's packet in the backlog, forwards it
   and calls veth_xmit() on the RT interface.
4. B is preempted again, between napi_schedule_prep() and
   __napi_schedule(). The RT packets that other CPUs send to the RT
   interface now wait for B.

I checked steps 1 to 3 in a PREEMPT_RT guest of the net tree, with A
(SCHED_FIFO) sending 1000 packets/s and B (nice 19) sending constantly
on the other interface. Of the 20000 transmits on the RT interface,
6226 were done by B.

The patch does not help A's own packet, which waits for B in step 3.
It helps all the other RT senders, whose packets no longer wait for B
in step 4.

> Conceptually it looks wrong if the two classes (RT and non-RT) of
> traffic can affect each other. On the other hand it just affects veth
> and is not a class-problem for all drivers. So if this closes the small
> hole, why not.

Thanks. I will send v2 with preempt_disable_nested() and the commit
message limited to threaded NAPI.

> If it is contained with the nested version then it wouldn't even affect
> !RT traffic. It might yell if there is a preemptible path, I think
> ndo_start_xmit could be preeptible. I'm not entirely sure.

I went through the callers and found no preemptible path. netdevices.rst
documents ndo_start_xmit as called with BH disabled (interrupts
disabled for netconsole), and veth already relies on it: without NAPI,
veth_xmit() calls __netif_rx(), which has a lockdep assert for it.

I also ran v2 on !RT with PROVE_LOCKING through dev_queue_xmit() with
and without a qdisc, dev_direct_xmit(), pktgen, a tc redirect, generic
and native XDP redirect, and XDP_TX: no splat.

Florent
