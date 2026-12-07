Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626573;
	b=H7/lE9awY9/vU58FfVyboK4RsW8MTExvx30zXEsAVOHe9z0NZ1lq3K3dQf256zv0/2QM
	 vlQryBhGHvbLFgF3MTwBnvFX2zTO82ZGwU/VP2ypbhvCjrSlEwmEiMpEUdos6+qiytM7A
	 X/gHC5E21x7kbeAqDNkrvCNIPZ/fwNQS6hDpldTNy0Thkwh0klQfMd6I4hJ/UxhegLu8H
	 71ndCKRxseOcY++uzAnlHwMEd0pPUKjmguYCCzh69ZntG3y9zAPNsjzmsT1lrNi+CNwVm
	 dPyqCLnpGSDs05A7dBj9IWEr5YLB29JWj5ZSaCf0WrQJo1B0NUV20yKuwHO0YJpPA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BfZ+679AMEFJCIkV4OK+wsg8+L8PhF5KGhN4yx/DQ6Q=;
	b=b+CmFJVAFNs8lwzOKVkvN5obE3OcGFbS7RiQWanS1t23rBMnIxWQamyOewwyK6YTPWdQ
	 uxy/ZyzAH97ZKhZjJSVSCfhzod+7KjW6AT7QlQdmrDOH3SBzVjojXI0ltXY2stJ4G0ECe
	 Uh/kPdjqKWzEhMY6pMMLZJSWhFh+JI83Gs+7UjNYWWFXgGSqF8nZOaWDGG3p/CUXfcxah
	 9zELFWzIbgGQYmMwcQAKOX7kI/L7fTmkLnAmHyz/qIQZmWfEFBA/LbCG5NyYdM62Sth7I
	 rbdiar9EUCauPid0HCdYOYW27mAzRJ5yduRQENzWCAnGwA3Vqpgq88gr4F2wWlt4RxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJgcnI8U;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAC4606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 06:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJgcnI8U
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1828373a91.2
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 22:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626572; x=1797231372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfZ+679AMEFJCIkV4OK+wsg8+L8PhF5KGhN4yx/DQ6Q=;
        b=WJgcnI8UhKIHTLgGJnXW7PlEIERl6IbquNDnQ0SPRymM578vKngdrSER5cE9czJF4v
         JZLTmK2EGg/SpsDVxSUcxEoGkQ2aYXIV6YjRVmQSPmzRBHvBqBKDnEZpcwkmXwKDZl+m
         du6eEDPPMs5nqmOYuQ5CpWp8bHzbmC6Q97k2VLL4EuofdDZNGwJCVlKvg95Ts21Od98V
         JlY5E/lzOSS29ZTfskuN8hYG18poW4oIBMFeoLa7ug1xU90O+RNiEdSlsR9HgokiqCa3
         dwJmDt5fGpvvoUFkCNSC6OtgiJWWM1xdv9EEtrLfE8wVOK1vhianFRRRqyuZOO67wXX1
         yYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626572; x=1797231372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfZ+679AMEFJCIkV4OK+wsg8+L8PhF5KGhN4yx/DQ6Q=;
        b=EOj00JdkdMN4WQRQHHmK8LbhJ3HXCpBcC5k73iZcu+BI9JUk2qPjmvuRXVrr6A6mMq
         6gx0jh0GVZuk2hQQm1KwN5NkP1vfxYTC8GDZxnHjrnvlXsCxoA+w4SgHZkC7psRnxcJA
         UEA0l1Trx2YrhvT5b7Y9wdKy2YMCrRpkrQa18WbUT1rN1JqVBPPXlJV9sGe3FlFg2aH2
         oMhBRl2yROVuIA0GKQsqPXeR/nLfs0xLM07waIKTPMj5+dB53UEk8i7h6ve7T6HQsDa7
         +27oUzUpEnpL1niDGtjijLwOGSosTugBSUZ30nnj0uHPYHE8zH7wUyHegaSeoZqXQiTP
         8hoA==
X-Gm-Message-State: AB4q+uG7VsiAIEgtUwIVI6N58BL6qnEpOBJPqol0iZv2bS2SM9GKc54G
	6/+FE3hmV0SX+rWsDkIhgbGCqrIrmB5lVosP+5E2qJdQvSUGI7sE0hDfrpboO+XJ
X-Gm-Gg: AZFdTZdbN/cD8s82cVtBsC+6NEX8e+lgDERspq3+SDhXG4WHfSpg8qqquscicGVaFU1
	ER0nV6UkV00NkCx0UlFnYOHCtVBFDoYkGNWlEyhuK0pnf8ZDyQAeTd7mDzl+XkwBgFgnS4heGrD
	J2jz5sq+WkIfgmxzfASlmNynWsYltYXcVBxpj6NeTuteKMXZ3rBjyvB3MbuNSs5ql7a/7AcVKB5
	lBVC0DdtYiqymQg+Uv/ObfszTBlq0JbZaWhgBiAzaDRldAYx8qPi1m1SyDnUoQFRNjH2ke9j+2+
	mTyURUTqjsxxJ3MAaExg9yVoyV/spfH8XH0+cgMvb3+55V2HJZOFkKbXf0RvNL//gVFb2Lsmwxd
	4nm1x9p708VQ7j9cC/IPWg8YwTFCKKKMVtqDXb7CJXkkyDGGzC6Ckwhmo5U1a33ge3opmZPKMef
	Vli8u28BpAqxFNhwn7abxcFRcu4jK3WdVIyCZVFIRaFDniJScMAwZdbzXZlIOxZmETsLfXPPvbE
	7B4+WnGfxSj8y8sbVgqOixylOma9zAVElMr7BzcLT4AeL81zMve+TppENC1k5IueIS1EN3ERYOw
	OsfD48X+ooBWiq6F5vvO/wRdiE3fJTYfQmHYAeMYBQShlATL/Yy4RV/URmHP8bhljrQLFAjME6I
	YuXOYDEnapduPuI4i55ukzKhDoszPAK/NjMzwbvuScA==
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr8277467a91.18.1796626572295;
        Sun, 06 Dec 2026 22:56:12 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm15586819a91.10.2026.12.06.22.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:56:11 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/2] bpf: Keep the upper half of 32-bit results zero
Date: Sun,  6 Dec 2026 22:55:52 -0800
Message-ID: <20261207065554.1051065-1-priya13swarn@gmail.com>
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

For a signed division or modulo by a divisor that is not a constant, and
for a shift whose count may be at least the width of the operation,
scalar_alu() marks the destination unknown and returns before the zero
extension that the other 32-bit results get. For a BPF_ALU insn the
verifier then forgets that the upper half of the register is zero, and
rejects programs that bound the lower half of such a result and use it
as an offset. Every BPF_ALU insn other than BPF_END zeroes the upper half
of its destination, whatever the lower half becomes.

Patch 1 goes to the common zero extension instead of returning. It also
updates the expected log of an existing alu range test, whose 32-bit
results are now within 32 bits, so that each commit passes the
selftests. Patch 2 adds tests for 32-bit lsh, rsh, arsh, sdiv and smod.

I ran into this with programs from a compiler that keeps 32-bit values
in 64-bit registers.

No Fixes: tag: the verifier was too strict, not unsafe.

Testing (x86_64, config from tools/testing/selftests/bpf/config, the
same build with and without patch 1, on bpf-next e34ea5098071; the
verifier tests were run again on the base below, with the same results):
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  with the tests of patch 2 but without patch 1, three verifier_alu_range
  subtests fail; with both patches they pass. No other result changes.
  (Groups that need bpf_testmod fail in both builds: bpf_testmod does not
  load in my VM. test_verifier needs it too and was not run.)
- veristat on the selftests' *.bpf.o (8029 programs): 4 differ. The two
  new tests go from failure to success; verifier_trip_count
  rsh32_by_reg_32 and lsh32_by_reg_32 are rejected in both, as they
  expect, and process 111 instead of 108 and 118 instead of 111
  instructions.

Swarn Priya (2):
  bpf: Zero-extend 32-bit ALU results whose range is not computed
  selftests/bpf: Test 32-bit results whose range is not computed

 kernel/bpf/verifier.c                         |  3 +-
 .../selftests/bpf/progs/verifier_alu_range.c  | 31 +++++++++++++++++--
 2 files changed, 30 insertions(+), 4 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.0

