Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395917;
	b=4s7rsi6WdahDej8UESihUcDGmfPpTDIOiWMZqhsrZ3qkc9Hd+Aogt9MNXSIQj54r+iHQ
	 XChT6YXeJa0HUrGLd5XIxv+qs/6EMsLaOTSqIWbxPGWGg8WJJdEnP+eySKqC9RWp8oP0L
	 IrJlSbY/RuLFqegfLHv1eyAR5eF7ivDM/GNc19PVhJyfSBv61CiERiBccadGlh+JZaMJ2
	 DDOTMJOWgN7bFgJl9i2irp2JC9b4ax9SNk3P4CZtHLhPM57Y2N8FJg8sUi78DL0tK4MN3
	 VKZpQnBb637C6UYy88UpkWn8TJw5g0JvfaAfbA54QUNZWbpA11dPptDrjmBIKFgps5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395917;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=bBTGxAW5GUkf7o/Jc7UHqrOXYaCgcrZ7IoK1qA96gQo=;
	b=kkswDHrHa4CNoGHv3uytvNahJ8i6hsBFj4VzFCw3nJM0gT+wYfb3U81hK0jb3TVWOG23
	 Y6Hlzmeh1EUb6yAb16VunbayjSD2BFVbw12HlGUwhVNP67g9wOeZxdFIzrlk8qyP0Bauy
	 ptdcER5SO1EdLwntHYFwHFJSp0xtaw8cNz5JO5ehHcSVTKeFLmLmkU+i7EzCHXENQXvT7
	 AbgjcNCs72SF2qvAkADOBl/Z60cP3dULVX5uoGAkr5O1qoJxMs1MhWjRwt+iu3NZDDvsY
	 wMHFAQU8I2R+mqPJJC443ln+LntVB90VyJI7yGTG3h5e0NAxlI3bE0uXHC17YTWHWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CfL0vrCM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BERIW9cc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6257606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 14:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6257606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CfL0vrCM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BERIW9cc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796395915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bBTGxAW5GUkf7o/Jc7UHqrOXYaCgcrZ7IoK1qA96gQo=;
	b=CfL0vrCMrjBpy+dHKARe937WeQrrJINSbhm9Vb+FNbCfUUKpzRKtS8Fh/j7JnXQfMd6gMW
	0tH5J+4A9B0SNMBO9fZLBx1N/mQcJ1Dv5sEa+U76jFwd/J1xLLejCKt4ppbD9iw0pyiSGZ
	Uf/YnX9OGX/BwlkxsXS2xgZgjx/tgu8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-fXhOMf-4N7exC6T3d7vtMg-1; Fri, 4 Dec 2026 14:51:53 +0000
X-MC-Unique: fXhOMf-4N7exC6T3d7vtMg-1
X-Mimecast-MFC-AGG-ID: fXhOMf-4N7exC6T3d7vtMg_1796395912
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4d0ef152962so830063f8f.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 06:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796395912; x=1797000712; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBTGxAW5GUkf7o/Jc7UHqrOXYaCgcrZ7IoK1qA96gQo=;
        b=BERIW9cc8/EmRPkFMUhovhf9AsXTDvXRc3wli9z1RXxDy7aQU8izc0u9xMgXgbh39a
         nBfXX4+UCpoTcQOZg2Bz0b3AM6yoiV4UgT2AurYHZQ078Q75t1jw9Vx5cn8Bhb8ZOcdm
         LVgo/Km0W+iAFEk1L41dRYYY24IBAwBCXRjFbjaksU8v3rfIabz8zNJ1JUJiiA8xzrHq
         2ppmxnjKvR/BQKyXl04JKoU2RbJoZaL7F8WmhgaePzabjmt4DbWchJIlF4WSfjVRHUGE
         RueVh4pn3gXiuWjdo5nVTgIC8X9UioECHe4TSKmpLZ+SpCMSWRYMP/OUF1gt6x2aZCA2
         KKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395912; x=1797000712;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBTGxAW5GUkf7o/Jc7UHqrOXYaCgcrZ7IoK1qA96gQo=;
        b=1XronCrYBNlPgJqGkmCO2/9tCS1GmdG+K1yZUqqDgnpTOWhH81rZ4iEchgq+pULRVv
         TrumFSIIctlDqT32cEDeTFCmtZm7na/3a3cNhEEWvigZsBNE//QJfMMLqSb3QrqMiSdk
         BAVAqSHr55mPZR/tkVBm9TItfxgANaX/6dkcLUvAr1kBb1nB/5qoPDg9ZMyEDgfr0sBR
         pGxPwu1kuiNNilzjUBnl9al0+ny/w/yPPzwbPzorJneACGin71cxnSw7FxYv/2K2eqyM
         pJ/MdwmZwO5j/rwdDxAuWeiQ+7JJ0qVmsI+n5UVyPDJ1mcwKriXDpo6LlY6zSgRemb/W
         FAJg==
X-Forwarded-Encrypted: i=1; AL+hErHPEZat1DZv3/fKiALs54xKCXUNiNNBS1Ac2mhDUJO0kpbrN4m74MINFbhqYs/nBa4NECM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOcR5a4YUlHREucpqKhTnlZXBjdn/Eyt5XGcHmy3Bb7XsTi5A2
	p4mZ36cA39x6JZ5xJK9t8nFOhh20xQFv3v8DoqxE293gKfu6FcfCFKZKmOc28iRy2+gsUqQkjah
	pLCwZiEmnu6qPdB4LLUZI9cS9GbCvugsVgkEblbl+0aU6V+B8OJQvkQ==
X-Gm-Gg: AZFdTZeT45Y1oNps96LTyNI4ovJSG+nbHOFZeWz9yTb1sCQU3QZrR+4fpt0A2q7x782
	N0u7oGWlIFXNuFoydiBlnk74l0E4MeHhpMOYRlkNhGjtn3lki5FNRVKm8mk4Zyjmi5XGKVz5CPG
	uFMcp1HEY4oUuSLY0DJG17wYBe1ans2THAuBtSQ4LpzLnr7rOpeL93zN2Y220gtxicaiwP1xNXn
	HY0YgzWV1D3ndYsC6Z+LjBNd+aEMNqO7SohuzQ/8/yRU0ahwpcXRc9YGjCxQAsXzvuCBV8+upyl
	Qm0mYQpmghUCI/YYRNpZNNIhFyA6O9q0PKVYdAii+hOBKCsx/4VL33Faz+MCY0Th75XR2WvKjb5
	SGY5qZeaR5p0NlwEYqnGU6zoU5U+NSeqqqa9PQl3vsLp+qAiQIdKEsSAsohoy4oiFpd7waNg4Tx
	0wzCnB252zPoFIqHNmhe5jYfDMXFxgPz+xlQ==
X-Received: by 2002:a05:6000:24c1:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4d1e291c317mr5138805f8f.1.1796395912309;
        Fri, 04 Dec 2026 06:51:52 -0800 (PST)
X-Received: by 2002:a05:6000:24c1:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4d1e291c317mr5138772f8f.1.1796395911912;
        Fri, 04 Dec 2026 06:51:51 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm5714614f8f.58.2026.12.04.06.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:51:51 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Peter
 Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Tomas Glozar
 <tglozar@redhat.com>, Viktor Malik <vmalik@redhat.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
In-Reply-To: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
 <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
Date: Fri, 04 Dec 2026 15:51:50 +0100
Message-ID: <xhsmhwlppm73t.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 04/12/26 14:44, Viktor Malik wrote:
> The BPF JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf:
> Support for hardening against JIT spraying") and follow-ups flushes the
> indirect branch predictors (IBPB on x86, via bpf_arch_pred_flush()) when
> cBPF JIT memory is reused, to drop stale predictions trained by code
> that previously occupied that memory. The flush is currently broadcast
> to every online CPU with on_each_cpu(). On systems with isolated CPUs
> running latency-sensitive workloads this is a serious regression: an
> unprivileged cBPF load/free forces an IPI and an IBPB onto CPUs that
> never run BPF, stealing time and wiping their branch predictors.
>
> A flush is only ever needed on a CPU that has actually executed JITed
> BPF code since the last flush - that is the only way a stale prediction
> for a reused JIT chunk can exist there. Introduce a per-CPU flag,
> bpf_prog_ran, recording that the CPU has executed a BPF program, so that
> arch code can later target the flush at exactly those CPUs instead of
> all of them.
>
> The flag is set for any BPF program, not just cBPF: the flush is
> triggered by a cBPF allocation, but the stale prediction being dropped
> may have been trained by whatever previously occupied the reused chunk,
> including an eBPF program.
>
> The flag is set after the program executes (in __bpf_prog_run() and in
> the trampoline exit helpers), so that a flush racing with the program
> cannot clear the flag while predictions trained by that program are
> still live. The mechanism is gated behind the bpf_pred_flush_enabled
> static key, so there is no cost unless the mitigation is active.
>
> This commit only introduces the flag; the x86 flush starts consuming it
> in a follow-up change.
>
> Signed-off-by: Viktor Malik <vmalik@redhat.com>

Reviewed-by: Valentin Schneider <vschneid@redhat.com>
