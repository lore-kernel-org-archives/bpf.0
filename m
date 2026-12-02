Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170196;
	b=Hmw5RTlzwkyINxOQRHD5zgMlzN0kqj4YEScynr2tT3acpF9P2VGPLcy3pUh7msk41f0H
	 Tc311YEqV7Hn8Cd+tQ3wUdwRxEyCHbt42rE9tRZuv91QqzboPDI1IPyyWJ7uvSQlFVMzq
	 vjHbhhddKq2kx1EgK+KRSe5RmjFkj9KhAH6pMH3sXyuLGmk5BAy2pBVzH++Z/J5fMM1xo
	 oItIT+uX5sqUYrF7ELSSYc+4N+s2RzGyeGK9dRnmtU/seiQfPEC92fBn5vPsQ8oZljXCy
	 veRc7lSr6J8v0ac83CQ4uTg5uuPYdP7kCv4K9wSxvm4riSENWNYDjYAfDkK5EbCXylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
	b=qvUYj9jG7IZxXHDLdhcvljyPVY6scYQ3XH9pcTeIBtGqwtUR08naVqJquBhI7fob4KhD
	 dkpGAeIejCkaIijN90nsbZi9cNUUFKsrnc73fi7tOlhvKdyUQeUTbp4QER5U0PEaX4xIh
	 iaW8YSH1FnCHIepYaIxlmdHs3Qkz91Fd2gaj55agRqZSimgsPqumWIUTyLlAW1gndkp4Q
	 WlUAVLpGWCsz+kkQ9QW8jFVUJ4fO4vojV1tDEBMY+3h+d0Y3E+ZAYDf2lpG2i2yWIUs4H
	 d/jNRAnv0OxoePVItU2K+TjyMte9hZQukwniwnkdrCuFKKV7EnU1PCh9PCv9/bhFNIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1z4hXQa;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77271606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77271606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1z4hXQa
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so2553634b3a.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170196; x=1796774996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
        b=L1z4hXQa2ZZF7MkQ9MDOOE8BQAfakcZFLGHjMvD3+k8g9Dj7bBQjrbzuL1MMd/OnXE
         j/XMC69+HvsX6yYzUaexyeh8f5Z8dOZEtXQMoTgDwNmFclpUrVopElZA+jyANmOs/JI6
         coUGOt44MLrsFGq/C/C+twMDZUcsl+EEsey/Ls86bcIqMcawGKB00iznYHKcwmPAeQTy
         OAzwOrwV/s3kHtdBJTc1yl1FEsYsEzyusqAm4fXdotVOiUo3pSJe2FQlZVnApIBG31F8
         rE3a2Cw7E9n26iw1R0SaWPESEOmStsWjh+6eSfHTMcJ3dnRvF3Yb2up4EOkSPwwWIR45
         tjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170196; x=1796774996;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TLMDLYeFSC/8b4DU40xDPuEu1RvPJniC1nl46AAD3Y=;
        b=OCa+H5xa+VAP7fjMUTF/NMyfuk9kGShgicdrVJ9bC6rxFdWYUW0in7uHrbWtumtrNE
         mzOwEXeMa5i7L73rcziOX708NG3RvEFzj91QaCD8Sia6XYi6FmrgN433jgZT3Syj/d+O
         qRj0f2VGTlzgLTIGg+AHAfce1ZncSgqJUpTr18CHFiGoNAMJMlRuOH6WOm40kuzzYV6B
         Y2cDEtplhN8o6IfE7x15/XJDI1jyaFKLBJegIFPphZ+ZJLVsSFfygjWvNxuAXcMAA7VE
         uWxNpcNcZCE5vO6c7Ym780UeAaDTpCuqFGfqMRyLbUWEVNMCLgmTY9vCCmlALfiY13/j
         wFHg==
X-Forwarded-Encrypted: i=1; AL+hErFS5TvueT6xu9SVitoZ0ym4J6yQ26FRiD4hNf1NLvrKsz1ryW+pVQE2pH9We/X3O1LNsKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UIlTQw8k/9/isHvKUsIiULoLSagHrMqiLwoc8m0cwW3RcjYKg
	VMn2fQF+kcuG9vIlp3a0gTgTtvqU3Ymddk7bBTd+/cMdlUqqk8Z7Zsnw
X-Gm-Gg: AZFdTZer6EFplp6lTJZomCwEV+A0Y8DI2poQ1zP64ApulJ9irr8gbmrsnX6QD1A74wy
	KSMGpyQc4zNfHR+y6JQjZDRMIZ0/Xrxwj1UFpxfsAguKyySRs/Qd/keoJYvC9ggrhOpiewXyyxR
	oxXUWf/BHI38FmH7eJHo4YzCQW/WRi2SubpUcrG+DlkZn+Gthl8hEC1v1ax/AADObhuJoSy+EED
	AURGNzv0hFcORNdfWqs+/SqixEyoo6Nh0jMKEnX99X92c5RO9K8JGp4PvKzSLHxNKhliQSScaWu
	49BoJQUGF1AswTvhxW04rKt7jj025JhcRK89Ry80Ry8U+3Yp4mq1eTa9VbF+1GgvZhNaCUVQuyn
	ZBqhe2GNm5kE+9zc1GHpxos9iXIdJCoeOlaqERiQiy9NGZWYzwaJcHh1gHUuSsGO6aKdNrI1aVD
	CeXYHHCV1AP0d5R2ZA62BMZ7/9ZaSrjhCLs6eQs0BjZC7Ky1c5NP4tYR/xCzEbzkd1F5ODyxWP+
	vRORxA98wXxNKqQtuYQjxhIPFxESJGH9ogdof4ZGa+My7lpY0QEoU6Lk6u785pmXIe1OrLFRXGC
	O6n+uwB/aFyaP0tcvyywjvM2Kk8PV26izI30ButFmpsv1z7SFuVzx8Qb7AhcnjcJL1a5XekOFfg
	h/1NHh/FbwMYSO+cNPKC438xH2OE3BEaW/UY=
X-Received: by 2002:a05:6a00:6c9a:b0:881:1c64:6723 with SMTP id d2e1a72fcca58-8c87ce31d44mr34537352b3a.37.1796170195460;
        Tue, 01 Dec 2026 16:09:55 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17157066b3a.16.2026.12.01.16.09.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:09:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 00:09:54 +0000
Message-Id: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, <linux-kernel@vger.kernel.org>
In-Reply-To: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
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

On Tue, Dec 01, 2026 at 06:39 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> Add per-ringbuf pending count and wakeup threshold to coalesce wakeups:
> first record after idle wakes immediately, next ones are batched. This
> reduces context-switch churn substantially under bursty traffic while
> keeping latency low.

Sounds like your tracing tool is simply inefficient.
No need for kernel changes. The prog can do it today.
BPF_RB_NO_WAKEUP, BPF_RB_FORCE_WAKEUP and bpf_ringbuf_query() exist for
that.

  avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
  bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
                          BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);

pw-bot: cr
