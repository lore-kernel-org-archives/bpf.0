Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235362;
	b=ti50aF00UCu+GiaqWwUAiYY3hlFM3QYU0WnHdteF9IyqsggPk7EPQK0z5UFYj1iDki9q
	 5BHJgZS0bqpAneMES+QQVyhweAud9R38hPK5GZbryj7lmyRyORS12GU29aRR06Y2JNi0z
	 PoG2xukO9zoM6jzwNhpERehoKkSq9jkGC3RnFll82ry93laL+gDGb0U4Fmzwzk/C0cfu4
	 DLAor0nRIhX/VdZV0kNBZXEzg5xNtutlrM8prT1KIBGHFzchmuBujTZB43JF41VD6THyc
	 nlD4NlUv/bUVBu5rd+l8fCYYRYjqxcC2zAiXzYr0NYmaIQbgmHRDNwk3B0EB9YG+d4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
	b=PWRCzt82cnNgxz188Fs9OoHJU0G+g0VttYq8450z0QOxR8CWA4LIu3Z6Bo/iHsA+ozzT
	 WBRF6tMptYrkCLV0LhnPx6COXFNCwf083iVBwu9+MGCo0rUsSkRpfWV1ZhhkPvrE4mxrv
	 mKdhQY42dtTKEuspaZsbp/EwrfF4WrUmISHBIAIe5BzPKr0t6LEIW39Pp575vCb7fQDur
	 xvpHILnnJPX6Ggw5q8rZKMpiahnz7jy0YkkGRWvwN7fmZ2fwN/3RaxWy00o0zJad945tf
	 JzZHSBJg3Wpvqe23MvD+uFApiHLK461dBUCANGqvbbSeyCCe6eek4jE+hFBwai/H1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr+BwhWJ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C253C606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 21:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C253C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr+BwhWJ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1268456b3a.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235361; x=1798840161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
        b=Jr+BwhWJr3Sb68Hxiz8xoCDkAf4VFrcppXHHmHawxAnsKObIqPhOrvepDIRtllaWJ4
         JE0DaTA+g/t1+TsgtQvb24Ep2JNi6OQF2VO3DfAB1LIfFro/NEWpujhP1WQcnVNGGB/X
         vstNkP3MrLOJxfKEvDN2d3JBiDYHFlJewzhTnIWkYPj4z6yDxaOOEl/PxozDzPqiT87l
         2XYRH2YT+CcfaasMSm48w0WPaakYao7O+J4UVxQJ/bY4IqEQ7XSQ8I1zyokxBoKsiibw
         nasV2NvzuGqMwF3VSDQrsvRnCZ8L+WAU5WCcZPEoZSvTidjSTTe3XCwJI7VIBW43109r
         AyBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235361; x=1798840161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
        b=Wv7c6mkFo25Wt4HU2gBAHsn0jf6QsybupEuqRpSeEvgb/FK4+ehrdbGKc6m5zBtiXk
         5V+SqhaMTTvjiKPQPu0Zy+N2aWhEnarX+5jHRfABW0ztazNjFjTtnoTe0Q0n6A24b8Jl
         SdbAZCb1E3OJn6LHjPT1muPo+F4oL/xMkM7dPgBP3aPiuduspscH1PrHRQxFSBYCbITq
         5ZW/Iu9odSo4mI7OiO0IceF+fF2Ct9iLZjPlK9MxVNxe86bX0SfB3HLOo0w6g8innkJm
         2y4wqweknYdYQQh7N6TD/Ox+8C4CwBI7m/fIOB9I2PoactT/t/AHf2CEb4ydH7IHr8Vi
         eDSQ==
X-Gm-Message-State: AB4q+uF3pV1l8vR9tdCQX+Ca2ojfSG4SBHhLNSyuKJQejPRUr5t8+Ca2
	o7pL0gaSSNvDFXAYEaAPyBcLFbYKk324em0q5kETq3qKZwOFI4QQ1Ad0A+ujU451
X-Gm-Gg: AZFdTZdL/++yJoWU2znAE15XbF32rdfRpu8RVvEPRB+8GW/wK4qZlRlcDmvhBAHT7Wn
	ufn8MmtnoY7LiyOCZLKLRlTuLLXTsQGLAf2yTgYmIlhgp8NpxJr8tu7/nsxDTZnGkwD508u+CC8
	IJ8NWkrsCcKQ8pSOV2Dmo5JybB+NsaYHPPv3AXY8XfQKe0CV2Hvy4r1lpg6mGimAdZ+ngF3Hda0
	f+iR7mRpDLygwZQ1CbOM6V6SIIRc2C52VAkdvGfB0TXoir49zSgpmu8j6lMRlYWWTzDmdvyKW/t
	eeQI6bpY7B+5j9H0xHZJdmjdpViNAYJ7HL6tgh05G1B8Qzjmfb4vc0JTt9rbzypVoG0Ps1FOtMH
	DKb6ZT5PpPjP+BFHnYLCqtr58iDdu3F7jPj3gAWiQS1NIVfdCDvvQoLEfOuvAbqU/IFeefwyZab
	Q3ohr3kGGh8OkzNCc9ND2O0Va2Wry3grQ8tva4RuHlCFzIOfV5Yns5KKf6Zf9izKO4z2QIDhk81
	p1KeS8ph9ya7mGNh0Bnn1T/RPYU9rCAGPOyXGOyKlQXWO1ocjRJQK3/DqsnQBTnZT9KbhBUx8Pj
	Wj9l3nSwDce4ldiQGecOJ1850XIdu2da4tagErwfCCoNmAuH+v9+R0vRYV+S1ldgQY8H1KuoyXD
	P5tUv6lCr6qS6N7GQExRtcru+tzW1vmIxduf05nOIxd4Gyw67cxfjJf1tgg==
X-Received: by 2002:a05:6a00:999:b0:8e1:2adb:635e with SMTP id d2e1a72fcca58-8f274e281dbmr10921984b3a.47.1798235361105;
        Fri, 25 Dec 2026 13:49:21 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm15680415b3a.45.2026.12.25.13.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:20 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: eddyz87@gmail.com,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	regressions@lists.linux.dev
Subject: [REGRESSION] bpf: map value access with negative constant offset rejected since 7.1
Date: Fri, 25 Dec 2026 13:48:50 -0800
Message-ID: <20261225214850.419544-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

I found a BPF verifier regression introduced by commit 022ac0750883
("bpf: use reg->var_off instead of reg->off for pointers"), which first
appeared in Linux 7.1.

The verifier rejects the following memory access, where r7 initially
points to the beginning of a map value:

  r7 += -8;
  *(u64 *)(r7 + 8) = r1;

The actual memory access is at offset 0 and is therefore within the
bounds of the map value.
The verifier reports: "R7 unbounded memory access, make sure to bounds
check any such access".

Reproducer (XDP; map "scratch": array, 1 entry, value u64[100]):

   0: r1 = 0
   1: *(u32 *)(r10 - 4) = r1
   2: r2 = r10
   3: r2 += -4
   4: r1 = scratch ll
   6: call bpf_map_lookup_elem
   7: if r0 == 0x0 goto pc+4
   8: r7 = r0
   9: r7 += -8
  10: r1 = 1
  11: *(u64 *)(r7 + 8) = r1
  12: r0 = 2
  13: exit

Verifier log on bpf-next 204d9a62039b:

   9: (07) r7 += -8              ; R7=map_value(map=scratch,ks=4,vs=800,imm=-8)
  10: (b7) r1 = 1                ; R1=1
  11: (7b) *(u64 *)(r7 +8) = r1
  R7 unbounded memory access, make sure to bounds check any such access

It looks like the problem is that the negative offset (-8) is now
included in the register's unsigned bounds, resulting in a very large
unsigned value. Before the commit, the constant offset was combined with
the instruction offset before checking the memory access.

I tested the same programs on the following kernels:

(1) Linux v7.0: accepted
(2) ed20a14309e0 (parent of the above commit): accepted
(3) 022ac0750883: rejected
(4) Latest tested bpf-next (204d9a62039b): rejected

This pattern is also generated by Clang when compiling ordinary array
loops.

During my testing, I found 21 affected Elastic BPF programs per target
configuration (63 compiled programs across three configurations).
Elastic has already run into this on real kernels: they changed their
code to avoid it in https://github.com/elastic/quark/pull/360 ("fixes
kernel 7.1.2+"), without reporting it upstream.

I would be happy to send the constant and variable offset cases as BPF
selftests.

Claude (Anthropic) assisted with the analysis; I verified the results
myself.

#regzbot introduced: 022ac0750883

Thanks,
Swarn Priya
