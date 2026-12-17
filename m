Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531806;
	b=JVoZvDSBFcLM/buxx6RUgpWyAsoIoTYEegfH1RQgXOvqQNJqDIwSjaMbYCtnvSlOpQhp
	 jUiRBpq56onmhp9Qwh0bkJk8HmwRlo29AFQfnv6oLwnkr+fwDLajSIc6mfTlf0pkEJYUf
	 tK5K1Dv3clZu5gELc0HaUf1RMEqu++qWMekqYKBPAo5LIK6ccTdZLWfSqA8y3+fSr+Fyx
	 3lkR+vHDyhWhUlmOtGJj2aGkGb01VEhZ3SSjiaZUAoSZOOnGKYySjFxplxkY8+NQoTctH
	 djVvcpZ74dO/LkjPxfxfJct5266o95FOZe52iS/Pv7kFWodfl3c0SBBFy/LCgySayHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nfrCzI+jZOcR55q8kcq3a8iwGlXjmDbuMZEcMfwgOQs=;
	b=hluVDT62yMIgO/eWavHVbC+EaOf6y2mud+1922VaQDGTushhE/8ApXTIj2YlBohf33Uo
	 iskqj5tY9hUDBTBw0EE8t5Au8xiyVZrABwwkXRpWW1jqf7FnrhyjjCnHHvxwLFvv9qijT
	 iHK0JONrYI5VJjw5G010wciQpUitWNjiVZIIhW27gheCnmCtNdrP4jDtodGX9Ammnp49/
	 KihxqSmSXWNw541aDDocoZK7BcJKM1LI217ZKnfEK8ged+Uq8lEiP6rsysV/sJvHBF37u
	 N3bmWRRP3SVtonJ0Rj2KsU6YfPddCjSCCooTStJSKlyx/yPUuBgxU/u0NnasKh56bKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtPGo38z;
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33360606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33360606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtPGo38z
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-55e6e1f4d95so6133701cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531805; x=1798136605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nfrCzI+jZOcR55q8kcq3a8iwGlXjmDbuMZEcMfwgOQs=;
        b=LtPGo38zm8Q6du2MWlzXVbNgDBOaYSHzImFR+CCv1wLNZwcOc4k4NhdDjKTA2Vsd54
         3nZAhk71LROjGmKbWf3FHBc6IkA8yAdRnj5sXVwXUprT8glbPcVKT/co8UYNNwmM4gg3
         wF5owGQFWkxUrZEoTrglS0E2Ci6dTiPh8WKl+GqaD4a5ZP5RqN78HFpqJiTNqGoZw+Qe
         1NJPKIAAVwSbQo1ut3tcMeYP8pPRXG2Vyvs0rOzHqRAHtlMuceZ2DmC0wDpoG8/uzLU4
         bmrDsPIlstR13hVJkulI9Eje53yH/CocZhPWjxf4vKcQxUkGaeecmty+2JtkRul15GTl
         GOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531805; x=1798136605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfrCzI+jZOcR55q8kcq3a8iwGlXjmDbuMZEcMfwgOQs=;
        b=F1IHM2quoMZQTBixwWDTFRYIkXegX+iNsXGfvF5yem3KmMtR0zMUwHvNIELDIfejOY
         TjPAqK4kRehAKwbp8fv7SzO1Ha2qx0V1TplQ4OiVkKPFO5boS6/aX9LcQQtErfrQNnDi
         5sIjQPGP8Yyp7auswnlkbS8TN5sD6gMt0eq5/d5OowBFgBtCZFhctUES0IDZHX42K6Zj
         71fwpYcO7PFrzsdnldJQg3q1mDLxA4kP+Qa8nrl+TCsmb99QkHpV1n2t0mY6uxQ3zEEN
         B2YnlyWyEKxls9y3hVQCAxassgNO1HGpX9ac3M9zyFQpD4eEcHyYwPsYymGN2cE8F/Bw
         fneA==
X-Gm-Message-State: AB4q+uFYUMvtlO2QCAt0/zi9H6b+DoFm1kA+esXd4TJFh5j0llaL1wjW
	Dni6/MsXgsHvSAXpUq7QO3GA+oQZIICRBbnoNHtu1NQ7r09CH71aFU8g
X-Gm-Gg: AZFdTZdraX3MvFoYk9GKPZ8Phl5TuErjx/zVmOJ1CiJ0DP2XvpCq47bllJbnQug7u7z
	8SmOLxDT49nQumRVTHmSW+MCNPSZl63AMrTibxDzhaww7FqaBaHUCxf2/cVD7LHdfT9i/0HN6rZ
	js0STQ5aRfAWXtS3FEk8YtUVtAA4CD4QrocpcRYbYFrRv5Xgc3FSe7Ok/pfdsyHNs3Cq28lbj/7
	Zhbr9CcLQkfugJB3edqOI8KiQrASPtTnlQ9c8aZl3rnxg7T2Tev20GMTbpva5ORw/vs1KQj5M8E
	MRBpXjFqIc19Z+r1VAlTTt4P0DO50TsP2P7S4H58LJxlXNNEmRqkHF9FRwFYY59Kxac//ebuH1T
	UObqOnS3orkbkS1cTDTenuxeaUJkR7SgbURrhRrEkRPpNdpeoU8k9l2Hv3o6ilw3D1E6lsuiIq3
	UCIsvsaBf0XffEozmV+g5Hu8mdXR3aZn3hE0FzRXb2nhnqCja+jYCLg2DJDRkG1eG872gIS2j4e
	z64o7CEUMw4lvSRYyGwnnq3iaBM/zIfMw/VQtBGza6r38w06pxnbJsfdLrdV5anP2R3gSXpo2ms
	RSZ+U2mwoy3o7apuuPIzxWwmfintHaKTCx77I1TclmRcE6mWxzAPsV6EWBQrHGQ/ArUupI1kqVJ
	ngIHaBvmrNH7XCWwmjAs/Rdvryb4S+4A+ETqfwpRTZniumquHRR+uAaXF0A==
X-Received: by 2002:a05:622a:1f17:b0:55f:47c7:67d4 with SMTP id d75a77b69052e-56050848d71mr44042931cf.11.1797531804906;
        Thu, 17 Dec 2026 10:23:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm50209346d6.9.2026.12.17.10.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:23:24 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	kkd@meta.com,
	kernel-team@meta.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org
Subject: Re: [PATCH bpf-next v1 30/36] bpf: Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()
Date: Thu, 17 Dec 2026 19:23:23 +0100
Message-ID: <20261217182323.195231-5-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <054be11f4e37d5359712ce53d24ea2c70328b197ddd103d027794185e6d9d585@mail.kernel.org>
References: <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com> <054be11f4e37d5359712ce53d24ea2c70328b197ddd103d027794185e6d9d585@mail.kernel.org>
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

On Thu Dec 17, 2026 at 7:03 PM CET, bot+bpf-ci wrote:
> [...]
> The commit message repeats the comparison ("Like bpf_arena_free_pages(), it
> returns nothing, and does nothing ... for a range past the end").  Should
> the comment and changelog say the two kfuncs differ here, or should the
> typed free clamp the count the way arena_free_pages() does?

The free should match bpf_arena_free_pages(). In v2 it stops at the end
of the region when the range runs past it, and the comment, the log and
the documentation say so. A new test, free_past_end, covers it.

> [...]
