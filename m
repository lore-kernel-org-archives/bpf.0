Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064211;
	b=K8RP93qyQd/TjXVDvl91z+2uMbsTAsM/MgY+luBkJvhMWkHfjHMPBg+2jPMgBajBv++/
	 HmJx8ZR8Gscob5K4jTA0UJ9EO1udMtmXTHuvHZgKaxGKDnl2Y/GOAQ7HkuzpvVg3CExS+
	 fUv5n7ofMSbK9pSv5um5xAxRjrl5SZu/CWBzb1ogqy5daBaRe6C4SeH+tIJTB6Ze0Dr2g
	 bJ1/fdhqVjUiGi9k2aUrvyLP0i60tD73Wu3M6YOp+bi8dQ/kY14a3JAU7djiFJswmjLb7
	 3lJHVnH3eLHxkKbEho2Bt9shXQMwuSIgVbfOZKjwcCAG5EpJIoAYz7l6ceqAJoie2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064211;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FgwaOEzlGBI/c6NbeARY6NlV/iX9//SJqCJGR6zsUHY=;
	b=Ttua3YGnZGaMHIBr04DSNrdKoZrznC+r/AqpxfDUettF0tdoipovjl2Ri/FUt9eM0re+
	 x6iILYgTE8YBhqdhMmdZX74DHbUVBDmVwQiaFLJoD2cf8w2dJyTD2yRwFjTZr3gMgKdv9
	 4HIlL6Fg54SAdZZ7nRbJa/3WQRjRx3NRclEHPnK5OWq6LSB6krMLKehzKbJYwbtaVv67M
	 DYp2n7IAIQ29A0WFC0ln719q0HaNtEAIgz8c/WB0GuhOZQpdQhHweruWKtJjQar1xKAp3
	 0LOfi4gikJaRMDc1IdJryLg7qh0nnRPsQN8V5u3T2Enhw7eIwJJ0pzWEcLgug9CL3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wz0lXub+;
	arc=none smtp.remote-ip=91.218.175.91
Received: from out-91.mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9F9606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 22:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wz0lXub+
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NGwmZnuN8wuWkqLTeo0tFrIP0S1nkM4IkRlXj1biEK8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798064208; v=1; x=1798669008;
 b=wz0lXub+/Tc1whotHrtk57C4V0Ud2Edw+q+5K8F5bbFWEqk8XmnhetLVVB/CsWh2KHUIsrkm
 sb+l8zxtVJuuZibhAeAzdbEhQ8CanOBM15pRgO2Y4zpbgYn+EAEbb6m7ss4dQN33ckW94MGMxko
 CqnEaNrHDSAr964iQS7vgH1c=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd613f4720cb5775;
	Wed, 23 Dec 2026 22:16:48 +0000
X-Mizu-Trace-ID: bd613f4720cb5775
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf v2 0/2] selftests/bpf: Fix arena_htab cancellation and a 64K page overflow
Date: Wed, 23 Dec 2026 14:16:33 -0800
Message-ID: <20261223221635.551202-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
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

Patch 1 stops arena_htab and plain_c_arena_htab from being cancelled
by the may_goto time limit. Since commit 16a4ef70ff73 ("bpf: Cancel the
program when the time of its own may_goto is up"), they fail
intermittently in BPF CI with -ECANCELED on kernels with lock debugging.

Patch 2 is new. With 64K pages, an int overflow in verifier_arena_large
breaks the bpf_gcc build. It was found while testing patch 1 on arm64
with 64K pages.

Changes in v2:
- Patch 1: also stop the first loop after 15,000 inserts. With 64K pages
  the arena does not fill, so the v1 break did not limit the may_goto
  trips (Sashiko). With 4K pages the arena still fills before 15,000
  inserts, as in v1.
- Patch 1: the message says where the time goes and covers 64K pages,
  with results on arm64.
- Patch 2: new.

v1: https://lore.kernel.org/bpf/20261223031313.3503536-1-vineet.gupta@linux.dev/

Vineet Gupta (2):
  selftests/bpf: Stop the arena_htab inserts when the arena is full
  selftests/bpf: Avoid an int overflow in verifier_arena_large with 64K
    pages

 tools/testing/selftests/bpf/progs/arena_htab.c        | 11 ++++++++---
 .../testing/selftests/bpf/progs/plain_c_arena_htab.c  | 11 ++++++++---
 .../selftests/bpf/progs/verifier_arena_large.c        |  2 +-
 3 files changed, 17 insertions(+), 7 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.1-Meta

