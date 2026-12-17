Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542219;
	b=TzALZu9JloyZvxEH6dckBLxr5dURKilebMyDq55f4zOZEFxDxIAhcWFpeQf1Prg8Y9sU
	 QEnpL0OsxT99+vWp5As3tQnoVyDcRO+x4S6vMJL6ksKif72dEhe5BqFS7YUJaTEtWhOVE
	 KkQ5w7Z2Jp/Nz8wM+s3+NqmwduMVIwqDBtEgA0nfwILLX3q3wWwyin7lCfRWk0AQlFC11
	 CsEE93KlvtYMiJzXz/BVdj6qEoO6AhtFsd1fwOs6TRhMbR3uijRMGp66oeAGrsbVXZ3Cz
	 s0KLxVflPRtr69ym8kQHQgJUpMxDJVAWveWQvEu5F/AoXl6ec7vAap47pHqsABcTTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
	b=Au+HyfDfUid/4+vG+KxawuHuWzQlHqXYK+0wHsfrE9IXH/28kIt704CYuqStr3UpdnLB
	 O4JnCNN8GoZg4eaipD6dtOc8oredVqikM1y+9BvQ/W8FYLbsKYa9QDlweHdwsEbHv2zYV
	 OF6mWGOOwAHPiuXwX+EKM+MPCWdCv4rLaWX/tkzlm+qjHt4LaWx4JJtvHzysY+DUoVpSB
	 nHI/gpS9p2actmTkB7HFSQv2fU+MlKOBjKSphUDReF/lO/GLXs7K0a7BsZCYIHeIuz+ck
	 N+MRuU8c6sDXUAcjvFnjSCvUDXig/qv5to6NsSugSAg1DAsX/4VqTCLK1NCVd+TuNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wg92oI92;
	arc=none smtp.remote-ip=74.125.230.195
Received: from mail-qk2-f3.google.com (mail-qk2-f3.google.com [74.125.230.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46507606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 21:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46507606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wg92oI92
Received: by mail-qk2-f3.google.com with SMTP id af79cd13be357-93f21bc9a5eso97550185a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542218; x=1798147018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
        b=wg92oI92VT5aaB42/11hz8QFwcQyymfkAiXhW2clBSBTpWLPZ9UxneFGK6ZZC8/QRa
         uqjs0vGVCv3nZwZI6BWA+14/Ms203soBJPLsv32Il2PO6YgIrj3L7FHaiP21BKqrikU5
         jcyulTtkbFhHDRsU9fJqUnq8HrVo02Qr+0U5VxKTWBcSa809SL6AZMLc5qXbshtNCeO7
         /zmD87VmIF6aP7fY71QJEWpefsjmAPc3acI6jxHT5kL8kSKX+KqnakDRMvGEt9yYJrj6
         G76dW332363yop8KFrzslbRxOew4tLXXA9FIID72ITlROL7CNM82X+GKopwb3cr1zus7
         RMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542218; x=1798147018;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rMaCJw74DmduyDgyhf6M/h3jsz/MFWvqH2jM4jqk2cg=;
        b=ui0Xy3OhPOozsTxCrmku8DMOkm5nb/oyiKfTmmldxKHBlhnGBadhxVcvosMFTn6vd7
         D2M9qsSmvPHP+dA07aRAEboVEpJSGNv4UGscSJMo6fRm1IFox/Kh/0yoNFzaYbtdQKnA
         KVSFFg1P+FYKG9/87Wux8xcEr1wooLWF6ebVjIOjP1yaXgFS1F4Caj51mywxY+9Y/AP5
         O7Zs/V8tU5ktHW18VpdUbQnBhRTrgXGt14l8mqxATYMAy6F43y6QHZbuoCsz+JD793pE
         EyqhfTe9iym4gKGiHKe7LjRKn/gLVklahNl42g+iXXh1Cku5BK8orU/ru/ULprCWjpWd
         DdbQ==
X-Gm-Message-State: AB4q+uF1pTQuSttdotfORd8HOWVI6CrxSRvVSlgn1q14WGtD8hs2GDbq
	pOR478wlgn9bhe5826LNZO2Jo3FFLv9t1pMFRMGSK+bapxWopurc2OSA
X-Gm-Gg: AZFdTZetrqiAl01hEPznUy223QStX7mj8IVuLsGs77O/Av3eEqCaQfmzplDXgAo6Xux
	PMTFfyrkga5TLHrH/GxHv/IZ6x/mT83RGLqM6nzenCW9Z3FCYsEugkLJWIUEC4ehlyY9tb2WF7K
	efEefWGheh93N8j4tKizPbnzYDeqvvJpPgdhjCQhO0vdis05RcsHXhElbYbAkhTxPFgNY5av7IR
	Eo2K+uNeR9gvTjC+NFAVSz5CR3hyNLnAt3f+nV00NDI4usa7b/0gqT7tLm/TeYyDFOwmY2fHDSf
	T+qvQTR1ZYGuI82b6KBIyiantdM91h5D7tEb457dZkeMhTz+iGG6FlIOpE092Lx0Ev7/9AVFY73
	/pT2US2hr57ga3lt6HIm47wWEfq+D4uJxbEzhLaV/2ucC+GuTd96cajc85AleodWYj9OcEA54Wo
	TCm3JenLhdPrLd4quqKVriBx1bnopQN83W9eEPJmhIMOo0e8eM297/lVO+mIONRSAJO16ukD1PX
	EIYqUb7fnsl/N1XwzyilSpOz3fSRiZbBJwHd6KBIz94qGMrAgC6glecUKHlQTi45JGdASOEoNC5
	dUdCuv/FXksuvJVnwcvEEDyfX1ZkGQGT49ZoVg3APFDLr+ItX4mAGCeRZUUKyJnbBrFuuC4GlWT
	hEmsyBzAJdVoWbQtWTitzC6Wgtt7gVRSJJNLr7g17XsVijXCUFc6Kil2dgg==
X-Received: by 2002:a05:620a:414c:b0:949:723d:f7ce with SMTP id af79cd13be357-94f124d7970mr623718785a.30.1797542217692;
        Thu, 17 Dec 2026 13:16:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm290704385a.0.2026.12.17.13.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:57 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 08/36] bpf, arm64: Return to the landing pad through a BPF trampoline
Date: Thu, 17 Dec 2026 22:16:56 +0100
Message-ID: <20261217211656.3274108-12-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275761@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <e1fada2180bb50eaba86e6cb64b0da5ef026dc35.1797527075.git.memxor@gmail.com> <sashiko-outbox-275761@kernel.org>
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

On Thu Dec 17, 2026 at 6:24 PM CET, sashiko-bot wrote:
> [...]
> Can the WRITE_ONCE() updates to *word and *w.word in bpf_arch_cancel_caller()
> trigger a false-positive KASAN stack-out-of-bounds splat under
> CONFIG_KASAN_GENERIC and CONFIG_KASAN_STACK?

No, for the same reason as in my reply on patch 7: the word is in the
frame record of a live frame, which KASAN_STACK does not poison. The
trampoline scenarios run without a KASAN report on a kernel with
CONFIG_KASAN_STACK.

> [...]
