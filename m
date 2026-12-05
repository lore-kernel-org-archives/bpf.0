Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434800;
	b=w5ih8goHF/Mwo+SqbC8QX5tqBpVUdcg+WwgIi1sBhodvx4a27c7oF5LiZ6y1IMHSUCq/
	 Ur/Gj/dEkW0XBhVvJPrgdr62L3qdK5ggDnGSm55m/R6H+FSl2Z3PuDOymaT9T2myNAKoS
	 nEMUzjiU5SW7uiY2HtJuX234NIp8DALAjfeoNezX1TonJH7V/cfLp/BcS42YQ7YVdrFOB
	 K2yDUUkefYPQ5As799uYbvTccKGbzqJYW6ob2pZHYe0MAkiwVhAxNd6IEMFPS6xvDOe31
	 hb5un//ulcHph4aT0l3d9fabdzABvvZyN39MsqMa8ZYVoHCp5V/PmaLMnJM3mAKKlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H8rkzIOaQsJ++2Jband6SPZU11oZtYKsU7uDoE1BKUg=;
	b=wN9K0EL7F34+OvI5SBhPW/WnYLpPOkEfHaouA9ZbvLYBTkXd2MDm0DUp5tJlVKdwp1a7
	 CHYrJh+7qBoqZMNUU+DfkkuertMFsdkjeVgaWDvxGNTjI2W//NAwhmDe3c7lOK79CkdcG
	 ZA/R7y8Hh9pbYmNiIpQVRoeL2O5ayFhX6k1gh7p3V+7sj6Ie/4eyFbCXsx5TuAA7zmIoN
	 m3NCACESTfkZaBU5WOU7LLSgJKwLwLVuGDHF1BKUbev2tJ8tEmMBoHQFcT6CKF7J3qtEW
	 2r8qID85WfkYWaq163uIFHzK+NndpJMCr1arTIsFJEIox+aVQkEQKZ5zZv02Gb2oyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiD0r9Ar;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA84606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiD0r9Ar
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so15643675ad.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434799; x=1797039599; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H8rkzIOaQsJ++2Jband6SPZU11oZtYKsU7uDoE1BKUg=;
        b=FiD0r9ArWyfRhoOM4J1uPmF6IQucnm0HwSveiDOC09ZjgyN9A8J7MRw7Mpg7/kv/es
         iIoHIZQ2FrPH34l5wjWDcfpnaiTg+X8lf+pLXORoVEWlnKSntbodejvVLdChL3TOD6L/
         V+ITZZzHqjvMzb4mMsHVodqdxqAd7VZ136go9XC/9vHsuWLM3pwN2oiIG8nPCWqAuS0+
         rVoSi2cPX7B/GJeGrEJaDzpyutnGUEyJKZNIadTQ4NMO3dqJ6lZ1EQnxhyt4ZmU5craV
         tOBgZ+EL3NMBK1IBP04adajvviFj8i8tk5p+rVibDoEh6rNgYH8xbr98yIyzXfjwTi90
         wy0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434799; x=1797039599;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8rkzIOaQsJ++2Jband6SPZU11oZtYKsU7uDoE1BKUg=;
        b=E/5gn/b1w7n4ci6uHzlmp3cYxzXvzBWD2/KRRwPa+97lZzpEO1ldQLJ06HYrsyUFNJ
         2KzrKevASyYLrYkz0sqp9UL7sFVmhLZDPtWHzOTMrm/kpODTdOn1QGY66AHGEk8pMl/Y
         lprARUSHcEOyrQ+B+ubyLBsNGO4YX5qY/VwPQOVVZcHNnu+6ZyEaoNzckpNu7jtx9g4C
         f5aaj0UNFpHVGIlOs8isX4Klt9i0ENFJ0QX3PravhAcXpXqpJ+daKaQq3DShEkufbtKG
         KU//h5tp7bUxy9dT+SjV39WlUT7Jsp05oAUrdx1RxKR7ROn/GWVQMzyofT5da5edHsVu
         ILMg==
X-Gm-Message-State: AB4q+uGkHMpfpUJLaI7qBLAQMkMNOx/4l1AuCvJnOEFJ+h+IKbCP3yj/
	7CiADDBwai8kZ9/IAxMcoBV7sjbOZqcwRjGwvLMwYQy3P81kG9REdDWu
X-Gm-Gg: AZFdTZeZF0rYHCsQPUh+3NnmMcZ15szFPxz5zAaECHeVVqQ1z+Uj5TdlHCaYNXuGib+
	NVm/JNW+jNqK1gXIgynbIJ9YspfVzcNaSymQQSiD+SexskSxIG00hXMr/ip2xYl3mlyoLzPOUry
	k9uag/MON44BixKL1Tka/EdH0w75QduJMziK5QEh8XvZTmgMQj/PIRiW1TxLmJLpWrQdfapcyDI
	gYyZHmGWYX+M7F/4Yye4Hc5CWkbPTXMj91JGPm/Mng//qlIhdhuR3d60by60fgvjJt842B4xjmU
	GYgckmoG151Fz3bRodK/5LprQab2DaJ38nT6lwC6MxO1V8VSxZF9JRmakbhPVUnVonIdStOp/gb
	AL0W9yejy26JJPu9Ss6S+DYa8XuI1o/trkCqZgafh7x295qr8BdH/emRQfbTmUBfKQuOH8Th+0B
	bKka29PXUCuXlGkBiGmQL2v/lXgPfiL543zwzTuwCd3uySSO+mIS4H/M/edmXbaIKsaFgLv8Hlr
	mf2lb2Bs0pk7RJonOff1gUfHvaXj4jPSRmBlzpV/ArzrRgwWNmi+pYTV6zpjIFn+l8ECSW2AhgI
	rHC+M4DCGJuUM3sqiplp+fVePQlFcb6idb5QNEP0M30tU6KHXCrxYqlq1dTvCGDA9ZGiIBhtDcM
	QDiQEjrWqPeYYW8lT9pBFC+s4pyUDos+gnA==
X-Received: by 2002:a17:903:32c5:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f1b9e6a278mr40093525ad.7.1796434799464;
        Fri, 04 Dec 2026 17:39:59 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm20103455ad.62.2026.12.04.17.39.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:39:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:39:58 +0000
Message-Id: <DNCEZLHPASM7.37XFRLQ2RMTBM@gmail.com>
Cc: <bpf@vger.kernel.org>, <andrii@kernel.org>, <daniel@iogearbox.net>,
 <kernel-team@meta.com>, <eddyz87@gmail.com>, <memxor@gmail.com>, "Mykyta
 Yatsenko" <yatsenko@meta.com>
Subject: Re: [PATCH bpf-next 0/5] bpf: tcp: Prefetch sk storage before TCP
 transmit
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>, "Mykyta Yatsenko"
 <mykyta.yatsenko5@gmail.com>
In-Reply-To: <CAEf4BzaG8o4hvaJ56gXD7F18nTVbsqxBmnDKWJxhXq4VSHBiYA@mail.gmail.com>
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com> <CAEf4BzaG8o4hvaJ56gXD7F18nTVbsqxBmnDKWJxhXq4VSHBiYA@mail.gmail.com>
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

On Fri, Dec 04, 2026 at 01:38 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> I think it would be useful to try to test this approach and compare
> performance *on real application*, not an artificial benchmark, so we
> can make an informed decision on how helpful this is.
>
> Kumar is working on this with internal customers, I think we can try
> to build a custom kernel with these changes and evaluate them as well
> some time next week.

Great. Patches 3-4 need to be resend and cc-ed netdev anyway.

But patch 1 seems to be good to land right now.
Any objection?

