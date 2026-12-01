Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123617;
	b=xmKFFJ/T5OSi4pZjjN+qQ+xz3sV0wHOQ1M0LjBFBpqhZK20QLi84abwQ7VyV8PhGzPsX
	 IlWuIr0z6ZKA2t1GlYHXKc4tBe+KsAUj9M1iwwdmfbPFLDQvIl8SbyakPwMp/OMqx29Ld
	 8fjiPgjgSUhutcdOgH4x5IO4by+6Xxcn58VFn2ZcYZPReOAUZ4T9IoV6Jxy2GETbA013T
	 EOROkufLiMwsfPEpb/UYl+ZhoB7RmQxIeGf1JnISbwv0hW6frhPbeNgNm4twlkSKa1QiF
	 1ctd7SthodUv28BjtAyaq+TOT70WpdRHJki0yoMi+kpCoBSDVD9qXUko3iPcC3ozlZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	b=L8USBO1r+mDiR2nk9KofKAm6fyQnQK5PALbUpqWrPHu7yEg9YTTCHr4ik6d6tk6Q3thi
	 dFge8DM9D3OuMcmCa33f97FBbZbDuNoftk2NM4lrnyW4TgDrOQ8AZfGwCyV6eNvB60t2J
	 UDl3iz6xwQgUfKVoLmCVN6MAG9gW1ln/Bec+GifsRgSfwKyclLOV8tgmdHJy+to+4h9ww
	 mEFWzQZ6t6PK8VNUG6qZnNr4sy3Qo3EYYEooD/EpJiuTzNmxXhVQamxJgi9VJMb8AKSWZ
	 YpIolPJINKlZD/03umItYw8IflLFZLG0VEgr4eryt7WWHMGTHEe+ehV2AM97NzXW7UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF75606A699
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF75606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so112445275e9.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ZhxyI3rYfK6NLinxd+DpvfGnAIH6gox5gyyZU7wepBblsYMSfAmo+6N4yHVQBqJ5uJ
         egspR5zGGyO4weOYZ64SWeqqEVjHqH13B6EaWCjLZiB74loungX/74pYrabzMX946aq3
         Vfh+1Q6tcUwdvQS1HrpSrY0sb11RVbqiJLtpSLPb2KxGd4JksaNm01VdaAW3fv4SJwIC
         ZOwr7X4l+mxfM7J1VcgbmczXrUQ2MNYbjdlG4CrYH5C4EqI5IgJs407Lfj35dfty9JIE
         mEcg/YCNPKvyK/NUupJReb4SE6DHixLCNpUVQcVBjvTOBV4Za7OdadfnfJUM/k8/8Jiy
         LXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=YEPdIzjSukbxVOApHMTDNtccI/SLO8yFJyeWZ9d824Bf/O5cNpOQIBZujlTc7jt9+0
         6cFVCLotHlOYRHtraXtxveakKVwQZ727M+orQ3C29vYNRb488STP+blRmVcoJqcxKyK+
         BiT6uBJ9F4BfTzMFx9ZTnxbY2I3VAeizXETEDqdJC5vImSxxbBRYuAU3dXEwH2j1CeI1
         u0fXg+6NJG6OiP+ebB0yGVHSTp+G7te3b6SWtSycF0fVergltinr0ImmhJ51xtkiBNGK
         CngJaxp4evts9hfY86Y4fHVOi6YWG0B2eZVk8K3h4RPLZ/zRA2TveEdIWbFNe2eiIim3
         oAxw==
X-Forwarded-Encrypted: i=1; AL+hErElT3vPQmcFezAEGHATSR1Q6fY2vCz8e0VPiVooOnSIV9SLSqhS3y8AwqHGuIS/df5fOSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pxKChGwzk6nqmP0sbZ6qaz6uqzKJiMSxhSwAdbPLqsyLiEr1y
	hNj5u7OaKB2HQqIPYOkqCeYUWCJNZvRc0ZqEDuwrucLC3fPZgCNGx15P
X-Gm-Gg: AZFdTZfu+hQo2Du2PMuwXiEWyaV8/w+5YzTczfz+DAgl8u1e26tTww12TtVLfWumfs3
	ZMdNODmKgXPDL5CxM+CEfWLp55w3JbWcAjrWBPU0PnL0onHXjo5PxfpUj5e2ZZXoeAd1ryW961Y
	CbPboRPXXUPEO+N/Lw6K5FZKdb9Nui+YnZ7a0QtUfjTvJKs8dbZEnjgnutCH3kJm0p9bTKduRlM
	kHNSa9Mc/Wfs5vwHCY6vQebq27bVPfzeMXAAZ8/OK/V4VKpStdtOoRwFJZvESc5REOWYpsJwRc5
	AYCgHtUEy2c4eKHcmb9sG8qbelh67pIpwD4fiFEScgbD8epOX43XKNcmqfyJ2FVdjafI+mI7WMP
	Kcu++pBVsedZcWKqkjeZalPMgsnxK2YrC/sU5q+8ogNvZG4qdRhqtSNe5xtvvhkg0lpVGcOJ/Jp
	ag/MDgfFU120GtwDGIcJjN6fPUjU9E/imLRu25RGJZzMHT4PbGqH1TPVmcwKuCBSc3kaNfk12a4
	hV/RjoSnrRDaqEpjX82vo+EhoM3n97FTPUMtk92UqRvbn0pPPt6StFy6/m/+SX3RY/Ej05hC1Kn
	OphEIRhFbSjW3UNs8GVohjODn1aA4Br4OhJvy6V2OQtpeFC+RE1z9Jt2lEQGSjAQ
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David
