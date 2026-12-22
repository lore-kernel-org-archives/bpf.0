Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904506;
	b=wCY6xIWjVrZhE3n+GfCTay0c/D+ss3wR3Spd3Rjgre7Q2d+viB+jwwdtLOyo/uBg1NPG
	 bQuq5xzTXctBT8pwN9VS1ZjH0gNRj6Z7nh0UbaT4R1zGSCak9HkZfvAEpVU+eltth1FbB
	 fPfYXYWb64PMit3cYEP7eQGB0P+fuP87QIQ0kzF+RngeIycXKxnA0cnH6EdbBD9dIIGK8
	 GWKXnD9o4+gvFbIODdhKlwGh7IK/zHvlUbOtV2J6biIYcJmLzmDljRWb45v/zRbrkqW5s
	 QG/AAymiWBgJ4zbsjs9E8KWxmti0rvozQ4p2cPDNT3fsETL52DvhHQ4ItXdZqEb0Qvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
	b=vGHTRSseghuINvMIuFKknWwSGvzOcwu8QKqVz5EArJdESl+SKS1TEsv3iO9Yubn8Y8ee
	 FkXjE7/4Y2KmnSn2R9kmWiOby55TYUFIfu8/+5HuXGh7JP19DYf3rhAi5te1+BoYH79IP
	 7V8Bwt7U/IT68EKCUrTKFYHgK5yJRW0n9SAMIUsrBl+glhL/qUHjWZUIVJwmkZLaBVBtp
	 LKvHgBMwqVg0S7DtzTbZ8wI6YjdaQCsjEO1xBj9s8gI/+vsG2ZJxB4VROoFgiY5dcB1ok
	 RBKP4yQXrb+O9AiQMOjlCwpXlGnRW5VoCtXfftsABqMZ0JfZr5sO/65R84AuVNejk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CEE606A33C
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 01:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CEE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5675d6bc8so2973975ad.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904505; x=1798509305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=u3asG45uf1kYR5AtxHYGK3K8RgLLmRfWvRLQQbZXXRjt6T9gA+JbmQEOr5Dnrm4YNz
         DptNppb7W38pUG7Ag2Mw0kj0+U9v64ZQAu9uZmkUeSCA6qjJ8gKretNnIlKnOpSNg5Va
         Ns81pZD3dY42/bxnRaFN9W1qATKMup/fzhTEV019LV/XnoZR5M2haXVi4FlNTN/KOsiM
         NwTtwEwCB5CWK3MZ2jxcrCdKp1urPpiYgqs2Wnr0UJkhmkEn1VnaSCAwDKVkmkvR7fCx
         ZJqWrMxavaFaxnVf5mNW+K8b6HLghOp8ChnX2T4EtM6QBpTQ3+qciqNi1x3ViIyRWIpC
         ia+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904505; x=1798509305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=G3+ZsRrbTIwv6WGpdgRsVzVZDnZsB6Da+y02lpfpES3hKTsNbROlYDeMQgfukuP7Bw
         Y+UFgL98FhFnyOhTOw6tyOh4pZvFOOLlyw+xXLoweE/QSxDk6pCV5pbg/c6gbfyX5/AP
         fx3l2D3R7k+PvNMWfxn3omya/F+ms0li+tXRXE8s32Pj92Xs3kS2airSVO4endS9BrQt
         nra5ezFnSVc8+w+Az2TFzWGDtpQCAuBB0pmR4FC9sJoI39ZSa1Ct6Lox5Mu6/2cBi+NN
         HjGris3Ky1Fpedy3043vXeGaKZYt5rvfA2mnnidVfhi87rcV7dxDB4vaZqmHo1yS18+U
         SaoQ==
X-Gm-Message-State: AB4q+uGWDQKg5qMBZKvfVfRXiulQe56ZhHYJ5oGrEneVewRf5NzlvpXk
	t9LCtekRU5pQL43mhwaqO25MdHhCAAVSyy/TX/xw9LZqFTpYWHNL+UmCoK46vXw2
X-Gm-Gg: AZFdTZdsZ3YrdMGRWfBC2fxP6BBOzH5QVlJt+u3Wtuw+6y2mv1UtGIpBIpu8Yd/rfCw
	K2kXVnpIl1pklogmUjQpbDagvNaXSgxumMFVSpOfFnXSKAAp+pqdcpjFmavRKHttsL/6MoNqrAb
	NwhCAMTIjbwc2ANS2DkHxiQTx7zfVtNgKZkWLmrqJolHAX4+8xqf7vDWlgNi++ecSpjcwPd8z+Z
	bO1PyHetIshkmAeapvuZ5xHdAIL67DaLN6dn2xLg6uEJNM4D4aJ+6NETojIHGtLE2+yBm9j4SJM
	Bkmi993V7hxvzZIhWs2mR6sqw5nJbnjiD+WyTmg86EJ7i1qqWdEo4zknj+S+f5yaPrSNwiP4OG+
	q5+VOFi1RIfDEJmJP3oq5pb3blwYhf02oyLNauSvJb/otD8hirvGNWii8hRF/iLhNJxuVbau7OO
	x1Motp+RujSb5aJpTUCN+GLR3fktu2KjNqPbufqaUcyLXDXh2F19E/NAhTmxX51aEABYgFxu4/D
	bpO8y0MiGiNgBleGEeNX/aRM7LJWYROZB2468YC4px4iGSYb9g3QwGXS4izZwwb7pNhnXdChbe0
	+Shgul8v/zTl8AUmInOu+fuSYpVHhIKeueNY9SPtnUuc0+r6yek4yvMd30g/GnfYkRoMe/Y18Rt
	vtfRfkUuN3UriSJMS/VXexWejY/nmr3MaeFCe334/1O7XSwrDustXbpM7s0Q=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr4006055ad.7.1797904505522;
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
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
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 17:54:12 -0800
Message-ID: <20261222015417.4167978-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222015417.4167978-1-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

A mispredicted loop exit may still call the callback with index
nr_loops, and neither bpf_loop() nor its inlined form has a barrier
there. So the index gets the range only with bypass_spec_v1.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..5a6960be605 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may still
+	 * call the callback with index nr_loops: bound the index only when
+	 * Spectre v1 need not be mitigated.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops && env->bypass_spec_v1) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0

