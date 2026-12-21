Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854255;
	b=kVPzz07pIgsA71QfiHOgv7OkZQyMpINEP1l1JjWdjMkDthAsj6Idw4moS/ckXTC14Nyf
	 Zo7PPgtKL3pCoaHkoA0KWl0bhQei5ohgJsPlPqrU/9eiAbDpl4O875ja7QpD6VlBj0qgG
	 Z2i6eoGzHiPBG9fyCSePiWKm4uR3RQMpTCV+0JTjOnixjkEuIKPcDirqqCml/EkravBru
	 IHnBXg13AQViz12khHSm6gIr+Yca9AKPXbKSJ7VRbCrri93vdEVLxGaPYuj9c4rp+3g+5
	 e0MqpvBhReX7E90tO/3ETySP7VQRKrrVv2GLRJ8dAsMf8VNZXh4HT4RF/snCynm2+mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
	b=SsJn45aOhcvma+x8e0d+4vtU+WNwjAfjK5/jiawlKAfqnN1XeESNJuWV9HuvhfE2a+Q9
	 DIxQejYgzC9fWWjandAG+lyPdPu4ngZxMgkrREezeS1SrfLUawY3Uc0ebQ2153JMTObwM
	 kSBcGcUBEVMEGQ5z4+NwmJi+jz4x2ecpQLuyoLyntm4Zv7YUy9nNG8xxasWvt324QPdXK
	 lo/Z5N8fcaRetV8GOJPO83HCvwTyxKQ++Y4zfD+bpO4c/ZhPDZt+MQvEeb90l/1xJt7Li
	 7cu5T9rdNAk5TifGJIxjA5ACrdzEQkwHqHQUAFxOLMdOcotoIegFqCgSNhJjQB6lbwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4256606A332
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 11:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4256606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4926365a12.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 03:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854253; cv=none;
        d=google.com; s=arc-20260327;
        b=X5uwRpAfo+nbu8Dq6dXpabUaaPnxI33iXQ0pq8RecRej41DYQU5zRO4G9tRim0uyoT
         6Ptjnlmg1+huCdvmH/YiourrK/U12TCOK9Dfw5jTT7nSjGwoak4RhUdCQDV67P/36dfY
         27MDk1695/I+B9TSh76zKaOxeuBCADfzeHI/PBx+adf8P5NZGtkjD0R9eY9IexlJBomD
         Cub+5nr8x7m3blZU6Pg4BEMyYwP7mfOHwL9ntRZ91R1WYzMzKo/pWEd2dpUXmdEVhl3u
         Lw77s5xS7DI3aOlsyFHkWTiY/rKvkBSShS6vjLKC/Ck5FrS7yneS+HCCb18jetTpZeFf
         AqzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        fh=WiyJSyq4zLJGqdlrxnWrKdihEsp1HiT3oSmIKKDy/HI=;
        b=peHBGMgMESp1DY1gF5y9xP/3VtwXiCBVt7Qu+TIgiBR4cLSi9kZBjJaX2gf3Du+quk
         1zi5c7EqS2dirv375mDkEzKy8LFtIOgA7tPuDr8xH9hUEgr4uGcanMt+3LhXrmK4jRKH
         TY7qL6o8FWyuf/uzkr+LEQUqLSf/ZX0RUFCe3VHx83ZW8omv6frWQwOdca07c+/iJkPE
         AjCrggjmVWiMtJBm035295noakxNPOImNqd07bfmgi40fs05dmVR0viTf6YxN6YIVy6i
         IOWNi/LiMEw2x+JAi/faVMJXropA7TKmA47ONumZ2Eb9/HG7LsHJ6+Vwd0gDxdlPywDU
         879A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854253; x=1798459053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=qFBrreAiuaMOiO8dmmmTRqmd/IB9OVc0MgbzpPNUH+2NE9Nr/ZwwW1aoBV6A34irgY
         QAmlv+0CTghoPQ9/wlNcsoA1ntzcP9Zyq5qwugnDUKPdhpOcXtgyd+Vt+oiO//KwuKDK
         YyL2PbHnPmMXaPBA9m/Vs4hBoU3Ixcx2bXp+czpEywGzaEl7iiTOLXRUJLMMYCMW5bvt
         ZVU4XxljQhMjI6gvikQ9d4fwF6X/jYt3O8fR43mpj9U3IBIzgHhBs1YI2LgzjjolN4L1
         KSvS7ycjRpRjQCWY2Z1H2nFAKDYpAJlbU7L5tkboIr2SvVP71RE/rkBN9feOfEPQ50A4
         jx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854253; x=1798459053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=Yb+7V/bzN/2lk+DysJvOQ76Pj26VtPnRSwL0BhCStDNE5B+8ZhoQO5fbY2nzIHtlh8
         zLAnVF48BHmqykzIJq27pu2JVkzt5+DOrWaEMUYUMnyTqs46BFSpO1jICyl6Y2mILpp2
         DcSofnExXG35KIHHSZhgBaOtx2PRtKQzVwshQZW/qFgFDO0luROetzQT9iw5Tk43Bfa1
         wlnqAANGDDgUdRXKokxU/IqSJ4ajZ3I5MRJriTb0TPil2LMs8gMxYARAsqTLtOm1x6Gg
         J/7PkQb9ZnPYEhvKduitmOyo45VJlI6jsi6mi/CWvHx1Oz2M9O4HZACG6PwvLFOWf5Fx
         hGLw==
X-Forwarded-Encrypted: i=1; AL+hErEqM1xZW8jwqCH9k0QkpcQI4/UoNsGxMJ2I2USGhgbl4gwj9N3D2tRQeCSvhYvUhK+imXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuhhuk5IDncrVFaBhhBMlr2aMPMib6IPpRnIZCkdgbQ33K7rJl
	QJN7Cz6HN/yuT7IGmqcR6+RtiKuBT8yHUKImSbAhE6c5ahbHkdGLt1Je6pjGPbZg8CSsK+loB3k
	MW2gswEM0Xgquhg87Y5nR+nC/R3aFCvc=
X-Gm-Gg: AZFdTZcXBs3P7U+znfJ5GqBpTt7a6yXnVG4ir/YTRStpIh1l3JhQfvJhgckTZ17G5ys
	3JwH29t713TuvyRFaWGZaVIFr5v3sM1JNx+2SS2Sck1aalkNuvilTyaA/U2KKWgZMiTHVx1Un9B
	rYqH5E2Kh6WKHLgRc7AhV9GuVQntEM9whBXR3G2lt5Azr9iiMc+5ifrnubobaLM3smnFBVdzHa/
	Ix4ZW2F3yjsRwdBz935/etaRA8Kh8MBj8K13FunuCINnAAoAFlFn2cp2byBNuShzqofk+fzyjGN
	nohrzRLcteAbspH+eqLa4UsScEvi4C9ugsyjRWrBfhNZ7mXUJXv3gojI3aIkUQXwN8mcBqWWokr
	df19WrmifkP845LKL3YfLgtcxurC5Wt1WC/Lgt3jR1QmUUqzCvkBZ9KQy8vkvQSxZoRFYc8YbtQ
	==
X-Received: by 2002:a05:6402:2488:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ce612ece57mr3260828a12.2.1797854252948; Mon, 21 Dec 2026
 03:57:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260810164622.1829843-1-puranjay@kernel.org> <CANk7y0ixo5a3Vfzj_HVhVHRNce2Rsit4pP27GCtXd4jHHzmiKg@mail.gmail.com>
 <CAEf4BzapC=7YM2QLMyKKfyOWGgBTfEJmPPN8e9Jf5xT9SutBTQ@mail.gmail.com>
 <dfa8362e-0dad-4f23-9d2e-dde03cb5facc@linaro.org> <CAEf4BzZ=ahQNtA-1KdZFRONXMOEkV9Nb1OUY==JRQCarkbMM0Q@mail.gmail.com>
 <5c7f4a5f-fe5e-4367-9c60-86f1818346e8@linaro.org> <20261126180214.GB809232@e132581.arm.com>
 <9a471409-04c2-4f6e-aec9-0b23bb9b69f0@linaro.org> <20261127111128.GB861809@e132581.arm.com>
 <20261127112426.GC861809@e132581.arm.com>
In-Reply-To: <20261127112426.GC861809@e132581.arm.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 11:57:21 +0000
X-Gm-Features: Aa3M54pR-76Z5RdDw7DraGuD4p1L1TbjmqK7WvCRPT23vb1v0mHZcE6XGuN16Y4
Message-ID: <CANk7y0hknQTKYwak=nEq0SWVUHQky3hY7Bq3AyS7fD4jm7sYjA@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] arm64: Add BRBE support for bpf_get_branch_snapshot()
To: Leo Yan <leo.yan@arm.com>
Cc: James Clark <james.clark@linaro.org>, vladimir.murzin@arm.com, 
	Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>, bpf@vger.kernel.org, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Rob Herring <robh@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Shuah Khan <shuah@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Ravi Bangoria <ravi.bangoria@amd.com>, 
	Stephane Eranian <eranian@google.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:24=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Fri, Nov 27, 2026 at 11:11:28AM +0000, Leo Yan wrote:
>
> [...]
>
> > > If any sampling BRBE event gets scheduled then the snapshots just sta=
rt
> > > skipping and returning empty.
> >
> > BPF program can be attached to interrupt handlers (even it can be
> > attached to PMU interrupt handler). As you suggested, we can use per-CP=
U
> > flag to return an empty snapshot for the nested call.
>
> I should have distinguished the two cases in my previous reply.
>
> BRBE driver could return an empty snapshot if a sampling event is active
> on the CPU. In free-running mode, a nested call could do the same while
> another snapshot is in progress on that CPU.

Hi Leo, James,

Thanks for catching the PMCR_EL0.E problem, and for the free-running
idea. Not having to mask NMIs or stop the counters is much simpler,
and It removes that problem too. I'll work on it for v7.

Mark, Will, Vladimir, before I respin, could you say whether this
direction works for you?

Thanks,
Puranjay
