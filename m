Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796668807;
	b=vINW0hPoIKO0GoMIR6CYis6F8bU0P4T4nP0TnTL9vbByRXZk94oqWTqGIUnY9zghQIdo
	 fXpDnx00IqYhAWWEWYZWKkBLX6RBxTia3r8RkJXMSSzpZU8WjB53NNwSyn/pin/Bkea13
	 w2zwV8c/zIMQiEpnOGXO1stKA/MrgVaCCgArIfGTd7jRGXTiQ1vlCy1zsdutjoK99gwR6
	 zyB6R7+se5wP4B2YxZyTVD9C85yBPIpHyIpHuf4vPwrmQ6PUZ2o4UzybTSyHi3z4bbecP
	 mkKj9TpnywUQl3zS8pEK6x9nrUB4SsmE4NGsnrUqJvfXpDXS5lQyHVmk0OR1lEjQvjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
	b=sSAKqGyqFvr2kuJ4q7HLxO1KOrQ+LBWkDSWV+VxmvRr1k3YwMW7PzuDPjoEBCV4mJYRU
	 hVN2itL1PSGXGApc0Hbr3n0afde9r6UDZKzBRYO+MYhgXzHoaTDlJihEvvLPqpFmwBku0
	 7uCac5GBDAcANMTjhseRmqGM12FPMaZuu40TMB5W13mNoW+J6lq5oABO65RJsanB0weJ7
	 8/64gKR0zyRLmt8CkztGm9kQ36vbhln5S4SB7q8iS29/d2nMue+igxzexxc1Xw51uHQr3
	 uIO8cfZ/zaF1Ik5SShK0b7kMenNArmQG3TUWp7CUOjfXkAoYdH1lAA++hZdezjHTj5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMexx1yg;
	arc=fail smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0B2606A32F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMexx1yg
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so2240287f8f.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 10:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668806; cv=none;
        d=google.com; s=arc-20260327;
        b=YQyZBgH7hi34YTh3XwV2dRavwYeOFBrvdHr4g8dB+1xiPRSzKPVV1YO9h28PnsyWBF
         X/YJCYHcjCXZ9j9ytCqlIoNNFfThMTyRbTiJmBYdI7N+EFMnHdI/rzOrM84CN6NC4Ynz
         uiVFJrt/8gfUblpkxPpw7yMEFGO9LdUiG4V1QeXwvJVozi8o+Zo89azwW5/BReQpQs+N
         T9gDcNTPE6WPOgOb51wSHQPO8aNhxY7xWHv0sC7CNfuf2hixMVD5HTOLw42C+h/GkGeE
         74g/B2Fj+VeJq3TK2SJalYPnXO+/b7Cc4Eu6tb2PjoTDNQJOg9aBjSa5T0Ft4l0qAaoP
         WxHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        fh=Vsm52PywBqzdtQZRwUlj3QY5PUcytNQvkA229SMK6i8=;
        b=RDc1hwMSqu3LNhEoxUy86fy69ppivBqppS217SJg42Y5S0MNbmC39rr9XDzzmjXOfv
         t4l0UJ34I/LUTDFPKzzCcu5ftSB16us0S/tjfIQLITW+3gTrLxBsmeCbJVoUTNMxzD/u
         kaNmBgbhvph2l14qmZwtDBRGP49V7OYggkSClpyxZf6Zeo8Esix8DeMoMxp0WrHHnq6+
         Q3/Pem84QR8X6JacnmCboQZU43IYhnbBcKMcM5zPhhqj0yIxivxS2hFMGPbGoyjl9ycR
         7MNjbtcH42WuLq6a3RMOFvJEvXX8RSV9qvK94i/jrWnUfrObFhzTHtypvWjuDbgqNlcS
         OewA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668806; x=1797273606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=lMexx1ygvWQfHGTKvIPNc1IjpslfnZ0VZFXIOjLzGqSp5tXmpcltmI4i0QzBCcyrro
         IRgZxzQUv+iN5bghTgOF/3eWqXFqmUjfdqCJwo17hR7epZ6TUWoumtDhm9GKVme3kdAK
         Ghx5nLiVoMyz7mU27UNf7zNGbNa4SevZIh/2xM+/I+lIJzIQQkIXwTnbVdEgt7Q+38Uu
         BM2MQKE2t+Zp1ssY47TimGgp6H4+1iIBQQFkWLhgArKgutG3zAaNBg9cYGNN02en4PyX
         O3YzON9xL4ZH6QKYkLob/75agf7fCjwaHvET1EOo101zeV1FsmeSdhOPYovACvSIUoyN
         UWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668806; x=1797273606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=feYopWEdkB4z91nOIeDbjVZ1snvBBduu6KsD08xn//YO/xbgjiY2p687ztbCiGWD3X
         ibVSZ59UGvt84uR/l3HUwWmpXQWJoM4kLP1CAt0Kpjse70LaKKTvKRUlWGhB8WNrxsL6
         pfOK8t+rlpY7CghPQ9PywecVYLk1b72Q0cfgIhlnXlJs9ODkS+sYAJR4ffYvcW78utN4
         nJOkfSseqlunOudtHeQOXL3bJOX+3MXV5JrgTNkNyHp8ir63nYBpRLG8vTxj11fGYNre
         GvmQKN7FJZlxUTvCwEO7cgXtU+NwOoav4S/r6Dc/HxR1j4z+0mIoAey5fJt5vNu5bALL
         xlcQ==
X-Forwarded-Encrypted: i=1; AL+hErHv7Yn2KJLCCmVIgf7s6R8pHWyz4Mitt2SPPek99JAM3rTZqZH2cN265RRbUdEFD8ck0ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RFHreHbON9tqf8EVApG9NwLrOnhw3z6+aDuWriTvBCUITARl
	BPGSUbhWEHte4vHH9Bmmnz9C39P7Fp+Ayk3wR6/gA/t5r/Tx96XmtBb/OZa+lv9m0hJWpCBWwX+
	1wQDTJYfCe5Nbp5twLhlIoqVkRtPXVCTzjVQCSBdN
X-Gm-Gg: AZFdTZeGwwnc7RK2nit4B/pR5YEN3F/FJ4KyvxfmpbFqV3UXY6yRubq3SNFWBINFHtw
	wAn27RCLbMs+T5JXM6MNVg2hSUEXS7lFAhfvaOEtkBPmM31w2l8l+1UsFGKEH8sM82qS/X4mqm1
	5ieo07U4gEnZAcWFWobWk6PPSEVYqxXVz77IFxFiV9Qbtk+M8RdzeIlvfc+G1ZzrjEo/rbFFjWs
	V9ZkwN6WVcIPhWc/BamjdV2/VdEjQ2Pgnr9vIx9lxHCs1R+rpC1uSndZk+g0D94E4BTQnApXoXU
	FU88U6qGLHxHMRmS3eWb2q6n5I/bYMxq5w2FX6KhMAaYJ0J26REBW9rFrQz8LOMVUzNBUQiEU2Y
	adGohLOg4RmfVTqQRYLD6NlBeAN6eRujV+w2IlQ==
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4d1e851dad2mr23121417f8f.27.1796668805292; Mon, 07 Dec 2026
 10:40:05 -0800 (PST)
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
In-Reply-To: <179655145461.76477.1081548912221408111@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:39:53 -0800
X-Gm-Features: Aa3M54pLSSJVXF8kkc-vUqp1okGrYmTr-TUDyzEKSdUREzaFfi3IauFggO0iX2A
Message-ID: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 2:04=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben and Alexei,
>
> The watermark policy would be useful to us too. We're working on
> protecting latency-sensitive workloads that share a machine with batch
> jobs. We want to shed batch work before those workloads stall.
> Being able to configure the watermark and identify eligible cgroups
> would let us try the same policy with our workload layout.

Thank you for the interest. I will include a free memory watermark
policy in the next version of the series.

>
> I'd like to test a batch leaf and a latency-sensitive sibling under a
> parent with memory.oom.group enabled. With the two-stage approach you
> discussed, would you declare the OOM on the batch leaf so that fallback
> selection and group killing stay within that subtree?
>
> I'd be happy to review the watermark policy and help write a selftest.
> I'd start with one eligible task in the batch leaf. If it stays there,
> the proactive request should kill it and leave the sibling alone. If it
> exits between selection and handling, the sibling should still survive.
> If it moves into the sibling instead, both the moved task and the
> sibling's original task should survive. I'd test ordinary allocation OOM
> separately so its normal fallback is exercised independently.
>
> Thanks,
> Lian Wang
